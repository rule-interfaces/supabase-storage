public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseStorageContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Render: Render.Interface, Sendable {
        public protocol Interface {
            var image: SupabaseStorageContracts.API.Render.Image { get }
        }
    }
}

extension SupabaseStorageContracts.API.Render: HTTP.Interface {}
