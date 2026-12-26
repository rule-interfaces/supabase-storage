import Byte
import Supabase_Storage
import Supabase_Storage_Test_Support
import Testing

@Suite struct `Supabase.Storage.API.Laws Tests` {}

extension `Supabase.Storage.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Supabase.Storage.API.Call = .buckets(.delete(.init(bucketId: "avatars")))
        let api = Supabase.Storage.API(sending: { request in
            guard request.target.reference == "/storage/v1/bucket/avatars" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"message":"Successfully deleted"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Supabase.Storage.API.router.request(for: call).target.reference == "/storage/v1/bucket/avatars")
        #expect(try Supabase.Storage.API.Laws.reads(call))
        #expect(try await Supabase.Storage.Path(api).bucket("avatars").delete().message == "Successfully deleted")
    }
}
