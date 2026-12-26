public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseStorageContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Iceberg: Iceberg.Interface, Sendable {
        public protocol Interface {
            var bucket: SupabaseStorageContracts.API.Iceberg.Bucket { get }
            var v1: SupabaseStorageContracts.API.Iceberg.V1 { get }
        }
    }
}

extension SupabaseStorageContracts.API.Iceberg: HTTP.Interface {}
