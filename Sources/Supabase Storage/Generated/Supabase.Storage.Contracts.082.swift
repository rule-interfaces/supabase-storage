public import Supabase_Storage_Types

extension Supabase.Storage.Path.Iceberg.Prefix.Namespace {
    public struct Table: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let prefix: String
        package let namespace: String
        package let table: String
    }
}

extension Supabase.Storage.Path.Iceberg.Prefix.Namespace {
    public func table(_ table: String) -> Supabase.Storage.Path.Iceberg.Prefix.Namespace.Table { .init(contract: contract, prefix: prefix, namespace: namespace, table: table) }
}

extension Supabase.Storage.Path.Iceberg.Prefix.Namespace.Table {
    public func get() async throws(Supabase.Storage.Failure) -> Supabase.Storage.TableResult {
        try await self.contract.iceberg.v1.namespaces.tables.get(prefix: self.prefix, namespace: self.namespace, table: self.table)
    }

    public func update(
        requirements: [SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Requirements],
        updates: [SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Updates]
    ) async throws(Supabase.Storage.Failure) -> Supabase.Storage.TableResult {
        try await self.contract.iceberg.v1.namespaces.tables.update(
            prefix: self.prefix,
            namespace: self.namespace,
            table: self.table,
            SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update(requirements: requirements, updates: updates)
        )
    }

    public func delete(purgeRequested: String? = nil) async throws(Supabase.Storage.Failure) {
        try await self.contract.iceberg.v1.namespaces.tables.delete(
            prefix: self.prefix,
            namespace: self.namespace,
            table: self.table,
            SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.DeleteQuery(purgeRequested: purgeRequested)
        )
    }

    public func head() async throws(Supabase.Storage.Failure) { try await self.contract.iceberg.v1.namespaces.tables.head(prefix: self.prefix, namespace: self.namespace, table: self.table) }
}
