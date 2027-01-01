FROM node:lts

RUN apt-get update && apt-get install -y tcpdump && rm -rf /var/lib/apt/lists/*
RUN npm install -g @anthropic-ai/claude-code

RUN git config --system --add safe.directory /workspace

ENV HOME=/home/node CLAUDE_CONFIG_DIR=/home/node/.claude
RUN mkdir -p /home/node/.claude /workspace /var/log/netlog \
 && chown node:node /home/node/.claude /workspace \
 && chmod 700 /var/log/netlog

WORKDIR /workspace

ENTRYPOINT ["/bin/sh", "-c", "tcpdump -i eth0 -p -n -U -s 256 -Z root -C 10 -W 3 -w /var/log/netlog/net.pcap 2>/dev/null & exec setpriv --reuid=node --regid=node --init-groups claude \"$@\"", "claudebox"]