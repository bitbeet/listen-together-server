FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY index.js admin.js sync-store.js ./
COPY web/ ./web/
ENV NODE_ENV=production PORT=23333 HOST=0.0.0.0
EXPOSE 23333
# 以 root 运行：挂载进来的 ./data 是宿主机目录，换非 root 用户会写不进同步数据
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget -qO- http://127.0.0.1:23333/health || exit 1
CMD ["node", "index.js"]
