public import Supabase_Storage_Types

extension Supabase.Storage.Path.Iceberg.Prefix {
    public struct Namespaces: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let prefix: String
    }
}

extension Supabase.Storage.Path.Iceberg.Prefix {
    public var namespaces: Supabase.Storage.Path.Iceberg.Prefix.Namespaces { .init(contract: contract, prefix: prefix) }
}

extension Supabase.Storage.Path.Iceberg.Prefix.Namespaces {
    public func list(pageToken: String? = nil, pageSize: Double? = nil, parent: String? = nil) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Reply.List {
        try await self.contract.iceberg.v1.namespaces.list(
            prefix: self.prefix,
            SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Request.ListQuery(pageToken: pageToken, pageSize: pageSize, parent: parent)
        )
    }

    public func create(namespace: String, properties: [String: String]? = nil) async throws(Supabase.Storage.Failure) -> Supabase.Storage.NamespaceMetadata {
        try await self.contract.iceberg.v1.namespaces.create(prefix: self.prefix, SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Request.Create(namespace: namespace, properties: properties))
    }
}
