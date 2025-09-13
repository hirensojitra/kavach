import express from 'express';
import { ApolloServer } from '@apollo/server';
import { expressMiddleware } from '@apollo/server/express4';
import http from 'http';
import cors from 'cors';
import bodyParser from 'body-parser';
import { readFileSync } from 'fs';
import { resolvers } from './resolvers';
import { config } from '../config';

const typeDefs = readFileSync('./src/server/schema.graphql', 'utf-8');

async function startServer() {
  const app = express();
  const httpServer = http.createServer(app);

  const server = new ApolloServer({
    typeDefs,
    resolvers,
  });

  await server.start();

  app.use('/graphql', cors(), bodyParser.json(), expressMiddleware(server));

  // Health check endpoints
  app.get('/health', (req, res) => {
    res.status(200).send('OK');
  });

  app.get('/health/live', (req, res) => {
    res.status(200).send('OK');
  });

  const PORT = config.server.port;

  await new Promise<void>((resolve) => httpServer.listen({ port: PORT }, resolve));
  console.log(`🚀 Server ready at http://localhost:${PORT}/graphql`);
}

startServer();