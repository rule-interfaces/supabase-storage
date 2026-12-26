public import Supabase_Storage_Types

extension Supabase.Storage.Path.Render {
    public struct Image: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Render {
    public var image: Supabase.Storage.Path.Render.Image { .init(contract: contract) }
}
