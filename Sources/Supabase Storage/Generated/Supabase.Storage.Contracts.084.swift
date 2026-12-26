public import Supabase_Storage_Types

extension Supabase.Storage.Path.Vector {
    public struct CreateIndex: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Vector {
    public var createIndex: Supabase.Storage.Path.Vector.CreateIndex { .init(contract: contract) }
}

extension Supabase.Storage.Path.Vector.CreateIndex {
    public func create(
        dimension: Double,
        distanceMetric: SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.DistanceMetric,
        indexName: String,
        vectorBucketName: String,
        metadataConfiguration: SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.MetadataConfiguration? = nil
    ) async throws(Supabase.Storage.Failure) {
        try await self.contract.vector.createIndex.create(
            SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create(
                dimension: dimension,
                distanceMetric: distanceMetric,
                indexName: indexName,
                vectorBucketName: vectorBucketName,
                metadataConfiguration: metadataConfiguration
            )
        )
    }
}
