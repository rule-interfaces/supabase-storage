public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object {
    public struct List: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Object {
    public var list: Supabase.Storage.Path.Object.List { .init(contract: contract) }
}
