public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseStorageContracts.API.Iceberg {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var config: SupabaseStorageContracts.API.Iceberg.V1.Config { get }
            var namespaces: SupabaseStorageContracts.API.Iceberg.V1.Namespaces { get }
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg.V1: HTTP.Interface {}
