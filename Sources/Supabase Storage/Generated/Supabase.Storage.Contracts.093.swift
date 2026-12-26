public import JSON
public import Supabase_Storage_Types

extension Supabase.Storage.Path.Vector {
    public struct QueryVectors: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Vector {
    public var queryVectors: Supabase.Storage.Path.Vector.QueryVectors { .init(contract: contract) }
}

extension Supabase.Storage.Path.Vector.QueryVectors {
    public func query(
        indexName: String,
        queryVector: SupabaseStorageContracts.API.Vector.QueryVectors.Request.Query.QueryVector,
        topK: Double,
        vectorBucketName: String,
        filter: JSON? = nil,
        indexArn: String? = nil,
        returnDistance: Bool? = nil,
        returnMetadata: Bool? = nil
    ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Vector.QueryVectors.Reply.Query {
        try await self.contract.vector.queryVectors.query(
            SupabaseStorageContracts.API.Vector.QueryVectors.Request.Query(
                indexName: indexName,
                queryVector: queryVector,
                topK: topK,
                vectorBucketName: vectorBucketName,
                filter: filter,
                indexArn: indexArn,
                returnDistance: returnDistance,
                returnMetadata: returnMetadata
            )
        )
    }
}
