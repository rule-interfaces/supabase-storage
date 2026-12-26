public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object.Info {
    public struct Public: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Object.Info {
    public var `public`: Supabase.Storage.Path.Object.Info.Public { .init(contract: contract) }
}
