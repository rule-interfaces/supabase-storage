import Supabase_Storage
import Testing

@Suite struct `Supabase.Storage.Key Tests` {}

extension `Supabase.Storage.Key Tests` {
    @Test
    func `a key made from a text is that text`() {
        let text = Swift.String("secret")
        let key = Supabase.Storage.Key(text)

        #expect(key.rawValue == "secret")
        #expect(key.description == "secret")
    }
}
