public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseStorageContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vector: Vector.Interface, Sendable {
        public protocol Interface {
            var createIndex: SupabaseStorageContracts.API.Vector.CreateIndex { get }
            var deleteIndex: SupabaseStorageContracts.API.Vector.DeleteIndex { get }
            var listIndexes: SupabaseStorageContracts.API.Vector.ListIndexes { get }
            var getIndex: SupabaseStorageContracts.API.Vector.GetIndex { get }
            var createVectorBucket: SupabaseStorageContracts.API.Vector.CreateVectorBucket { get }
            var deleteVectorBucket: SupabaseStorageContracts.API.Vector.DeleteVectorBucket { get }
            var listVectorBuckets: SupabaseStorageContracts.API.Vector.ListVectorBuckets { get }
            var getVectorBucket: SupabaseStorageContracts.API.Vector.GetVectorBucket { get }
            var putVectors: SupabaseStorageContracts.API.Vector.PutVectors { get }
            var queryVectors: SupabaseStorageContracts.API.Vector.QueryVectors { get }
            var deleteVectors: SupabaseStorageContracts.API.Vector.DeleteVectors { get }
            var listVectors: SupabaseStorageContracts.API.Vector.ListVectors { get }
            var getVectors: SupabaseStorageContracts.API.Vector.GetVectors { get }
        }
    }
}

extension SupabaseStorageContracts.API.Vector: HTTP.Interface {}
