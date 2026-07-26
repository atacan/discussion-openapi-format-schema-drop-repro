# `openapi-format` schema-drop reproduction

This reproduction demonstrates that `openapi-format` 1.27.1 can silently drop
the schema following a quoted YAML example containing a high-precision number.

## Requirements

- Node.js
- `npx`

## Reproduce

From this directory, run:

```sh
sh reproduce.sh
```

The script executes the equivalent command:

```sh
npx --yes openapi-format@1.27.1 \
  --no-sort \
  input.yaml \
  -o output.yaml
```

The CLI reports success, but `output.yaml` does not contain
`components.schemas.CreateResponse`. The script prints:

```text
Issue reproduced: openapi-format exited successfully, but CreateResponse was dropped.
```

## Expected behavior

Both `Before` and `CreateResponse` should remain under `components.schemas`.

## Actual behavior

Only `Before` remains. The `CreateResponse` mapping is silently dropped.

The issue is also reproducible with bundling disabled:

```sh
npx --yes openapi-format@1.27.1 \
  --no-sort \
  --no-bundle \
  input.yaml \
  -o output.yaml
```

## Cleanup

The generated `output.yaml` can be removed after reproducing the issue.
