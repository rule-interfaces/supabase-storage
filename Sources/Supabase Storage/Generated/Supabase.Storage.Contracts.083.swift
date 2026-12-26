public import Supabase_Storage_Types

extension Supabase.Storage.Path {
    public struct Vector: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path {
    public var vector: Supabase.Storage.Path.Vector { .init(contract: contract) }
}
