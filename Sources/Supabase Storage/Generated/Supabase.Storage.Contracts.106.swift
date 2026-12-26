public import Supabase_Storage_Types

extension Supabase.Storage.Path.Render.Image {
    public struct Sign: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path.Render.Image {
    public var sign: Supabase.Storage.Path.Render.Image.Sign { .init(contract: contract) }
}
