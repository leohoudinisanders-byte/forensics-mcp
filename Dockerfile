# Glama builds this to check the server starts and its tools respond.
# The server has no runtime dependencies, so there is nothing to install.
FROM node:20-alpine
WORKDIR /app
COPY package.json server.json server.js ./
ENV NODE_ENV=production
# stdio MCP server: it speaks JSON-RPC on stdin/stdout, no port to expose.
CMD ["node", "server.js"]
