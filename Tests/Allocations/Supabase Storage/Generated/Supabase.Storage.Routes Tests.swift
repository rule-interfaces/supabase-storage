#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Supabase_Storage
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("SupabaseStorageContracts.API.Buckets.Empty.route", expected: 3) { Benchmark.consume(SupabaseStorageContracts.API.Buckets.Empty.route) }
            Self.record("SupabaseStorageContracts.API.Buckets.List.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Buckets.List.route) }
            Self.record("SupabaseStorageContracts.API.Buckets.Create.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Buckets.Create.route) }
            Self.record("SupabaseStorageContracts.API.Buckets.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Buckets.Get.route) }
            Self.record("SupabaseStorageContracts.API.Buckets.Update.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Buckets.Update.route) }
            Self.record("SupabaseStorageContracts.API.Buckets.Delete.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Buckets.Delete.route) }
            Self.record("SupabaseStorageContracts.API.Object.Sign.CreateBucketNameRequest.route", expected: 2) {
                Benchmark.consume(SupabaseStorageContracts.API.Object.Sign.CreateBucketNameRequest.route)
            }
            Self.record("SupabaseStorageContracts.API.Object.Sign.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Sign.Get.route) }
            Self.record("SupabaseStorageContracts.API.Object.Sign.CreateBucketNameObjectName.route", expected: 2) {
                Benchmark.consume(SupabaseStorageContracts.API.Object.Sign.CreateBucketNameObjectName.route)
            }
            Self.record("SupabaseStorageContracts.API.Object.Move.Create.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Move.Create.route) }
            Self.record("SupabaseStorageContracts.API.Object.ListV2.List.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.ListV2.List.route) }
            Self.record("SupabaseStorageContracts.API.Object.List.List.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.List.List.route) }
            Self.record("SupabaseStorageContracts.API.Object.Copy.Create.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Copy.Create.route) }
            Self.record("SupabaseStorageContracts.API.Object.Authenticated.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Authenticated.Get.route) }
            Self.record("SupabaseStorageContracts.API.Object.Authenticated.Head.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Authenticated.Head.route) }
            Self.record("SupabaseStorageContracts.API.Object.Upload.Sign.Create.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Upload.Sign.Create.route) }
            Self.record("SupabaseStorageContracts.API.Object.Upload.Sign.Upload.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Upload.Sign.Upload.route) }
            Self.record("SupabaseStorageContracts.API.Object.Info.Authenticated.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Info.Authenticated.Get.route) }
            Self.record("SupabaseStorageContracts.API.Object.Info.Public.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Info.Public.Get.route) }
            Self.record("SupabaseStorageContracts.API.Object.Info.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Info.Get.route) }
            Self.record("SupabaseStorageContracts.API.Object.Public.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Public.Get.route) }
            Self.record("SupabaseStorageContracts.API.Object.Public.Head.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Public.Head.route) }
            Self.record("SupabaseStorageContracts.API.Object.DeleteBucketNameRequest.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.DeleteBucketNameRequest.route) }
            Self.record("SupabaseStorageContracts.API.Object.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Get.route) }
            Self.record("SupabaseStorageContracts.API.Object.Create.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Create.route) }
            Self.record("SupabaseStorageContracts.API.Object.Update.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Update.route) }
            Self.record("SupabaseStorageContracts.API.Object.DeleteBucketNameObjectName.route", expected: 2) {
                Benchmark.consume(SupabaseStorageContracts.API.Object.DeleteBucketNameObjectName.route)
            }
            Self.record("SupabaseStorageContracts.API.Object.Head.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Object.Head.route) }
            Self.record("SupabaseStorageContracts.API.Health.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Health.Get.route) }
            Self.record("SupabaseStorageContracts.API.Iceberg.Bucket.List.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Iceberg.Bucket.List.route) }
            Self.record("SupabaseStorageContracts.API.Iceberg.Bucket.Create.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Iceberg.Bucket.Create.route) }
            Self.record("SupabaseStorageContracts.API.Iceberg.Bucket.Delete.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Iceberg.Bucket.Delete.route) }
            Self.record("SupabaseStorageContracts.API.Iceberg.V1.Config.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Iceberg.V1.Config.Get.route) }
            Self.record("SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.List.route", expected: 4) {
                Benchmark.consume(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.List.route)
            }
            Self.record("SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Create.route", expected: 4) {
                Benchmark.consume(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Create.route)
            }
            Self.record("SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Get.route", expected: 4) { Benchmark.consume(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Get.route) }
            Self.record("SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Update.route", expected: 4) {
                Benchmark.consume(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Update.route)
            }
            Self.record("SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Delete.route", expected: 4) {
                Benchmark.consume(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Delete.route)
            }
            Self.record("SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Head.route", expected: 4) {
                Benchmark.consume(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Head.route)
            }
            Self.record("SupabaseStorageContracts.API.Iceberg.V1.Namespaces.List.route", expected: 3) { Benchmark.consume(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.List.route) }
            Self.record("SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Create.route", expected: 3) { Benchmark.consume(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Create.route) }
            Self.record("SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Get.route", expected: 3) { Benchmark.consume(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Get.route) }
            Self.record("SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Delete.route", expected: 3) { Benchmark.consume(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Delete.route) }
            Self.record("SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Head.route", expected: 3) { Benchmark.consume(SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Head.route) }
            Self.record("SupabaseStorageContracts.API.Vector.CreateIndex.Create.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Vector.CreateIndex.Create.route) }
            Self.record("SupabaseStorageContracts.API.Vector.DeleteIndex.Delete.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Vector.DeleteIndex.Delete.route) }
            Self.record("SupabaseStorageContracts.API.Vector.ListIndexes.List.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Vector.ListIndexes.List.route) }
            Self.record("SupabaseStorageContracts.API.Vector.GetIndex.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Vector.GetIndex.Get.route) }
            Self.record("SupabaseStorageContracts.API.Vector.CreateVectorBucket.Create.route", expected: 3) { Benchmark.consume(SupabaseStorageContracts.API.Vector.CreateVectorBucket.Create.route) }
            Self.record("SupabaseStorageContracts.API.Vector.DeleteVectorBucket.Delete.route", expected: 3) { Benchmark.consume(SupabaseStorageContracts.API.Vector.DeleteVectorBucket.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("SupabaseStorageContracts.API.Vector.ListVectorBuckets.List.route", expected: 3) { Benchmark.consume(SupabaseStorageContracts.API.Vector.ListVectorBuckets.List.route) }
            Self.record("SupabaseStorageContracts.API.Vector.GetVectorBucket.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Vector.GetVectorBucket.Get.route) }
            Self.record("SupabaseStorageContracts.API.Vector.PutVectors.Update.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Vector.PutVectors.Update.route) }
            Self.record("SupabaseStorageContracts.API.Vector.QueryVectors.Query.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Vector.QueryVectors.Query.route) }
            Self.record("SupabaseStorageContracts.API.Vector.DeleteVectors.Delete.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Vector.DeleteVectors.Delete.route) }
            Self.record("SupabaseStorageContracts.API.Vector.ListVectors.List.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Vector.ListVectors.List.route) }
            Self.record("SupabaseStorageContracts.API.Vector.GetVectors.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Vector.GetVectors.Get.route) }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.Sign.CreateHeaders.route", expected: 2) {
                Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.Sign.CreateHeaders.route)
            }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.Sign.OptionsHeaders.route", expected: 2) {
                Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.Sign.OptionsHeaders.route)
            }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.Sign.CreateUploadId.route", expected: 2) {
                Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.Sign.CreateUploadId.route)
            }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.Sign.Replace.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.Sign.Replace.route) }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.Sign.Update.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.Sign.Update.route) }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.Sign.Delete.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.Sign.Delete.route) }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.Sign.Head.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.Sign.Head.route) }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.Sign.OptionsUploadId.route", expected: 2) {
                Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.Sign.OptionsUploadId.route)
            }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.CreateHeaders.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.CreateHeaders.route) }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.Options.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.Options.route) }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.CreateUploadId.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.CreateUploadId.route) }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.Replace.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.Replace.route) }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.Update.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.Update.route) }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.Delete.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.Delete.route) }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.Head.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.Head.route) }
            Self.record("SupabaseStorageContracts.API.Upload.Resumable.OptionsUploadId.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Upload.Resumable.OptionsUploadId.route) }
            Self.record("SupabaseStorageContracts.API.Render.Image.Authenticated.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Render.Image.Authenticated.Get.route) }
            Self.record("SupabaseStorageContracts.API.Render.Image.Sign.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Render.Image.Sign.Get.route) }
            Self.record("SupabaseStorageContracts.API.Render.Image.Public.Get.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Render.Image.Public.Get.route) }
            Self.record("SupabaseStorageContracts.API.Cdn.Delete.route", expected: 2) { Benchmark.consume(SupabaseStorageContracts.API.Cdn.Delete.route) }
        }
    }
#endif
