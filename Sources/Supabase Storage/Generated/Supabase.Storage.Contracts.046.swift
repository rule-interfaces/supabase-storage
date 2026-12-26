public import Supabase_Storage_Types

extension Supabase.Storage {
    public struct Path: Sendable {
        package let contract: SupabaseStorageContracts.API

        public init(_ api: SupabaseStorageContracts.API) { contract = api }
    }
}
