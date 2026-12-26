public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object {
    public struct Info: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Object {
    public var info: Supabase.Storage.Path.Object.Info { .init(contract: contract) }
}
