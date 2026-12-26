public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object {
    public struct Public: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Object {
    public var `public`: Supabase.Storage.Path.Object.Public { .init(contract: contract) }
}
