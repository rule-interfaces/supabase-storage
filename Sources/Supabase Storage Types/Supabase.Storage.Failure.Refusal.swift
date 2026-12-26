import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON
public import Supabase

extension Supabase.Storage.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Supabase.Storage.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Supabase.Storage.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Supabase.Storage.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Supabase.Storage.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Supabase.Storage.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.error, reason: explanation?.message)
    }

    public func serialize(_ output: Supabase.Storage.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Supabase.Storage.Failure.Explanation.coder.serialize(Supabase.Storage.Failure.Explanation(error: code, message: reason), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Supabase.Storage.Failure.Refusal: Swift.Equatable {}
extension Supabase.Storage.Failure.Refusal: Swift.Hashable {}
