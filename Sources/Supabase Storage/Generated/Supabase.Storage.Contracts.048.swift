public import Supabase_Storage_Types

extension Supabase.Storage.Path {
    public struct Object: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path {
    public var object: Supabase.Storage.Path.Object { .init(contract: contract) }
}
