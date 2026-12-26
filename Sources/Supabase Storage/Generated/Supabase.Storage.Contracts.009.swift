public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseStorageContracts.API.Object {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            var sign: SupabaseStorageContracts.API.Object.Upload.Sign { get }
        }
    }
}

extension SupabaseStorageContracts.API.Object.Upload: HTTP.Interface {}
