public import Supabase_Storage_Types

extension Supabase.Storage.Path {
    public struct Iceberg: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path {
    public var iceberg: Supabase.Storage.Path.Iceberg { .init(contract: contract) }
}
