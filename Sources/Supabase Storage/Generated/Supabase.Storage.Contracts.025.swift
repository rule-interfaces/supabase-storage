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
    public struct GetIndex: GetIndex.Interface, Sendable {
        public protocol Interface {
            func get(_ request: SupabaseStorageContracts.API.Vector.GetIndex.Request.Get) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Vector.GetIndex.Reply.Get
        }
    }
}

extension SupabaseStorageContracts.API.Vector.GetIndex: HTTP.Interface {}

extension SupabaseStorageContracts.API.Vector.GetIndex.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/vector/GetIndex"
        HTTP.Body.json(SupabaseStorageContracts.API.Vector.GetIndex.Request.Get.self)
    }
}

extension SupabaseStorageContracts.API.Vector.GetIndex {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Vector.GetIndex.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("vectorBucketName")
        public var vectorBucketName: String
        @Named("indexName")
        public var indexName: String

        public init(vectorBucketName: String, indexName: String) {
            self.vectorBucketName = vectorBucketName
            self.indexName = indexName
        }
    }
}

extension SupabaseStorageContracts.API.Vector.GetIndex {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Vector.GetIndex.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var index: SupabaseStorageContracts.API.Vector.GetIndex.Reply.Get.Index

        public init(index: SupabaseStorageContracts.API.Vector.GetIndex.Reply.Get.Index) {
            self.index = index
        }
    }
}

extension SupabaseStorageContracts.API.Vector.GetIndex.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Index: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        @Named("dataType")
        public var dataType: String?
        public var dimension: Int64?
        @Named("distanceMetric")
        public var distanceMetric: String?
        @Named("metadataConfiguration")
        public var metadataConfiguration: JSON?
        @Named("vectorBucketName")
        public var vectorBucketName: String?
        @Named("creationTime")
        public var creationTime: String?
        @Named("indexArn")
        public var indexArn: String?

        public init(
            indexName: String,
            dataType: String? = nil,
            dimension: Int64? = nil,
            distanceMetric: String? = nil,
            metadataConfiguration: JSON? = nil,
            vectorBucketName: String? = nil,
            creationTime: String? = nil,
            indexArn: String? = nil
        ) {
            self.indexName = indexName
            self.dataType = dataType
            self.dimension = dimension
            self.distanceMetric = distanceMetric
            self.metadataConfiguration = metadataConfiguration
            self.vectorBucketName = vectorBucketName
            self.creationTime = creationTime
            self.indexArn = indexArn
        }
    }
}
