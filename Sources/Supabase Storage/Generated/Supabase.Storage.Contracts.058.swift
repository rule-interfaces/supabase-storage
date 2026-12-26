public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object {
    public struct Authenticated: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Object {
    public var authenticated: Supabase.Storage.Path.Object.Authenticated { .init(contract: contract) }
}
