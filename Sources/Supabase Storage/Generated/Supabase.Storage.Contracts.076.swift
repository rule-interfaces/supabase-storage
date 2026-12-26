public import Supabase_Storage_Types

extension Supabase.Storage.Path.Iceberg.V1 {
    public struct Config: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Iceberg.V1 {
    public var config: Supabase.Storage.Path.Iceberg.V1.Config { .init(contract: contract) }
}

extension Supabase.Storage.Path.Iceberg.V1.Config {
    public func get(warehouse: String) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Iceberg.V1.Config.Reply.Get {
        try await self.contract.iceberg.v1.config.get(SupabaseStorageContracts.API.Iceberg.V1.Config.Request.GetQuery(warehouse: warehouse))
    }
}
