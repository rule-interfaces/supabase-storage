public import Supabase_Storage_Types

extension Supabase.Storage.Path.Render.Image {
    public struct Authenticated: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Render.Image {
    public var authenticated: Supabase.Storage.Path.Render.Image.Authenticated { .init(contract: contract) }
}
