public import Supabase_Storage_Types

extension Supabase.Storage.Path.Vector {
    public struct ListVectors: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Vector {
    public var listVectors: Supabase.Storage.Path.Vector.ListVectors { .init(contract: contract) }
}

extension Supabase.Storage.Path.Vector.ListVectors {
    public func list(
        vectorBucketName: String,
        indexName: String,
        indexArn: String? = nil,
        maxResults: Double? = nil,
        nextToken: String? = nil,
        returnData: Bool? = nil,
        returnMetadata: Bool? = nil,
        segmentCount: Double? = nil,
        segmentIndex: Double? = nil
    ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Vector.ListVectors.Reply.List {
        try await self.contract.vector.listVectors.list(
            SupabaseStorageContracts.API.Vector.ListVectors.Request.List(
                vectorBucketName: vectorBucketName,
                indexName: indexName,
                indexArn: indexArn,
                maxResults: maxResults,
                nextToken: nextToken,
                returnData: returnData,
                returnMetadata: returnMetadata,
                segmentCount: segmentCount,
                segmentIndex: segmentIndex
            )
        )
    }
}
