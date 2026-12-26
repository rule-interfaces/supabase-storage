public import Supabase_Storage_Types

extension Supabase.Storage.Path.Iceberg.Prefix {
    public struct Namespace: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let prefix: String
        package let namespace: String
    }
}

extension Supabase.Storage.Path.Iceberg.Prefix {
    public func namespace(_ namespace: String) -> Supabase.Storage.Path.Iceberg.Prefix.Namespace { .init(contract: contract, prefix: prefix, namespace: namespace) }
}

extension Supabase.Storage.Path.Iceberg.Prefix.Namespace {
    public func get() async throws(Supabase.Storage.Failure) -> Supabase.Storage.NamespaceMetadata {
        try await self.contract.iceberg.v1.namespaces.get(prefix: self.prefix, namespace: self.namespace)
    }

    public func delete() async throws(Supabase.Storage.Failure) { try await self.contract.iceberg.v1.namespaces.delete(prefix: self.prefix, namespace: self.namespace) }

    public func head() async throws(Supabase.Storage.Failure) { try await self.contract.iceberg.v1.namespaces.head(prefix: self.prefix, namespace: self.namespace) }
}
