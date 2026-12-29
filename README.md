# supabase-storage

An unofficial interface for the Supabase API. Not affiliated with or endorsed by Supabase.

A Swift interface to the Supabase Storage API.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/supabase-storage", branch: "main")`
- `.product(name: "Supabase Storage", package: "supabase-storage")`
- `.product(name: "Supabase Storage HTTP Client", package: "supabase-storage")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Supabase Storage Test Support", package: "supabase-storage")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Supabase Storage` (library)
- `Supabase Storage HTTP Client` (library)
- `Supabase Storage Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Supabase_Storage

- `Supabase.Storage.API` (typealias)
- `Supabase.Storage.Key` (struct)
- `Supabase.Storage.Path` (struct)
- `Supabase.Storage.Path.Bucket` (struct)
- `Supabase.Storage.Path.Buckets` (struct)
- `Supabase.Storage.Path.Cdn` (struct)
- `Supabase.Storage.Path.Cdn.Item` (struct)
- `Supabase.Storage.Path.Health` (struct)
- `Supabase.Storage.Path.Iceberg` (struct)
- `Supabase.Storage.Path.Iceberg.Bucket` (struct)
- `Supabase.Storage.Path.Iceberg.BucketStep` (struct)
- `Supabase.Storage.Path.Iceberg.Prefix` (struct)
- `Supabase.Storage.Path.Iceberg.Prefix.Namespace` (struct)
- `Supabase.Storage.Path.Iceberg.Prefix.Namespace.Table` (struct)
- `Supabase.Storage.Path.Iceberg.Prefix.Namespace.Tables` (struct)
- `Supabase.Storage.Path.Iceberg.Prefix.Namespaces` (struct)
- `Supabase.Storage.Path.Iceberg.V1` (struct)
- `Supabase.Storage.Path.Iceberg.V1.Config` (struct)
- `Supabase.Storage.Path.Object` (struct)
- `Supabase.Storage.Path.Object.Authenticated` (struct)
- `Supabase.Storage.Path.Object.Authenticated.Item` (struct)
- `Supabase.Storage.Path.Object.Copy` (struct)
- `Supabase.Storage.Path.Object.Info` (struct)
- `Supabase.Storage.Path.Object.Info.Authenticated` (struct)
- `Supabase.Storage.Path.Object.Info.Authenticated.Item` (struct)
- `Supabase.Storage.Path.Object.Info.Item` (struct)
- `Supabase.Storage.Path.Object.Info.Public` (struct)
- `Supabase.Storage.Path.Object.Info.Public.Item` (struct)
- `Supabase.Storage.Path.Object.Item` (struct)
- `Supabase.Storage.Path.Object.List` (struct)
- `Supabase.Storage.Path.Object.List.Item` (struct)
- `Supabase.Storage.Path.Object.ListV2` (struct)
- `Supabase.Storage.Path.Object.ListV2.Item` (struct)
- `Supabase.Storage.Path.Object.Move` (struct)
- `Supabase.Storage.Path.Object.Public` (struct)
- `Supabase.Storage.Path.Object.Public.Item` (struct)
- `Supabase.Storage.Path.Object.Sign` (struct)
- `Supabase.Storage.Path.Object.Sign.Item` (struct)
- `Supabase.Storage.Path.Object.Sign.ItemStep` (struct)
- `Supabase.Storage.Path.Object.Upload` (struct)
- `Supabase.Storage.Path.Object.Upload.Sign` (struct)
- `Supabase.Storage.Path.Object.Upload.SignStep` (struct)
- `Supabase.Storage.Path.Objects` (struct)
- `Supabase.Storage.Path.Render` (struct)
- `Supabase.Storage.Path.Render.Image` (struct)
- `Supabase.Storage.Path.Render.Image.Authenticated` (struct)
- `Supabase.Storage.Path.Render.Image.Authenticated.Item` (struct)
- `Supabase.Storage.Path.Render.Image.Public` (struct)
- `Supabase.Storage.Path.Render.Image.Public.Item` (struct)
- `Supabase.Storage.Path.Render.Image.Sign` (struct)
- `Supabase.Storage.Path.Render.Image.Sign.Item` (struct)
- `Supabase.Storage.Path.Upload` (struct)
- `Supabase.Storage.Path.Upload.Resumable` (struct)
- `Supabase.Storage.Path.Upload.Resumable.Sign` (struct)
- `Supabase.Storage.Path.Upload.Resumable.SignStep` (struct)
- `Supabase.Storage.Path.Upload.ResumableStep` (struct)
- `Supabase.Storage.Path.Vector` (struct)
- `Supabase.Storage.Path.Vector.CreateIndex` (struct)
- `Supabase.Storage.Path.Vector.CreateVectorBucket` (struct)
- `Supabase.Storage.Path.Vector.DeleteIndex` (struct)
- `Supabase.Storage.Path.Vector.DeleteVectorBucket` (struct)
- `Supabase.Storage.Path.Vector.DeleteVectors` (struct)
- `Supabase.Storage.Path.Vector.GetIndex` (struct)
- `Supabase.Storage.Path.Vector.GetVectorBucket` (struct)
- `Supabase.Storage.Path.Vector.GetVectors` (struct)
- `Supabase.Storage.Path.Vector.ListIndexes` (struct)
- `Supabase.Storage.Path.Vector.ListVectorBuckets` (struct)
- `Supabase.Storage.Path.Vector.ListVectors` (struct)
- `Supabase.Storage.Path.Vector.PutVectors` (struct)
- `Supabase.Storage.Path.Vector.QueryVectors` (struct)
- `Supabase.Storage.Project` (struct)
- `Supabase.Storage.Token` (struct)
- `SupabaseStorageContracts` (enum)
- `SupabaseStorageContracts.API` (struct)
- `SupabaseStorageContracts.API.Buckets` (struct)
- `SupabaseStorageContracts.API.Buckets.Interface` (protocol)
- `SupabaseStorageContracts.API.Buckets.Reply` (enum)
- `SupabaseStorageContracts.API.Buckets.Reply.Create` (struct)
- `SupabaseStorageContracts.API.Buckets.Reply.Delete` (struct)
- `SupabaseStorageContracts.API.Buckets.Reply.Empty` (struct)
- `SupabaseStorageContracts.API.Buckets.Reply.Get` (struct)
- `SupabaseStorageContracts.API.Buckets.Reply.Get.TypeValue` (enum)
- `SupabaseStorageContracts.API.Buckets.Reply.List` (struct)
- `SupabaseStorageContracts.API.Buckets.Reply.List.TypeValue` (enum)
- `SupabaseStorageContracts.API.Buckets.Reply.Update` (struct)
- `SupabaseStorageContracts.API.Buckets.Request` (enum)
- `SupabaseStorageContracts.API.Buckets.Request.Create` (struct)
- `SupabaseStorageContracts.API.Buckets.Request.Create.FileSizeLimit` (enum)
- `SupabaseStorageContracts.API.Buckets.Request.Create.TypeValue` (enum)
- `SupabaseStorageContracts.API.Buckets.Request.Create.VersioningStatus` (enum)
- `SupabaseStorageContracts.API.Buckets.Request.ListQuery` (struct)
- `SupabaseStorageContracts.API.Buckets.Request.ListQuery.SortColumn` (enum)
- `SupabaseStorageContracts.API.Buckets.Request.ListQuery.SortOrder` (enum)
- `SupabaseStorageContracts.API.Buckets.Request.Update` (struct)
- `SupabaseStorageContracts.API.Buckets.Request.Update.FileSizeLimit` (enum)
- `SupabaseStorageContracts.API.Buckets.Request.Update.VersioningStatus` (enum)
- `SupabaseStorageContracts.API.Cdn` (struct)
- `SupabaseStorageContracts.API.Cdn.Interface` (protocol)
- `SupabaseStorageContracts.API.Cdn.Reply` (enum)
- `SupabaseStorageContracts.API.Cdn.Reply.Delete` (struct)
- `SupabaseStorageContracts.API.Health` (struct)
- `SupabaseStorageContracts.API.Health.Interface` (protocol)
- `SupabaseStorageContracts.API.Health.Reply` (enum)
- `SupabaseStorageContracts.API.Health.Reply.Get` (struct)
- `SupabaseStorageContracts.API.Iceberg` (struct)
- `SupabaseStorageContracts.API.Iceberg.Bucket` (struct)
- `SupabaseStorageContracts.API.Iceberg.Bucket.Interface` (protocol)
- `SupabaseStorageContracts.API.Iceberg.Bucket.Reply` (enum)
- `SupabaseStorageContracts.API.Iceberg.Bucket.Reply.Delete` (struct)
- `SupabaseStorageContracts.API.Iceberg.Bucket.Request` (enum)
- `SupabaseStorageContracts.API.Iceberg.Bucket.Request.Create` (struct)
- `SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery` (struct)
- `SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery.SortColumn` (enum)
- `SupabaseStorageContracts.API.Iceberg.Bucket.Request.ListQuery.SortOrder` (enum)
- `SupabaseStorageContracts.API.Iceberg.Interface` (protocol)
- `SupabaseStorageContracts.API.Iceberg.V1` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Config` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Config.Interface` (protocol)
- `SupabaseStorageContracts.API.Iceberg.V1.Config.Reply` (enum)
- `SupabaseStorageContracts.API.Iceberg.V1.Config.Reply.Get` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Config.Reply.Get.Overrides` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Config.Request` (enum)
- `SupabaseStorageContracts.API.Iceberg.V1.Config.Request.GetQuery` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Interface` (protocol)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Interface` (protocol)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Reply` (enum)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Reply.List` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Request` (enum)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Request.Create` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Request.ListQuery` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Interface` (protocol)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Reply` (enum)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Reply.List` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Reply.List.Identifiers` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request` (enum)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue` (enum)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.List` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.List.TypeValue` (enum)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Map` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Map.TypeValue` (enum)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Struct` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.Fields.TypeValue.Struct.TypeValue` (enum)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Schema.TypeValue` (enum)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Spec` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.Spec.Fields` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder.Fields` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder.Fields.Direction` (enum)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Create.WriteOrder.Fields.NullOrder` (enum)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.DeleteQuery` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.ListQuery` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Requirements` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Updates` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Updates.Snapshot` (struct)
- `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables.Request.Update.Updates.Snapshot.Summary` (struct)
- `SupabaseStorageContracts.API.Interface` (protocol)
- `SupabaseStorageContracts.API.Object` (struct)
- `SupabaseStorageContracts.API.Object.Authenticated` (struct)
- `SupabaseStorageContracts.API.Object.Authenticated.Interface` (protocol)
- `SupabaseStorageContracts.API.Object.Authenticated.Reply` (enum)
- `SupabaseStorageContracts.API.Object.Authenticated.Reply.HeadHeaders` (struct)
- `SupabaseStorageContracts.API.Object.Authenticated.Reply.HeadHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Object.Authenticated.Request` (enum)
- `SupabaseStorageContracts.API.Object.Authenticated.Request.GetQuery` (struct)
- `SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery` (struct)
- `SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery.Format` (enum)
- `SupabaseStorageContracts.API.Object.Authenticated.Request.HeadQuery.Resize` (enum)
- `SupabaseStorageContracts.API.Object.Copy` (struct)
- `SupabaseStorageContracts.API.Object.Copy.Interface` (protocol)
- `SupabaseStorageContracts.API.Object.Copy.Reply` (enum)
- `SupabaseStorageContracts.API.Object.Copy.Reply.Create` (struct)
- `SupabaseStorageContracts.API.Object.Copy.Reply.Create.Buckets` (struct)
- `SupabaseStorageContracts.API.Object.Copy.Reply.Create.Buckets.TypeValue` (enum)
- `SupabaseStorageContracts.API.Object.Copy.Request` (enum)
- `SupabaseStorageContracts.API.Object.Copy.Request.Create` (struct)
- `SupabaseStorageContracts.API.Object.Copy.Request.Create.Metadata` (struct)
- `SupabaseStorageContracts.API.Object.Info` (struct)
- `SupabaseStorageContracts.API.Object.Info.Authenticated` (struct)
- `SupabaseStorageContracts.API.Object.Info.Authenticated.Interface` (protocol)
- `SupabaseStorageContracts.API.Object.Info.Authenticated.Request` (enum)
- `SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery` (struct)
- `SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery.Format` (enum)
- `SupabaseStorageContracts.API.Object.Info.Authenticated.Request.GetQuery.Resize` (enum)
- `SupabaseStorageContracts.API.Object.Info.Interface` (protocol)
- `SupabaseStorageContracts.API.Object.Info.Public` (struct)
- `SupabaseStorageContracts.API.Object.Info.Public.Interface` (protocol)
- `SupabaseStorageContracts.API.Object.Info.Public.Request` (enum)
- `SupabaseStorageContracts.API.Object.Info.Public.Request.GetQuery` (struct)
- `SupabaseStorageContracts.API.Object.Info.Public.Request.GetQuery.Format` (enum)
- `SupabaseStorageContracts.API.Object.Info.Public.Request.GetQuery.Resize` (enum)
- `SupabaseStorageContracts.API.Object.Info.Request` (enum)
- `SupabaseStorageContracts.API.Object.Info.Request.GetQuery` (struct)
- `SupabaseStorageContracts.API.Object.Info.Request.GetQuery.Format` (enum)
- `SupabaseStorageContracts.API.Object.Info.Request.GetQuery.Resize` (enum)
- `SupabaseStorageContracts.API.Object.Interface` (protocol)
- `SupabaseStorageContracts.API.Object.List` (struct)
- `SupabaseStorageContracts.API.Object.List.Interface` (protocol)
- `SupabaseStorageContracts.API.Object.List.Request` (enum)
- `SupabaseStorageContracts.API.Object.List.Request.List` (struct)
- `SupabaseStorageContracts.API.Object.List.Request.List.SortBy` (struct)
- `SupabaseStorageContracts.API.Object.List.Request.List.SortBy.Column` (enum)
- `SupabaseStorageContracts.API.Object.List.Request.List.SortBy.Order` (enum)
- `SupabaseStorageContracts.API.Object.ListV2` (struct)
- `SupabaseStorageContracts.API.Object.ListV2.Interface` (protocol)
- `SupabaseStorageContracts.API.Object.ListV2.Reply` (enum)
- `SupabaseStorageContracts.API.Object.ListV2.Reply.List` (struct)
- `SupabaseStorageContracts.API.Object.ListV2.Request` (enum)
- `SupabaseStorageContracts.API.Object.ListV2.Request.List` (struct)
- `SupabaseStorageContracts.API.Object.ListV2.Request.List.SortBy` (struct)
- `SupabaseStorageContracts.API.Object.ListV2.Request.List.SortBy.Column` (enum)
- `SupabaseStorageContracts.API.Object.ListV2.Request.List.SortBy.Order` (enum)
- `SupabaseStorageContracts.API.Object.Move` (struct)
- `SupabaseStorageContracts.API.Object.Move.Interface` (protocol)
- `SupabaseStorageContracts.API.Object.Move.Reply` (enum)
- `SupabaseStorageContracts.API.Object.Move.Reply.Create` (struct)
- `SupabaseStorageContracts.API.Object.Move.Request` (enum)
- `SupabaseStorageContracts.API.Object.Move.Request.Create` (struct)
- `SupabaseStorageContracts.API.Object.Public` (struct)
- `SupabaseStorageContracts.API.Object.Public.Interface` (protocol)
- `SupabaseStorageContracts.API.Object.Public.Reply` (enum)
- `SupabaseStorageContracts.API.Object.Public.Reply.HeadHeaders` (struct)
- `SupabaseStorageContracts.API.Object.Public.Reply.HeadHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Object.Public.Request` (enum)
- `SupabaseStorageContracts.API.Object.Public.Request.GetQuery` (struct)
- `SupabaseStorageContracts.API.Object.Public.Request.HeadQuery` (struct)
- `SupabaseStorageContracts.API.Object.Public.Request.HeadQuery.Format` (enum)
- `SupabaseStorageContracts.API.Object.Public.Request.HeadQuery.Resize` (enum)
- `SupabaseStorageContracts.API.Object.Reply` (enum)
- `SupabaseStorageContracts.API.Object.Reply.Create` (struct)
- `SupabaseStorageContracts.API.Object.Reply.DeleteBucketNameObjectName` (struct)
- `SupabaseStorageContracts.API.Object.Reply.DeleteBucketNameRequest` (struct)
- `SupabaseStorageContracts.API.Object.Reply.DeleteBucketNameRequest.Buckets` (struct)
- `SupabaseStorageContracts.API.Object.Reply.DeleteBucketNameRequest.Buckets.TypeValue` (enum)
- `SupabaseStorageContracts.API.Object.Reply.HeadHeaders` (struct)
- `SupabaseStorageContracts.API.Object.Reply.HeadHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Object.Reply.Update` (struct)
- `SupabaseStorageContracts.API.Object.Request` (enum)
- `SupabaseStorageContracts.API.Object.Request.Create` (struct)
- `SupabaseStorageContracts.API.Object.Request.Create.Values` (struct)
- `SupabaseStorageContracts.API.Object.Request.CreateHeaders` (struct)
- `SupabaseStorageContracts.API.Object.Request.CreateHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Object.Request.DeleteBucketNameObjectNameQuery` (struct)
- `SupabaseStorageContracts.API.Object.Request.DeleteBucketNameRequest` (struct)
- `SupabaseStorageContracts.API.Object.Request.GetQuery` (struct)
- `SupabaseStorageContracts.API.Object.Request.HeadQuery` (struct)
- `SupabaseStorageContracts.API.Object.Request.HeadQuery.Format` (enum)
- `SupabaseStorageContracts.API.Object.Request.HeadQuery.Resize` (enum)
- `SupabaseStorageContracts.API.Object.Request.Update` (struct)
- `SupabaseStorageContracts.API.Object.Request.Update.Values` (struct)
- `SupabaseStorageContracts.API.Object.Request.UpdateHeaders` (struct)
- `SupabaseStorageContracts.API.Object.Request.UpdateHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Object.Sign` (struct)
- `SupabaseStorageContracts.API.Object.Sign.Interface` (protocol)
- `SupabaseStorageContracts.API.Object.Sign.Reply` (enum)
- `SupabaseStorageContracts.API.Object.Sign.Reply.CreateBucketNameObjectName` (struct)
- `SupabaseStorageContracts.API.Object.Sign.Reply.CreateBucketNameRequest` (struct)
- `SupabaseStorageContracts.API.Object.Sign.Request` (enum)
- `SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName` (struct)
- `SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName.Transform` (struct)
- `SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName.Transform.Format` (enum)
- `SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameObjectName.Transform.Resize` (enum)
- `SupabaseStorageContracts.API.Object.Sign.Request.CreateBucketNameRequest` (struct)
- `SupabaseStorageContracts.API.Object.Sign.Request.GetQuery` (struct)
- `SupabaseStorageContracts.API.Object.Upload` (struct)
- `SupabaseStorageContracts.API.Object.Upload.Interface` (protocol)
- `SupabaseStorageContracts.API.Object.Upload.Sign` (struct)
- `SupabaseStorageContracts.API.Object.Upload.Sign.Interface` (protocol)
- `SupabaseStorageContracts.API.Object.Upload.Sign.Reply` (enum)
- `SupabaseStorageContracts.API.Object.Upload.Sign.Reply.Create` (struct)
- `SupabaseStorageContracts.API.Object.Upload.Sign.Reply.Upload` (struct)
- `SupabaseStorageContracts.API.Object.Upload.Sign.Request` (enum)
- `SupabaseStorageContracts.API.Object.Upload.Sign.Request.CreateHeaders` (struct)
- `SupabaseStorageContracts.API.Object.Upload.Sign.Request.CreateHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Object.Upload.Sign.Request.Upload` (struct)
- `SupabaseStorageContracts.API.Object.Upload.Sign.Request.Upload.Values` (struct)
- `SupabaseStorageContracts.API.Object.Upload.Sign.Request.UploadHeaders` (struct)
- `SupabaseStorageContracts.API.Object.Upload.Sign.Request.UploadHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Object.Upload.Sign.Request.UploadQuery` (struct)
- `SupabaseStorageContracts.API.Render` (struct)
- `SupabaseStorageContracts.API.Render.Image` (struct)
- `SupabaseStorageContracts.API.Render.Image.Authenticated` (struct)
- `SupabaseStorageContracts.API.Render.Image.Authenticated.Interface` (protocol)
- `SupabaseStorageContracts.API.Render.Image.Authenticated.Request` (enum)
- `SupabaseStorageContracts.API.Render.Image.Authenticated.Request.GetQuery` (struct)
- `SupabaseStorageContracts.API.Render.Image.Authenticated.Request.GetQuery.Format` (enum)
- `SupabaseStorageContracts.API.Render.Image.Authenticated.Request.GetQuery.Resize` (enum)
- `SupabaseStorageContracts.API.Render.Image.Interface` (protocol)
- `SupabaseStorageContracts.API.Render.Image.Public` (struct)
- `SupabaseStorageContracts.API.Render.Image.Public.Interface` (protocol)
- `SupabaseStorageContracts.API.Render.Image.Public.Request` (enum)
- `SupabaseStorageContracts.API.Render.Image.Public.Request.GetQuery` (struct)
- `SupabaseStorageContracts.API.Render.Image.Public.Request.GetQuery.Format` (enum)
- `SupabaseStorageContracts.API.Render.Image.Public.Request.GetQuery.Resize` (enum)
- `SupabaseStorageContracts.API.Render.Image.Sign` (struct)
- `SupabaseStorageContracts.API.Render.Image.Sign.Interface` (protocol)
- `SupabaseStorageContracts.API.Render.Image.Sign.Request` (enum)
- `SupabaseStorageContracts.API.Render.Image.Sign.Request.GetQuery` (struct)
- `SupabaseStorageContracts.API.Render.Interface` (protocol)
- `SupabaseStorageContracts.API.Upload` (struct)
- `SupabaseStorageContracts.API.Upload.Interface` (protocol)
- `SupabaseStorageContracts.API.Upload.Resumable` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Interface` (protocol)
- `SupabaseStorageContracts.API.Upload.Resumable.Reply` (enum)
- `SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateHeaders2` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateHeaders2.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateUploadIdHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Reply.CreateUploadIdHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Reply.HeadHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Reply.HeadHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsUploadIdHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Reply.OptionsUploadIdHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Reply.ReplaceHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Reply.ReplaceHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Reply.UpdateHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Reply.UpdateHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Request` (enum)
- `SupabaseStorageContracts.API.Upload.Resumable.Request.CreateHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Request.CreateHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Request.CreateUploadIdHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Request.CreateUploadIdHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Request.DeleteHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Request.DeleteHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Request.HeadHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Request.HeadHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Request.ReplaceHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Request.ReplaceHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Request.UpdateHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Request.UpdateHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Interface` (protocol)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply` (enum)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.CreateHeaders2` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.CreateHeaders2.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.CreateUploadIdHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.CreateUploadIdHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.HeadHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.HeadHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.OptionsHeaders2` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.OptionsHeaders2.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.OptionsUploadIdHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.OptionsUploadIdHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.ReplaceHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.ReplaceHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.UpdateHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Reply.UpdateHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request` (enum)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.CreateHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.CreateHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.CreateUploadIdHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.CreateUploadIdHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.DeleteHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.DeleteHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.HeadHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.HeadHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.OptionsHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.OptionsHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.OptionsUploadIdHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.OptionsUploadIdHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.ReplaceHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.ReplaceHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.UpdateHeaders` (struct)
- `SupabaseStorageContracts.API.Upload.Resumable.Sign.Request.UpdateHeaders.Values` (struct)
- `SupabaseStorageContracts.API.Vector` (struct)
- `SupabaseStorageContracts.API.Vector.CreateIndex` (struct)
- `SupabaseStorageContracts.API.Vector.CreateIndex.Interface` (protocol)
- `SupabaseStorageContracts.API.Vector.CreateIndex.Request` (enum)
- `SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create` (struct)
- `SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.DataType` (enum)
- `SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.DistanceMetric` (enum)
- `SupabaseStorageContracts.API.Vector.CreateIndex.Request.Create.MetadataConfiguration` (struct)
- `SupabaseStorageContracts.API.Vector.CreateVectorBucket` (struct)
- `SupabaseStorageContracts.API.Vector.CreateVectorBucket.Interface` (protocol)
- `SupabaseStorageContracts.API.Vector.CreateVectorBucket.Request` (enum)
- `SupabaseStorageContracts.API.Vector.CreateVectorBucket.Request.Create` (struct)
- `SupabaseStorageContracts.API.Vector.DeleteIndex` (struct)
- `SupabaseStorageContracts.API.Vector.DeleteIndex.Interface` (protocol)
- `SupabaseStorageContracts.API.Vector.DeleteIndex.Request` (enum)
- `SupabaseStorageContracts.API.Vector.DeleteIndex.Request.Delete` (struct)
- `SupabaseStorageContracts.API.Vector.DeleteVectorBucket` (struct)
- `SupabaseStorageContracts.API.Vector.DeleteVectorBucket.Interface` (protocol)
- `SupabaseStorageContracts.API.Vector.DeleteVectorBucket.Request` (enum)
- `SupabaseStorageContracts.API.Vector.DeleteVectorBucket.Request.Delete` (struct)
- `SupabaseStorageContracts.API.Vector.DeleteVectors` (struct)
- `SupabaseStorageContracts.API.Vector.DeleteVectors.Interface` (protocol)
- `SupabaseStorageContracts.API.Vector.DeleteVectors.Request` (enum)
- `SupabaseStorageContracts.API.Vector.DeleteVectors.Request.Delete` (struct)
- `SupabaseStorageContracts.API.Vector.GetIndex` (struct)
- `SupabaseStorageContracts.API.Vector.GetIndex.Interface` (protocol)
- `SupabaseStorageContracts.API.Vector.GetIndex.Reply` (enum)
- `SupabaseStorageContracts.API.Vector.GetIndex.Reply.Get` (struct)
- `SupabaseStorageContracts.API.Vector.GetIndex.Reply.Get.Index` (struct)
- `SupabaseStorageContracts.API.Vector.GetIndex.Request` (enum)
- `SupabaseStorageContracts.API.Vector.GetIndex.Request.Get` (struct)
- `SupabaseStorageContracts.API.Vector.GetVectorBucket` (struct)
- `SupabaseStorageContracts.API.Vector.GetVectorBucket.Interface` (protocol)
- `SupabaseStorageContracts.API.Vector.GetVectorBucket.Reply` (enum)
- `SupabaseStorageContracts.API.Vector.GetVectorBucket.Reply.Get` (struct)
- `SupabaseStorageContracts.API.Vector.GetVectorBucket.Reply.Get.VectorBucket` (struct)
- `SupabaseStorageContracts.API.Vector.GetVectorBucket.Request` (enum)
- `SupabaseStorageContracts.API.Vector.GetVectorBucket.Request.Get` (struct)
- `SupabaseStorageContracts.API.Vector.GetVectors` (struct)
- `SupabaseStorageContracts.API.Vector.GetVectors.Interface` (protocol)
- `SupabaseStorageContracts.API.Vector.GetVectors.Reply` (enum)
- `SupabaseStorageContracts.API.Vector.GetVectors.Reply.Get` (struct)
- `SupabaseStorageContracts.API.Vector.GetVectors.Reply.Get.Vectors` (struct)
- `SupabaseStorageContracts.API.Vector.GetVectors.Reply.Get.Vectors.Data` (struct)
- `SupabaseStorageContracts.API.Vector.GetVectors.Request` (enum)
- `SupabaseStorageContracts.API.Vector.GetVectors.Request.Get` (struct)
- `SupabaseStorageContracts.API.Vector.Interface` (protocol)
- `SupabaseStorageContracts.API.Vector.ListIndexes` (struct)
- `SupabaseStorageContracts.API.Vector.ListIndexes.Interface` (protocol)
- `SupabaseStorageContracts.API.Vector.ListIndexes.Reply` (enum)
- `SupabaseStorageContracts.API.Vector.ListIndexes.Reply.List` (struct)
- `SupabaseStorageContracts.API.Vector.ListIndexes.Reply.List.Indexes` (struct)
- `SupabaseStorageContracts.API.Vector.ListIndexes.Request` (enum)
- `SupabaseStorageContracts.API.Vector.ListIndexes.Request.List` (struct)
- `SupabaseStorageContracts.API.Vector.ListVectorBuckets` (struct)
- `SupabaseStorageContracts.API.Vector.ListVectorBuckets.Interface` (protocol)
- `SupabaseStorageContracts.API.Vector.ListVectorBuckets.Reply` (enum)
- `SupabaseStorageContracts.API.Vector.ListVectorBuckets.Reply.List` (struct)
- `SupabaseStorageContracts.API.Vector.ListVectorBuckets.Reply.List.VectorBuckets` (struct)
- `SupabaseStorageContracts.API.Vector.ListVectorBuckets.Request` (enum)
- `SupabaseStorageContracts.API.Vector.ListVectorBuckets.Request.List` (struct)
- `SupabaseStorageContracts.API.Vector.ListVectors` (struct)
- `SupabaseStorageContracts.API.Vector.ListVectors.Interface` (protocol)
- `SupabaseStorageContracts.API.Vector.ListVectors.Reply` (enum)
- `SupabaseStorageContracts.API.Vector.ListVectors.Reply.List` (struct)
- `SupabaseStorageContracts.API.Vector.ListVectors.Reply.List.Vectors` (struct)
- `SupabaseStorageContracts.API.Vector.ListVectors.Reply.List.Vectors.Data` (struct)
- `SupabaseStorageContracts.API.Vector.ListVectors.Request` (enum)
- `SupabaseStorageContracts.API.Vector.ListVectors.Request.List` (struct)
- `SupabaseStorageContracts.API.Vector.PutVectors` (struct)
- `SupabaseStorageContracts.API.Vector.PutVectors.Interface` (protocol)
- `SupabaseStorageContracts.API.Vector.PutVectors.Request` (enum)
- `SupabaseStorageContracts.API.Vector.PutVectors.Request.Update` (struct)
- `SupabaseStorageContracts.API.Vector.PutVectors.Request.Update.Vectors` (struct)
- `SupabaseStorageContracts.API.Vector.PutVectors.Request.Update.Vectors.Data` (struct)
- `SupabaseStorageContracts.API.Vector.PutVectors.Request.Update.Vectors.Metadata` (enum)
- `SupabaseStorageContracts.API.Vector.QueryVectors` (struct)
- `SupabaseStorageContracts.API.Vector.QueryVectors.Interface` (protocol)
- `SupabaseStorageContracts.API.Vector.QueryVectors.Reply` (enum)
- `SupabaseStorageContracts.API.Vector.QueryVectors.Reply.Query` (struct)
- `SupabaseStorageContracts.API.Vector.QueryVectors.Reply.Query.Vectors` (struct)
- `SupabaseStorageContracts.API.Vector.QueryVectors.Reply.Query.Vectors.Data` (struct)
- `SupabaseStorageContracts.API.Vector.QueryVectors.Request` (enum)
- `SupabaseStorageContracts.API.Vector.QueryVectors.Request.Query` (struct)
- `SupabaseStorageContracts.API.Vector.QueryVectors.Request.Query.QueryVector` (struct)

