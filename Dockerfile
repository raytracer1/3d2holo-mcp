FROM node:22-alpine

RUN npm install -g mcp-remote --no-audit --no-fund

ENTRYPOINT ["mcp-remote", "https://backend.3d2holo.com/mcp"]
