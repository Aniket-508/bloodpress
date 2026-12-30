# Bloodpress

A documentation framework written in [Blood](https://github.com/anomalyco/blood), on [blood-web](https://github.com/anomalyco/blood-web). A folder of MDX in, a static docs site out.

> Early. Blood and blood-web are experimental; Bloodpress pins Blood 0.0.26 and one commit of blood-web.

```sh
./scripts/build.sh                  # needs Blood 0.0.26 and Clang 16 or later
./build/bin/bloodpress dev docs     # http://localhost:3000/docs
```

The docs are in [`docs/content`](docs/content), and are a Bloodpress site themselves.

## Packages

| Folder | What it does |
|---|---|
| `packages/core` | Reads MDX, orders pages, draws Markdown, highlights code, searches. Knows nothing of blood-web |
| `packages/ui` | The built-in components and the page layout |
| `packages/finder` | The search box, a blood-web island compiled to WebAssembly |
| `packages/cli` | `new`, `dev`, `build` and `check` |

## Adding another renderer

Components are drawn by the service `bloodpress.Components`. It gets the name, plain-data props and the drawn children, and returns HTML. `bloodpress.ui.BuiltIn` is the layer that draws them in Blood. A layer for React would answer for its own names and pass the others on to `draw_built_in`. Pages do not change.

`import`, `export` and expressions are refused until then.

## Working on it

```sh
blood check --all-errors && blood lint && blood test
```

The scripts in `vendor/blood-web` come from the commit that the `package.blood` files pin. Update both together.
