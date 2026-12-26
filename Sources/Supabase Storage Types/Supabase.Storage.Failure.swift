public import IETF_RFC_9110
public import Supabase

extension Supabase.Storage {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, code: String?, reason: String?)
        case unreachable
        case unreadable
    }
}
