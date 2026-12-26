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
    public struct PutVectors: PutVectors.Interface, Sendable {
        public protocol Interface {
            func update(_ request: SupabaseStorageContracts.API.Vector.PutVectors.Request.Update) async throws(Supabase.Storage.Failure)
        }
    }
}

extension SupabaseStorageContracts.API.Vector.PutVectors: HTTP.Interface {}

extension SupabaseStorageContracts.API.Vector.PutVectors.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/vector/PutVectors"
        HTTP.Body.json(SupabaseStorageContracts.API.Vector.PutVectors.Request.Update.self)
    }
}

extension SupabaseStorageContracts.API.Vector.PutVectors {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Vector.PutVectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("vectorBucketName")
        public var vectorBucketName: String
        @Named("indexName")
        public var indexName: String
        public var vectors: [SupabaseStorageContracts.API.Vector.PutVectors.Request.Update.Vectors]

        public init(vectorBucketName: String, indexName: String, vectors: [SupabaseStorageContracts.API.Vector.PutVectors.Request.Update.Vectors]) {
            self.vectorBucketName = vectorBucketName
            self.indexName = indexName
            self.vectors = vectors
        }
    }
}

extension SupabaseStorageContracts.API.Vector.PutVectors.Request.Update.Vectors.Metadata {
    public static var coder: Supabase.Storage.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension SupabaseStorageContracts.API.Vector.PutVectors.Request.Update.Vectors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var float32: [Double]

        public init(float32: [Double]) {
            self.float32 = float32
        }
    }
}

extension SupabaseStorageContracts.API.Vector.PutVectors.Request.Update.Vectors {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        indirect case number(Double)
        case other(JSON)
    }
}

extension SupabaseStorageContracts.API.Vector.PutVectors.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vectors: Hashable, Sendable, JSON.Coded {
        public var data: SupabaseStorageContracts.API.Vector.PutVectors.Request.Update.Vectors.Data
        public var metadata: [String: SupabaseStorageContracts.API.Vector.PutVectors.Request.Update.Vectors.Metadata]?
        public var key: String?

        public init(
            data: SupabaseStorageContracts.API.Vector.PutVectors.Request.Update.Vectors.Data,
            metadata: [String: SupabaseStorageContracts.API.Vector.PutVectors.Request.Update.Vectors.Metadata]? = nil,
            key: String? = nil
        ) {
            self.data = data
            self.metadata = metadata
            self.key = key
        }
    }
}
