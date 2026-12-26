public import Supabase_Storage_Types

extension Supabase.Storage.Path.Iceberg {
    public struct V1: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Iceberg {
    public var v1: Supabase.Storage.Path.Iceberg.V1 { .init(contract: contract) }
}
