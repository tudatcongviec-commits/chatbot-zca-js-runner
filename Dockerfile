FROM n8nio/runners:2.49.9
USER root
RUN cd /opt/runners/task-runner-javascript && pnpm add zca-js
COPY n8n-task-runners.json /etc/n8n-task-runners.json
RUN chown runner:runner /etc/n8n-task-runners.json && chmod 644 /etc/n8n-task-runners.json
USER runner
