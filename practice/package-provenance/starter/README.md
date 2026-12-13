# Collaboration app package fixture

Local training package, version 1.4.0; no server and no registry publication.
Node.js 22+ and npm 10+; no external dependencies. From this root:

```bash
npm ci --offline --ignore-scripts --no-audit --no-fund
npm test
npm run build
mkdir artifacts
npm pack --offline --ignore-scripts --pack-destination artifacts
```

Inspect `artifacts/collaboration-app-1.4.0.tgz`. It should contain only
`package/package.json`, `package/README.md`, and `package/dist/index.js`.
Build and package output are ignored, not inputs to the source commit.
This repository has no credentials, deployment, package publishing or server.
