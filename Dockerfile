# OutfitMaker MCP is a hosted Streamable HTTP server (https://outfitmaker.ai/mcp).
# This image wraps it in a stdio transport via mcp-remote so directory
# introspection checks (initialize + tools/list) can run against the live endpoint.
FROM node:22-slim
RUN npm install -g mcp-remote
ENTRYPOINT ["mcp-remote", "https://outfitmaker.ai/mcp"]
