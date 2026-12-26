import Coder_Macros
public import JSON
public import JSON_Macros

extension Supabase.Storage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableResult: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON
        @Named("metadata-location")
        public var metadataLocation: String?

        public init(metadata: JSON, metadataLocation: String? = nil) {
            self.metadata = metadata
            self.metadataLocation = metadataLocation
        }
    }
}
