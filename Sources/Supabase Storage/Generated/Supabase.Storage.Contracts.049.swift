public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object {
    public struct Sign: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Object {
    public var sign: Supabase.Storage.Path.Object.Sign { .init(contract: contract) }
}
