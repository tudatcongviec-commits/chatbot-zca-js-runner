# Custom external task-runner image for n8n 2.49.9 with `zca-js` installed and allowlisted for the JavaScript Code node.

> `zca-js` is an unofficial Zalo personal-account API. It simulates Zalo Web and may result in account suspension or a ban. Use at your own risk and respect applicable terms and privacy.

The n8n application and task-runner images must always use matching versions. The runner config is based on the official n8n 2.49.9 upstream launcher config, modified only to allow `zca-js` in the JavaScript runner.

GitHub Actions publishes the image to `ghcr.io/tudatcongviec-commits/chatbot-zca-js-runner:2.49.9` on pushes to `main`.
