public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object.Info {
    public struct Authenticated: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Object.Info {
    public var authenticated: Supabase.Storage.Path.Object.Info.Authenticated { .init(contract: contract) }
}
