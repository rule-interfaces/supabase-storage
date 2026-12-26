import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API.Vector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ListVectorBuckets: ListVectorBuckets.Interface, Sendable {
        public protocol Interface {
            func list(
                _ request: SupabaseStorageContracts.API.Vector.ListVectorBuckets.Request.List
            ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Vector.ListVectorBuckets.Reply.List
        }
    }
}

extension SupabaseStorageContracts.API.Vector.ListVectorBuckets: HTTP.Interface {}

extension SupabaseStorageContracts.API.Vector.ListVectorBuckets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/vector/ListVectorBuckets"
        HTTP.Body.json(SupabaseStorageContracts.API.Vector.ListVectorBuckets.Request.List.self)
    }
}

extension SupabaseStorageContracts.API.Vector.ListVectorBuckets {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Vector.ListVectorBuckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("maxResults")
        public var maxResults: Double?
        @Named("nextToken")
        public var nextToken: String?
        public var prefix: String?

        public init(maxResults: Double? = nil, nextToken: String? = nil, prefix: String? = nil) {
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.prefix = prefix
        }
    }
}

extension SupabaseStorageContracts.API.Vector.ListVectorBuckets {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Vector.ListVectorBuckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("vectorBuckets")
        public var vectorBuckets: [SupabaseStorageContracts.API.Vector.ListVectorBuckets.Reply.List.VectorBuckets]
        @Named("nextToken")
        public var nextToken: String?

        public init(vectorBuckets: [SupabaseStorageContracts.API.Vector.ListVectorBuckets.Reply.List.VectorBuckets], nextToken: String? = nil) {
            self.vectorBuckets = vectorBuckets
            self.nextToken = nextToken
        }
    }
}

extension SupabaseStorageContracts.API.Vector.ListVectorBuckets.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorBuckets: Hashable, Sendable, JSON.Coded {
        @Named("vectorBucketName")
        public var vectorBucketName: String
        @Named("creationTime")
        public var creationTime: Int64?

        public init(vectorBucketName: String, creationTime: Int64? = nil) {
            self.vectorBucketName = vectorBucketName
            self.creationTime = creationTime
        }
    }
}
