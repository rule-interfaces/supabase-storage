public import Supabase_Storage_Types

extension Supabase.Storage.Path.Render.Image {
    public struct Public: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Render.Image {
    public var `public`: Supabase.Storage.Path.Render.Image.Public { .init(contract: contract) }
}
