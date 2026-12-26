public import Supabase_Storage

extension Supabase.Storage.API {
    public enum Laws {}
}

extension Supabase.Storage.API.Laws {
    public static func reads(_ call: Supabase.Storage.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Supabase.Storage.API.router)
    }
}