### Supabase_Storage_Test_Support

- `SupabaseStorageContracts.API.Laws` (enum)

### Supabase_Storage_Types

- `Supabase.Storage` (enum)
- `Supabase.Storage.Alternatives` (struct)
- `Supabase.Storage.Alternatives.Buffer` (typealias)
- `Supabase.Storage.Alternatives.Failure` (typealias)
- `Supabase.Storage.Alternatives.Input` (typealias)
- `Supabase.Storage.AnalyticsBucket` (struct)
- `Supabase.Storage.Failure` (enum)
- `Supabase.Storage.Failure.Explanation` (struct)
- `Supabase.Storage.Failure.Refusal` (struct)
- `Supabase.Storage.Failure.Refusal.Body` (typealias)
- `Supabase.Storage.Failure.Refusal.Buffer` (typealias)
- `Supabase.Storage.Failure.Refusal.Failure` (typealias)
- `Supabase.Storage.Failure.Refusal.Input` (typealias)
- `Supabase.Storage.Failure.Refusal.Output` (typealias)
- `Supabase.Storage.NamespaceMetadata` (struct)
- `Supabase.Storage.ObjectEntry` (struct)
- `Supabase.Storage.ObjectEntry.Buckets` (struct)
- `Supabase.Storage.ObjectEntry.Buckets.TypeValue` (enum)
- `Supabase.Storage.ObjectInfo` (struct)
- `Supabase.Storage.TableResult` (struct)

