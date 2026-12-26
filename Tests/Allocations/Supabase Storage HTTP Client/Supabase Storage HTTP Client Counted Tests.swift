#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Supabase_Storage
    import Supabase_Storage_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origin of a project`() {
            let project: Supabase.Storage.Project = "abcdefghijklmnopqrst"
            Self.record("Supabase.Storage.origin(of:)", expected: 5) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Supabase.Storage.origin(of: project))
                } catch {}
            }
        }

        @Test
        func `Client with the key and the token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://abcdefghijklmnopqrst.supabase.co")
            let key: Supabase.Storage.Key = "key"
            let token: Supabase.Storage.Token = "token"
            Self.record("Supabase.Storage.client(at:key:token:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Supabase.Storage.client(at: origin, key: key, token: token, over: network))
                } catch {}
            }
        }
    }
#endif
