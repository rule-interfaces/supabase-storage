public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseStorageContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var buckets: SupabaseStorageContracts.API.Buckets { get }
            var object: SupabaseStorageContracts.API.Object { get }
            var health: SupabaseStorageContracts.API.Health { get }
            var iceberg: SupabaseStorageContracts.API.Iceberg { get }
            var vector: SupabaseStorageContracts.API.Vector { get }
            var upload: SupabaseStorageContracts.API.Upload { get }
            var render: SupabaseStorageContracts.API.Render { get }
            var cdn: SupabaseStorageContracts.API.Cdn { get }
        }
    }
}

extension SupabaseStorageContracts.API: HTTP.Interface {}
