# Notice

`storage_v0_openapi.json` in this folder is Supabase's description of the API of Supabase Storage, copied unchanged
from https://github.com/supabase/supabase, where it stands on `master` at `apps/docs/spec/storage_v0_openapi.json`.
The weekly update (`.github/workflows/update.yml`) copies
it again, from the address in `source.json`, so the history of the file says when its copy was made. It is licensed under the Apache License 2.0,
the text of which is in `LICENSE`, unchanged from that repository; the update stops when that text changes.

## Corrections

The generator reads the description with the corrections of `profile.json`. Each follows the server's own code at
https://github.com/supabase/storage, commit `4ee0dc60f434`, in `src` unless a folder is named.

| Correction | Source |
|---|---|
| the server is `https://{project}.supabase.co/storage/v1` | Supabase's address of a project |
| a `{*}` of a path is `{objectName}`, which keeps its slashes, or `{uploadId}` | `http/routes` |
| `/s3` and the HEAD the server adds to a GET are left out | `http/routes` |
| an upload is `multipart/form-data` with the fields before the file | `storage/uploader.ts` |
| a download answers with the bytes of the file | `storage/renderer/asset.ts` |
| object information, and the headers of a HEAD | `storage/renderer/info.ts`, `head.ts` |
| the headers `x-upsert`, `x-metadata`, `x-robots-tag` and the query `versionId` | `http/routes/object` |
| the replies of uploads and of signed upload addresses | `http/routes/object` |
| the reply of `list-v2`, and `versioning_status` of a bucket | `storage/object.ts`, `http/routes/bucket` |
| the reply of `/health` | `http/routes/health/healthcheck.ts` |
| the replies of the analytics buckets and the Iceberg catalog | `http/routes/iceberg`, `storage/protocols/iceberg/catalog` |
| the replies of the vector calls | `http/routes/vector`, `storage/protocols/vector` |
| the headers, bodies and replies of resumable uploads (TUS 1.0.0) | `http/routes/tus` |
