import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API.Vector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateIndex: CreateIndex.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create) async throws(Supabase.Storage.Failure)
        }
    }
}

extension SupabaseStorageContracts.API.Vector.CreateIndex: HTTP.Interface {}

extension SupabaseStorageContracts.API.Vector.CreateIndex.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/vector/CreateIndex"
        HTTP.Body.json(SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.self)
    }
}

extension SupabaseStorageContracts.API.Vector.CreateIndex {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Vector.CreateIndex.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public let dataType: SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.DataType
        public var dimension: Double
        @Named("distanceMetric")
        public var distanceMetric: SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.DistanceMetric
        @Named("indexName")
        public var indexName: String
        @Named("vectorBucketName")
        public var vectorBucketName: String
        @Named("metadataConfiguration")
        public var metadataConfiguration: SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.MetadataConfiguration?

        public init(
            dimension: Double,
            distanceMetric: SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.DistanceMetric,
            indexName: String,
            vectorBucketName: String,
            metadataConfiguration: SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.MetadataConfiguration? = nil
        ) {
            self.dimension = dimension
            self.distanceMetric = distanceMetric
            self.indexName = indexName
            self.vectorBucketName = vectorBucketName
            self.metadataConfiguration = metadataConfiguration
            self.dataType = .float32
        }

        private init(
            dataType: SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.DataType,
            dimension: Double,
            distanceMetric: SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.DistanceMetric,
            indexName: String,
            vectorBucketName: String,
            metadataConfiguration: SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.MetadataConfiguration?
        ) {
            self.dataType = dataType
            self.dimension = dimension
            self.distanceMetric = distanceMetric
            self.indexName = indexName
            self.vectorBucketName = vectorBucketName
            self.metadataConfiguration = metadataConfiguration
        }
    }
}

extension SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.DataType {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.DistanceMetric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cosine": .cosine
            case "euclidean": .euclidean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cosine: "cosine"
        case .euclidean: "euclidean"
        case .other(let value): value
        }
    }
}

extension SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case float32
    }
}

extension SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create {
    public enum DistanceMetric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case euclidean
        case other(String)
    }
}

extension SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("nonFilterableMetadataKeys")
        public var nonFilterableMetadataKeys: [String]

        public init(nonFilterableMetadataKeys: [String]) {
            self.nonFilterableMetadataKeys = nonFilterableMetadataKeys
        }
    }
}
