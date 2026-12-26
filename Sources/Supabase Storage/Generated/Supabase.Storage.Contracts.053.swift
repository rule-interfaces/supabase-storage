public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object {
    public struct ListV2: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Object {
    public var listV2: Supabase.Storage.Path.Object.ListV2 { .init(contract: contract) }
}
