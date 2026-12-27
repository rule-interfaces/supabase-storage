import Supabase_Storage
import Testing

@Suite struct `Supabase.Storage.Project Tests` {}

extension `Supabase.Storage.Project Tests` {
    @Test
    func `a project made from a text is that text`() {
        let text = Swift.String("secret")
        let project = Supabase.Storage.Project(text)

        #expect(project.rawValue == "secret")
        #expect(project.description == "secret")
    }
}
