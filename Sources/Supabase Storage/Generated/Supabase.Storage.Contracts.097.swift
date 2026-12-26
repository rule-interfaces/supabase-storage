public import Supabase_Storage_Types

extension Supabase.Storage.Path {
    public struct Upload: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path {
    public var upload: Supabase.Storage.Path.Upload { .init(contract: contract) }
}
