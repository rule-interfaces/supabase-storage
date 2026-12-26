public import Supabase_Storage_Types

extension Supabase.Storage.Path {
    public struct Cdn: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path {
    public var cdn: Supabase.Storage.Path.Cdn { .init(contract: contract) }
}
