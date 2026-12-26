public import JSON
public import JSON_Macros

extension Supabase.Storage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsBucket: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String?
        public var createdAt: String?
        public var updatedAt: String?

        public init(name: String, id: String? = nil, createdAt: String? = nil, updatedAt: String? = nil) {
            self.name = name
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