## Operations

### `SupabaseStorageContracts.API.Buckets`

- `empty(bucketId:)`: `POST /storage/v1/bucket/{bucketId}/empty`
- `list(_:)`: `GET /storage/v1/bucket`
- `create(_:)`: `POST /storage/v1/bucket`
- `get(bucketId:)`: `GET /storage/v1/bucket/{bucketId}`
- `update(bucketId:_:)`: `PUT /storage/v1/bucket/{bucketId}`
- `delete(bucketId:)`: `DELETE /storage/v1/bucket/{bucketId}`

### `SupabaseStorageContracts.API.Cdn`

- `delete(bucketName:objectName:)`: `DELETE /storage/v1/cdn/{bucketName}/{objectName}`

### `SupabaseStorageContracts.API.Health`

- `get()`: `GET /storage/v1/health`

### `SupabaseStorageContracts.API.Iceberg.Bucket`

- `list(_:)`: `GET /storage/v1/iceberg/bucket`
- `create(_:)`: `POST /storage/v1/iceberg/bucket`
- `delete(bucketName:)`: `DELETE /storage/v1/iceberg/bucket/{bucketName}`

### `SupabaseStorageContracts.API.Iceberg.V1.Config`

- `get(_:)`: `GET /storage/v1/iceberg/v1/config`

