public import Coder
public import IETF_RFC_3986
public import Supabase_Storage_Types

extension Supabase.Storage.Path.Iceberg.Prefix.Namespace {
    public struct Tables: Sendable {
        package let contract: SupabaseStorageContracts.API
        package let prefix: String
        package let namespace: String
    }
}

extension Supabase.Storage.Path.Iceberg.Prefix.Namespace {
    public var tables: Supabase.Storage.Path.Iceberg.Prefix.Namespace.Tables { .init(contract: contract, prefix: prefix, namespace: namespace) }
}

extension Supabase.Storage.Path.Iceberg.Prefix.Namespace.Tables {
    public func list(
        pageToken: String? = nil,
        pageSize: Double? = nil,
        parent: String? = nil
    ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Reply.List {
        try await self.contract.iceberg.v1.namespaces.tables.list(
            prefix: self.prefix,
            namespace: self.namespace,
            SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.ListQuery(pageToken: pageToken, pageSize: pageSize, parent: parent)
        )
    }

    public func create(
        name: String,
        schema: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema,
        location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        spec: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Spec? = nil,
        properties: [String: String]? = nil,
        stageCreate: Bool? = nil,
        writeOrder: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder? = nil
    ) async throws(Supabase.Storage.Failure) -> Supabase.Storage.TableResult {
        try await self.contract.iceberg.v1.namespaces.tables.create(
            prefix: self.prefix,
            namespace: self.namespace,
            SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create(
                name: name,
                schema: schema,
                location: location,
                spec: spec,
                properties: properties,
                stageCreate: stageCreate,
                writeOrder: writeOrder
            )
        )
    }
}
