# supabase-storage

A Swift interface to the Supabase Storage API.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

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

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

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

## Operations

### `SupabaseStorageContracts.API.Buckets`

- `empty(bucketId:)`: `POST /`
- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(bucketId:)`: `GET /`
- `update(bucketId:_:)`: `PUT /`
- `delete(bucketId:)`: `DELETE /`

### `SupabaseStorageContracts.API.Cdn`

- `delete(bucketName:objectName:)`: `DELETE /`

### `SupabaseStorageContracts.API.Health`

- `get()`: `GET /`

### `SupabaseStorageContracts.API.Iceberg.Bucket`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `delete(bucketName:)`: `DELETE /`

### `SupabaseStorageContracts.API.Iceberg.V1.Config`

- `get(_:)`: `GET /`

### `SupabaseStorageContracts.API.Iceberg.V1.Namespaces`

- `list(prefix:_:)`: `GET /`
- `create(prefix:_:)`: `POST /`
- `get(prefix:namespace:)`: `GET /`
- `delete(prefix:namespace:)`: `DELETE /`
- `head(prefix:namespace:)`: `HEAD /`

### `SupabaseStorageContracts.API.Iceberg.V1.Namespaces.Tables`

- `list(prefix:namespace:_:)`: `GET /`
- `create(prefix:namespace:_:)`: `POST /`
- `get(prefix:namespace:table:)`: `GET /`
- `update(prefix:namespace:table:_:)`: `POST /`
- `delete(prefix:namespace:table:_:)`: `DELETE /`
- `head(prefix:namespace:table:)`: `HEAD /`

### `SupabaseStorageContracts.API.Object`

- `delete(bucketName:_:)`
- `get(bucketName:objectName:_:)`: `GET /`
- `create(bucketName:objectName:_:_:)`: `POST /`
- `update(bucketName:objectName:_:_:)`: `PUT /`
- `delete(bucketName:objectName:_:)`
- `head(bucketName:objectName:_:)`: `HEAD /`

### `SupabaseStorageContracts.API.Object.Authenticated`

- `get(bucketName:objectName:_:)`: `GET /`
- `head(bucketName:objectName:_:)`: `HEAD /`

### `SupabaseStorageContracts.API.Object.Copy`

- `create(_:)`: `POST /`

### `SupabaseStorageContracts.API.Object.Info`

- `get(bucketName:objectName:_:)`: `GET /`

### `SupabaseStorageContracts.API.Object.Info.Authenticated`

- `get(bucketName:objectName:_:)`: `GET /`

### `SupabaseStorageContracts.API.Object.Info.Public`

- `get(bucketName:objectName:_:)`: `GET /`

### `SupabaseStorageContracts.API.Object.List`

- `list(bucketName:_:)`: `POST /`

### `SupabaseStorageContracts.API.Object.ListV2`

- `list(bucketName:_:)`: `POST /`

### `SupabaseStorageContracts.API.Object.Move`

- `create(_:)`: `POST /`

### `SupabaseStorageContracts.API.Object.Public`

- `get(bucketName:objectName:_:)`: `GET /`
- `head(bucketName:objectName:_:)`: `HEAD /`

### `SupabaseStorageContracts.API.Object.Sign`

- `create(bucketName:_:)`
- `get(bucketName:objectName:_:)`: `GET /`
- `create(bucketName:objectName:_:)`

### `SupabaseStorageContracts.API.Object.Upload.Sign`

- `create(bucketName:objectName:_:)`: `POST /`
- `upload(bucketName:objectName:_:_:_:)`: `PUT /`

### `SupabaseStorageContracts.API.Render.Image.Authenticated`

- `get(bucketName:objectName:_:)`: `GET /`

### `SupabaseStorageContracts.API.Render.Image.Public`

- `get(bucketName:objectName:_:)`: `GET /`

### `SupabaseStorageContracts.API.Render.Image.Sign`

- `get(bucketName:objectName:_:)`: `GET /`

### `SupabaseStorageContracts.API.Upload.Resumable`

- `create(_:)`
- `options()`: `OPTIONS /`
- `create(uploadId:_:)`
- `replace(uploadId:_:_:)`: `PUT /`
- `update(uploadId:_:_:)`: `PATCH /`
- `delete(uploadId:_:)`: `DELETE /`
- `head(uploadId:_:)`: `HEAD /`
- `options(uploadId:)`: `OPTIONS /`

### `SupabaseStorageContracts.API.Upload.Resumable.Sign`

- `create(_:)`
- `options(_:)`
- `create(uploadId:_:)`
- `replace(uploadId:_:_:)`: `PUT /`
- `update(uploadId:_:_:)`: `PATCH /`
- `delete(uploadId:_:)`: `DELETE /`
- `head(uploadId:_:)`: `HEAD /`
- `options(uploadId:_:)`

### `SupabaseStorageContracts.API.Vector.CreateIndex`

- `create(_:)`: `POST /`

### `SupabaseStorageContracts.API.Vector.CreateVectorBucket`

- `create(_:)`: `POST /`

### `SupabaseStorageContracts.API.Vector.DeleteIndex`

- `delete(_:)`: `POST /`

### `SupabaseStorageContracts.API.Vector.DeleteVectorBucket`

- `delete(_:)`: `POST /`

### `SupabaseStorageContracts.API.Vector.DeleteVectors`

- `delete(_:)`: `POST /`

### `SupabaseStorageContracts.API.Vector.GetIndex`

- `get(_:)`: `POST /`

### `SupabaseStorageContracts.API.Vector.GetVectorBucket`

- `get(_:)`: `POST /`

### `SupabaseStorageContracts.API.Vector.GetVectors`

- `get(_:)`: `POST /`

### `SupabaseStorageContracts.API.Vector.ListIndexes`

- `list(_:)`: `POST /`

### `SupabaseStorageContracts.API.Vector.ListVectorBuckets`

- `list(_:)`: `POST /`

### `SupabaseStorageContracts.API.Vector.ListVectors`

- `list(_:)`: `POST /`

### `SupabaseStorageContracts.API.Vector.PutVectors`

- `update(_:)`: `POST /`

### `SupabaseStorageContracts.API.Vector.QueryVectors`

- `query(_:)`: `POST /`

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