### `SupabaseStorageContracts.API.Iceberg.V1.Namespaces`

- `list(prefix:_:)`: `GET /storage/v1/iceberg/v1/{prefix}/namespaces`
- `create(prefix:_:)`: `POST /storage/v1/iceberg/v1/{prefix}/namespaces`
- `get(prefix:namespace:)`: `GET /storage/v1/iceberg/v1/{prefix}/namespaces/{namespace}`
- `delete(prefix:namespace:)`: `DELETE /storage/v1/iceberg/v1/{prefix}/namespaces/{namespace}`
- `head(prefix:namespace:)`: `HEAD /storage/v1/iceberg/v1/{prefix}/namespaces/{namespace}`

### `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables`

- `list(prefix:namespace:_:)`: `GET /storage/v1/iceberg/v1/{prefix}/namespaces/{namespace}/tables`
- `create(prefix:namespace:_:)`: `POST /storage/v1/iceberg/v1/{prefix}/namespaces/{namespace}/tables`
- `get(prefix:namespace:table:)`: `GET /storage/v1/iceberg/v1/{prefix}/namespaces/{namespace}/tables/{table}`
- `update(prefix:namespace:table:_:)`: `POST /storage/v1/iceberg/v1/{prefix}/namespaces/{namespace}/tables/{table}`
- `delete(prefix:namespace:table:_:)`: `DELETE /storage/v1/iceberg/v1/{prefix}/namespaces/{namespace}/tables/{table}`
- `head(prefix:namespace:table:)`: `HEAD /storage/v1/iceberg/v1/{prefix}/namespaces/{namespace}/tables/{table}`

