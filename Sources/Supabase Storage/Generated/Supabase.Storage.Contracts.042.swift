public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseStorageContracts.API.Render {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Image: Image.Interface, Sendable {
        public protocol Interface {
            var authenticated: SupabaseStorageContracts.API.Render.Image.Authenticated { get }
            var sign: SupabaseStorageContracts.API.Render.Image.Sign { get }
            var `public`: SupabaseStorageContracts.API.Render.Image.Public { get }
        }
    }
}

extension SupabaseStorageContracts.API.Render.Image: HTTP.Interface {}
