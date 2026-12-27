import Supabase_Storage
import Testing

@Suite struct `Supabase.Storage.Token Tests` {}

extension `Supabase.Storage.Token Tests` {
    @Test
    func `a token made from a text is that text`() {
        let text = Swift.String("secret")
        let token = Supabase.Storage.Token(text)

        #expect(token.rawValue == "secret")
        #expect(token.description == "secret")
    }
}