### `SupabaseStorageContracts.API.Object`

- `delete(bucketName:_:)`: `DELETE /storage/v1/object/{bucketName}`
- `get(bucketName:objectName:_:)`: `GET /storage/v1/object/{bucketName}/{objectName}`
- `create(bucketName:objectName:_:_:)`: `POST /storage/v1/object/{bucketName}/{objectName}`
- `update(bucketName:objectName:_:_:)`: `PUT /storage/v1/object/{bucketName}/{objectName}`
- `delete(bucketName:objectName:_:)`: `DELETE /storage/v1/object/{bucketName}/{objectName}`
- `head(bucketName:objectName:_:)`: `HEAD /storage/v1/object/{bucketName}/{objectName}`

### `SupabaseStorageContracts.API.Object.Authenticated`

- `get(bucketName:objectName:_:)`: `GET /storage/v1/object/authenticated/{bucketName}/{objectName}`
- `head(bucketName:objectName:_:)`: `HEAD /storage/v1/object/authenticated/{bucketName}/{objectName}`

### `SupabaseStorageContracts.API.Object.Copy`

- `create(_:)`: `POST /storage/v1/object/copy`

### `SupabaseStorageContracts.API.Object.Info`

- `get(bucketName:objectName:_:)`: `GET /storage/v1/object/info/{bucketName}/{objectName}`

