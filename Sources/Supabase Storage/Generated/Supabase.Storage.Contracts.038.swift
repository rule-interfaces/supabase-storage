public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseStorageContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            var resumable: SupabaseStorageContracts.API.Upload.Resumable { get }
        }
    }
}

extension SupabaseStorageContracts.API.Upload: HTTP.Interface {}
