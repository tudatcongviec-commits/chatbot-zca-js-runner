# Custom n8n task runner image with zca-js installed for the JavaScript Code node.
# This image must match the n8n version exactly (currently 2.47.7).
# zca-js is an unofficial Zalo personal-account API; use at your own risk.

FROM n8nio/runners:2.47.7
USER root
RUN cd /opt/runners/task-runner-javascript && pnpm add zca-js
COPY n8n-task-runners.json /etc/n8n-task-runners.json
RUN chown runner:runner /etc/n8n-task-runners.json && chmod 644 /etc/n8n-task-runners.json
USER runner