### `SupabaseStorageContracts.API.Object.Info.Authenticated`

- `get(bucketName:objectName:_:)`: `GET /storage/v1/object/info/authenticated/{bucketName}/{objectName}`

### `SupabaseStorageContracts.API.Object.Info.Public`

- `get(bucketName:objectName:_:)`: `GET /storage/v1/object/info/public/{bucketName}/{objectName}`

### `SupabaseStorageContracts.API.Object.List`

- `list(bucketName:_:)`: `POST /storage/v1/object/list/{bucketName}`

### `SupabaseStorageContracts.API.Object.ListV2`

- `list(bucketName:_:)`: `POST /storage/v1/object/list-v2/{bucketName}`

### `SupabaseStorageContracts.API.Object.Move`

- `create(_:)`: `POST /storage/v1/object/move`

### `SupabaseStorageContracts.API.Object.Public`

- `get(bucketName:objectName:_:)`: `GET /storage/v1/object/public/{bucketName}/{objectName}`
- `head(bucketName:objectName:_:)`: `HEAD /storage/v1/object/public/{bucketName}/{objectName}`

### `SupabaseStorageContracts.API.Object.Sign`

- `create(bucketName:_:)`: `POST /storage/v1/object/sign/{bucketName}`
- `get(bucketName:objectName:_:)`: `GET /storage/v1/object/sign/{bucketName}/{objectName}`
- `create(bucketName:objectName:_:)`: `POST /storage/v1/object/sign/{bucketName}/{objectName}`

