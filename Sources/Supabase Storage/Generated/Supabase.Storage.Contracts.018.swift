public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Supabase_Storage_Types

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tables: Tables.Interface, Sendable {
        public protocol Interface {
            func list(
                prefix: String,
                namespace: String,
                _ query: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.ListQuery
            ) async throws(Supabase.Storage.Failure) -> SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Reply.List
            func create(
                prefix: String,
                namespace: String,
                _ request: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create
            ) async throws(Supabase.Storage.Failure) -> Supabase.Storage.TableResult
            func get(prefix: String, namespace: String, table: String) async throws(Supabase.Storage.Failure) -> Supabase.Storage.TableResult
            func update(
                prefix: String,
                namespace: String,
                table: String,
                _ request: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update
            ) async throws(Supabase.Storage.Failure) -> Supabase.Storage.TableResult
            func delete(prefix: String, namespace: String, table: String, _ query: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.DeleteQuery) async throws(Supabase.Storage.Failure)
            func head(prefix: String, namespace: String, table: String) async throws(Supabase.Storage.Failure)
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables: HTTP.Interface {}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/iceberg/v1"
        \.prefix
        "namespaces"
        \.namespace
        "tables"
        HTTP.Query.form(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.ListQuery.self)
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/iceberg/v1"
        \.prefix
        "namespaces"
        \.namespace
        "tables"
        HTTP.Body.json(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.self)
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/iceberg/v1"
        \.prefix
        "namespaces"
        \.namespace
        "tables"
        \.table
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/iceberg/v1"
        \.prefix
        "namespaces"
        \.namespace
        "tables"
        \.table
        HTTP.Body.json(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.self)
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/iceberg/v1"
        \.prefix
        "namespaces"
        \.namespace
        "tables"
        \.table
        HTTP.Query.form(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.DeleteQuery.self)
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "storage/v1/iceberg/v1"
        \.prefix
        "namespaces"
        \.namespace
        "tables"
        \.table
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables {
    public enum Request {}
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageToken")
        public var pageToken: String?
        @Named("pageSize")
        public var pageSize: Double?
        public var parent: String?

        public init(pageToken: String? = nil, pageSize: Double? = nil, parent: String? = nil) {
            self.pageToken = pageToken
            self.pageSize = pageSize
            self.parent = parent
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var schema: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var spec: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Spec?
        public var properties: [String: String]?
        @Named("stage-create")
        public var stageCreate: Bool?
        @Named("write-order")
        public var writeOrder: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder?

        public init(
            name: String,
            schema: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema,
            location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            spec: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Spec? = nil,
            properties: [String: String]? = nil,
            stageCreate: Bool? = nil,
            writeOrder: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder? = nil
        ) {
            self.name = name
            self.schema = schema
            self.location = location
            self.spec = spec
            self.properties = properties
            self.stageCreate = stageCreate
            self.writeOrder = writeOrder
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var requirements: [SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Requirements]
        public var updates: [SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Updates]

        public init(
            requirements: [SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Requirements],
            updates: [SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Updates]
        ) {
            self.requirements = requirements
            self.updates = updates
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("purgeRequested")
        public var purgeRequested: String?

        public init(purgeRequested: String? = nil) {
            self.purgeRequested = purgeRequested
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables {
    public enum Reply {}
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var identifiers: [SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Reply.List.Identifiers]
        @Named("next-page-token")
        public var nextPageToken: String?

        public init(identifiers: [SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Reply.List.Identifiers], nextPageToken: String? = nil) {
            self.identifiers = identifiers
            self.nextPageToken = nextPageToken
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identifiers: Hashable, Sendable, JSON.Coded {
        public var namespace: [String]
        public var name: String

        public init(namespace: [String], name: String) {
            self.namespace = namespace
            self.name = name
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.TypeValue {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Struct.TypeValue {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Struct {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `struct`
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.List.TypeValue {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.List {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Map.TypeValue {
    public var description: String { rawValue }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Map {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case map
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue {
    public static var coder: Supabase.Storage.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("map") {
                    return .map(try SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Map.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("list") {
                    return .list(try SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.List.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("struct") {
                    return .`struct`(try SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Struct.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .`struct`(let value): try SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Struct.coder.json(value)
                case .list(let value): try SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.List.coder.json(value)
                case .map(let value): try SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Map.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Struct: Hashable, Sendable, JSON.Coded {
        public let type: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Struct.TypeValue
        public var fields: [JSON]

        public init(fields: [JSON]) {
            self.fields = fields
            self.type = .`struct`
        }

        private init(type: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Struct.TypeValue, fields: [JSON]) {
            self.type = type
            self.fields = fields
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let type: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.List.TypeValue
        @Named("element-id")
        public var elementId: Int64
        public var element: JSON
        @Named("element-required")
        public var elementRequired: Bool

        public init(elementId: Int64, element: JSON, elementRequired: Bool) {
            self.elementId = elementId
            self.element = element
            self.elementRequired = elementRequired
            self.type = .list
        }

        private init(type: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.List.TypeValue, elementId: Int64, element: JSON, elementRequired: Bool) {
            self.type = type
            self.elementId = elementId
            self.element = element
            self.elementRequired = elementRequired
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Map: Hashable, Sendable, JSON.Coded {
        public let type: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Map.TypeValue
        @Named("key-id")
        public var keyId: Int64
        public var key: JSON
        @Named("value-id")
        public var valueId: Int64
        public var value: JSON
        @Named("value-required")
        public var valueRequired: Bool

        public init(keyId: Int64, key: JSON, valueId: Int64, value: JSON, valueRequired: Bool) {
            self.keyId = keyId
            self.key = key
            self.valueId = valueId
            self.value = value
            self.valueRequired = valueRequired
            self.type = .map
        }

        private init(
            type: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Map.TypeValue,
            keyId: Int64,
            key: JSON,
            valueId: Int64,
            value: JSON,
            valueRequired: Bool
        ) {
            self.type = type
            self.keyId = keyId
            self.key = key
            self.valueId = valueId
            self.value = value
            self.valueRequired = valueRequired
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields {
    public enum TypeValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case `struct`(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Struct)
        indirect case list(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.List)
        indirect case map(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Map)
        case other(JSON)
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `struct`
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: String
        public var type: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue
        public var required: Bool
        public var doc: String?

        public init(id: Int64, name: String, type: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue, required: Bool, doc: String? = nil) {
            self.id = id
            self.name = name
            self.type = type
            self.required = required
            self.doc = doc
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Spec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        @Named("source-id")
        public var sourceId: Int64
        public var name: String
        public var transform: String
        @Named("field-id")
        public var fieldId: Int64?

        public init(sourceId: Int64, name: String, transform: String, fieldId: Int64? = nil) {
            self.sourceId = sourceId
            self.name = name
            self.transform = transform
            self.fieldId = fieldId
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder.Fields.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder.Fields.NullOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nulls-first": .nullsFirst
            case "nulls-last": .nullsLast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nullsFirst: "nulls-first"
        case .nullsLast: "nulls-last"
        case .other(let value): value
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder.Fields {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder.Fields {
    public enum NullOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nullsFirst
        case nullsLast
        case other(String)
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        @Named("source-id")
        public var sourceId: Int64
        public var transform: String
        public var direction: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder.Fields.Direction
        @Named("null-order")
        public var nullOrder: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder.Fields.NullOrder

        public init(
            sourceId: Int64,
            transform: String,
            direction: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder.Fields.Direction,
            nullOrder: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder.Fields.NullOrder
        ) {
            self.sourceId = sourceId
            self.transform = transform
            self.direction = direction
            self.nullOrder = nullOrder
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schema: Hashable, Sendable, JSON.Coded {
        public let type: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.TypeValue
        public var fields: [SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields]
        @Named("schema-id")
        public var schemaId: Int64?
        @Named("identifier-field-ids")
        public var identifierFieldIds: [Int64]?

        public init(fields: [SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields], schemaId: Int64? = nil, identifierFieldIds: [Int64]? = nil) {
            self.fields = fields
            self.schemaId = schemaId
            self.identifierFieldIds = identifierFieldIds
            self.type = .`struct`
        }

        private init(
            type: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.TypeValue,
            fields: [SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields],
            schemaId: Int64?,
            identifierFieldIds: [Int64]?
        ) {
            self.type = type
            self.fields = fields
            self.schemaId = schemaId
            self.identifierFieldIds = identifierFieldIds
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Spec: Hashable, Sendable, JSON.Coded {
        public var fields: [SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Spec.Fields]
        @Named("spec-id")
        public var specId: Int64?

        public init(fields: [SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Spec.Fields], specId: Int64? = nil) {
            self.fields = fields
            self.specId = specId
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WriteOrder: Hashable, Sendable, JSON.Coded {
        public var fields: [SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder.Fields]
        @Named("order-id")
        public var orderId: Int64?

        public init(fields: [SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder.Fields], orderId: Int64? = nil) {
            self.fields = fields
            self.orderId = orderId
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Updates.Snapshot {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        public var operation: String?
        @Named("added-files-size")
        public var addedFilesSize: String?
        @Named("added-data-files")
        public var addedDataFiles: String?
        @Named("added-records")
        public var addedRecords: String?
        @Named("total-delete-files")
        public var totalDeleteFiles: String?
        @Named("total-records")
        public var totalRecords: String?
        @Named("total-position-deletes")
        public var totalPositionDeletes: String?
        @Named("total-equality-deletes")
        public var totalEqualityDeletes: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            operation: String? = nil,
            addedFilesSize: String? = nil,
            addedDataFiles: String? = nil,
            addedRecords: String? = nil,
            totalDeleteFiles: String? = nil,
            totalRecords: String? = nil,
            totalPositionDeletes: String? = nil,
            totalEqualityDeletes: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.operation = operation
            self.addedFilesSize = addedFilesSize
            self.addedDataFiles = addedDataFiles
            self.addedRecords = addedRecords
            self.totalDeleteFiles = totalDeleteFiles
            self.totalRecords = totalRecords
            self.totalPositionDeletes = totalPositionDeletes
            self.totalEqualityDeletes = totalEqualityDeletes
            self.additional = additional
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Updates {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snapshot: Hashable, Sendable, JSON.Coded {
        @Named("sequence-number")
        public var sequenceNumber: Int64?
        @Named("timestamp-ms")
        public var timestampMs: Int64?
        @Named("manifest-list")
        public var manifestList: String?
        public var summary: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Updates.Snapshot.Summary?
        @Named("schema-id")
        public var schemaId: Int64?
        @Rest
        public var additional: [String: JSON]

        public init(
            sequenceNumber: Int64? = nil,
            timestampMs: Int64? = nil,
            manifestList: String? = nil,
            summary: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Updates.Snapshot.Summary? = nil,
            schemaId: Int64? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.sequenceNumber = sequenceNumber
            self.timestampMs = timestampMs
            self.manifestList = manifestList
            self.summary = summary
            self.schemaId = schemaId
            self.additional = additional
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requirements: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var ref: String?
        public var uuid: String?
        public var args: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(type: String, ref: String? = nil, uuid: String? = nil, args: JSON? = nil, additional: [String: JSON] = [:]) {
            self.type = type
            self.ref = ref
            self.uuid = uuid
            self.args = args
            self.additional = additional
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Updates: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var snapshot: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Updates.Snapshot?
        @Named("ref-name")
        public var refName: String?
        public var type: String?
        public var args: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            action: String,
            snapshot: SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Updates.Snapshot? = nil,
            refName: String? = nil,
            type: String? = nil,
            args: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.action = action
            self.snapshot = snapshot
            self.refName = refName
            self.type = type
            self.args = args
            self.additional = additional
        }
    }
}
