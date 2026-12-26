import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Supabase_Storage
import Supabase_Storage_Test_Support
import Synchronization
import Testing

@Suite struct `Supabase.Storage.API Tests` {}

extension `Supabase.Storage.API Tests` {
    static func bytes(_ text: Swift.String) -> [Byte] {
        text.utf8.map(Byte.init(bitPattern:))
    }

    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = bytes(text)
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String = "") -> Supabase.Storage.Path {
        Supabase.Storage.Path(
            Supabase.Storage.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: bytes(body))
            })
        )
    }

    @Test
    func `an upload sends the file and its fields as parts, the fields first`() async throws {
        // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
        let asked = Mutex<[HTTP.Router.Request]>([])
        let api = Supabase.Storage.API(sending: { request in
            asked.withLock { $0.append(request) }
            return HTTP.Router.Response(status: .ok, headers: [], content: Self.bytes(#"{"Key":"avatars/folder/cat.png","Id":"1"}"#))
        })

        let reply = try await Supabase.Storage.Path(api).object("avatars", "folder/cat.png").create(
            .init(xUpsert: true),
            .init(file: .init(name: "cat.png", type: try .init("image/png"), content: Self.bytes("PNG")), cacheControl: "3600")
        )
        let sent = try #require(asked.withLock { $0.first })

        #expect(reply.key == "avatars/folder/cat.png")
        #expect(sent.method == .post)
        #expect(sent.target.reference == "/storage/v1/object/avatars/folder/cat.png")
        #expect(sent.headers.map { "\($0.name): \($0.value.text)" }.contains("x-upsert: true"))
        #expect(sent.headers[.contentType].first?.text.hasPrefix("multipart/form-data; boundary=") == true)
        let body = Self.text(sent.content)
        #expect(body.contains(#"Content-Disposition: form-data; filename="cat.png"; name="file""#))
        #expect(body.contains("Content-Type: image/png"))
        #expect(body.contains("PNG"))
        let field = try #require(body.firstRange(of: #"name="cacheControl""#))
        let file = try #require(body.firstRange(of: #"name="file""#))
        #expect(field.lowerBound < file.lowerBound)
    }

    @Test
    func `a download gives the bytes of the file`() async throws {
        // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
        let asked = Mutex<[HTTP.Router.Request]>([])
        let api = Supabase.Storage.API(sending: { request in
            asked.withLock { $0.append(request) }
            return HTTP.Router.Response(status: .ok, headers: [], content: Self.bytes("PNG"))
        })

        let content = try await Supabase.Storage.Path(api).object("avatars", "folder/cat.png").get(download: "cat.png")
        let sent = try #require(asked.withLock { $0.first })

        #expect(content == Self.bytes("PNG"))
        #expect(sent.method == .get)
        #expect(sent.target.reference == "/storage/v1/object/avatars/folder/cat.png?download=cat.png")
    }

    @Test(arguments: [
        #"{"name":"avatars","id":"avatars","public":false,"file_size_limit":1000000,"allowed_mime_types":["image/png","image/jpg"]}"#
    ])
    func `the example of a new bucket is read and written back`(example: Swift.String) throws {
        let request = try Supabase.Storage.API.Buckets.Request.Create.coder.parse(json: Self.json(example))

        #expect(try Self.members(Supabase.Storage.API.Buckets.Request.Create.coder.json(request)) == Self.members(Self.json(example)))
    }

    @Test
    func `a refusal gives the status, the word and the message of the server`() async throws {
        let api = Self.answering(.badRequest, #"{"statusCode":"404","error":"not_found","message":"Object not found"}"#)

        do throws(Supabase.Storage.Failure) {
            _ = try await api.bucket("avatars").get()
            Issue.record("a refusal was read as a bucket")
        } catch {
            #expect(error == .refused(.badRequest, code: "not_found", reason: "Object not found"))
        }
    }
}
