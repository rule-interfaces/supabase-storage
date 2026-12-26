public import JSON
public import JSON_Macros

extension Supabase.Storage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamespaceMetadata: Hashable, Sendable, JSON.Coded {
        public var namespace: [String]
        public var properties: JSON?

        public init(namespace: [String], properties: JSON? = nil) {
            self.namespace = namespace
            self.properties = properties
        }
    }
}
