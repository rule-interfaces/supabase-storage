public import Supabase_Storage_Types

extension Supabase.Storage.Path {
    public struct Render: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path {
    public var render: Supabase.Storage.Path.Render { .init(contract: contract) }
}
