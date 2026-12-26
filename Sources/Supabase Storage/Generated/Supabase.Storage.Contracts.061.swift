public import Supabase_Storage_Types

extension Supabase.Storage.Path.Object.Upload {
    public struct Sign: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Object.Upload {
    public var sign: Supabase.Storage.Path.Object.Upload.Sign { .init(contract: contract) }
}
