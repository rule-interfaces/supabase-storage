public import Supabase_Storage_Types

extension Supabase.Storage.Path {
    public struct Health: Sendable {
        package let contract: SupabaseStorageContracts.API
    }
}

extension Supabase.Storage.Path {
    public var health: Supabase.Storage.Path.Health { .init(contract: contract) }
}

extension Supabase.Storage.Path.Health {
    public func get() async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Health.Reply.Get { try await self.contract.health.get() }
}
