# Custom external task-runner image for n8n 2.47.7 with `zca-js` installed and allowlisted for the JavaScript Code node.

> `zca-js` is an unofficial Zalo personal-account API. It simulates Zalo Web and may result in account suspension or a ban. Use at your own risk and respect applicable terms and privacy.

## Build

Build this repo in Coolify as a Dockerfile resource. The resulting image must be used as the `task-runners` service image alongside the matching `n8nio/n8n:2.47.7` image. Do not replace the n8n application image with this runner image. Keep the full upstream launcher configuration in `n8n-task-runners.json`; it is based on the n8n v2.47.7 upstream config with only the JavaScript module allowlist changed to `zca-js`.

```sh
docker build -t n8n-runners-zca-js:2.47.7 .
```

The task-runners image must match the n8n version. Deploy both services together and verify runner health before using Code nodes.