### `SupabaseStorageContracts.API.Object.Upload.Sign`

- `create(bucketName:objectName:_:)`: `POST /storage/v1/object/upload/sign/{bucketName}/{objectName}`
- `upload(bucketName:objectName:_:_:_:)`: `PUT /storage/v1/object/upload/sign/{bucketName}/{objectName}`

### `SupabaseStorageContracts.API.Render.Image.Authenticated`

- `get(bucketName:objectName:_:)`: `GET /storage/v1/render/image/authenticated/{bucketName}/{objectName}`

### `SupabaseStorageContracts.API.Render.Image.Public`

- `get(bucketName:objectName:_:)`: `GET /storage/v1/render/image/public/{bucketName}/{objectName}`

### `SupabaseStorageContracts.API.Render.Image.Sign`

- `get(bucketName:objectName:_:)`: `GET /storage/v1/render/image/sign/{bucketName}/{objectName}`

### `SupabaseStorageContracts.API.Upload.Resumable`

- `create(_:)`: `POST /storage/v1/upload/resumable`
- `options()`: `OPTIONS /storage/v1/upload/resumable`
- `create(uploadId:_:)`: `POST /storage/v1/upload/resumable/{uploadId}`
- `replace(uploadId:_:_:)`: `PUT /storage/v1/upload/resumable/{uploadId}`
- `update(uploadId:_:_:)`: `PATCH /storage/v1/upload/resumable/{uploadId}`
- `delete(uploadId:_:)`: `DELETE /storage/v1/upload/resumable/{uploadId}`
- `head(uploadId:_:)`: `HEAD /storage/v1/upload/resumable/{uploadId}`
- `options(uploadId:)`: `OPTIONS /storage/v1/upload/resumable/{uploadId}`

