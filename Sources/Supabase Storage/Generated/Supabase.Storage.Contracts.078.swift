public import Supabase_Storage_Types

extension Supabase.Storage.Path.Iceberg {
    public struct Prefix: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let prefix: String
    }
}

extension Supabase.Storage.Path.Iceberg {
    public func prefix(_ prefix: String) -> Supabase.Storage.Path.Iceberg.Prefix { .init(contract: contract, prefix: prefix) }
}
