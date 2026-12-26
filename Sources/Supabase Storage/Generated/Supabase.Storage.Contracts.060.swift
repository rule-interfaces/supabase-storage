public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object {
    public struct Upload: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Object {
    public var upload: Supabase.Storage.Path.Object.Upload { .init(contract: contract) }
}