### `SupabaseStorageContracts.API.Upload.Resumable.Sign`

- `create(_:)`: `POST /storage/v1/upload/resumable/sign`
- `options(_:)`: `OPTIONS /storage/v1/upload/resumable/sign`
- `create(uploadId:_:)`: `POST /storage/v1/upload/resumable/sign/{uploadId}`
- `replace(uploadId:_:_:)`: `PUT /storage/v1/upload/resumable/sign/{uploadId}`
- `update(uploadId:_:_:)`: `PATCH /storage/v1/upload/resumable/sign/{uploadId}`
- `delete(uploadId:_:)`: `DELETE /storage/v1/upload/resumable/sign/{uploadId}`
- `head(uploadId:_:)`: `HEAD /storage/v1/upload/resumable/sign/{uploadId}`
- `options(uploadId:_:)`: `OPTIONS /storage/v1/upload/resumable/sign/{uploadId}`

### `SupabaseStorageContracts.API.Vector.CreateIndex`

- `create(_:)`: `POST /storage/v1/vector/CreateIndex`

### `SupabaseStorageContracts.API.Vector.CreateVectorBucket`

- `create(_:)`: `POST /storage/v1/vector/CreateVectorBucket`

### `SupabaseStorageContracts.API.Vector.DeleteIndex`

- `delete(_:)`: `POST /storage/v1/vector/DeleteIndex`

### `SupabaseStorageContracts.API.Vector.DeleteVectorBucket`

- `delete(_:)`: `POST /storage/v1/vector/DeleteVectorBucket`

### `SupabaseStorageContracts.API.Vector.DeleteVectors`

- `delete(_:)`: `POST /storage/v1/vector/DeleteVectors`

### `SupabaseStorageContracts.API.Vector.GetIndex`

- `get(_:)`: `POST /storage/v1/vector/GetIndex`

### `SupabaseStorageContracts.API.Vector.GetVectorBucket`

- `get(_:)`: `POST /storage/v1/vector/GetVectorBucket`

### `SupabaseStorageContracts.API.Vector.GetVectors`

- `get(_:)`: `POST /storage/v1/vector/GetVectors`

### `SupabaseStorageContracts.API.Vector.ListIndexes`

- `list(_:)`: `POST /storage/v1/vector/ListIndexes`

### `SupabaseStorageContracts.API.Vector.ListVectorBuckets`

- `list(_:)`: `POST /storage/v1/vector/ListVectorBuckets`

### `SupabaseStorageContracts.API.Vector.ListVectors`

- `list(_:)`: `POST /storage/v1/vector/ListVectors`

### `SupabaseStorageContracts.API.Vector.PutVectors`

- `update(_:)`: `POST /storage/v1/vector/PutVectors`

### `SupabaseStorageContracts.API.Vector.QueryVectors`

- `query(_:)`: `POST /storage/v1/vector/QueryVectors`

## Laws

- `Supabase.Storage.API.Laws.reads(_:)`

## Left out

- Amazon's S3 protocol at `/s3`, which the description lists with no parameters or bodies. It is signed with S3 keys, not with the project's key.
- The HEAD the server adds to each GET of its own accord. The HEAD calls it declares are there.
- What the server answers and the description does not state, among them the lifecycle of a bucket at `/bucket/{bucketId}/lifecycle`, purging the cache of a whole project or bucket, and the admin API.
- Range and conditional requests on a download.
- Keeping and renewing a session: `Supabase.Storage.client(at:key:token:over:)` sends the token it is given.

## Notice

`Tests/Fixtures/storage_v0_openapi.json` is Supabase's own description, 108 operations, copied unchanged from [supabase/supabase](https://github.com/supabase/supabase/blob/b01941275b88/apps/docs/spec/storage_v0_openapi.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Supabase, which neither makes nor endorses it.

The description states no body for an upload and no reply for a download. The generated code follows Supabase's server there and wherever else they differ, by the corrections in `Tests/Fixtures/profile.json`. `swift run --traits Generator "Supabase Storage Generator" generate --description Tests/Fixtures/storage_v0_openapi.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.
