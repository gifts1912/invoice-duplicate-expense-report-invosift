FROM node:24-alpine

WORKDIR /app

RUN npm install -g invoice-duplicate-expense-report-invosift-mcp@latest

ENTRYPOINT ["invosift", "mcp"]
