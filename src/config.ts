import dotenv from 'dotenv';

// Load .env file in local development
if (process.env.NODE_ENV === 'development') {
  dotenv.config();
}

export const config = {
  database: {
    url: process.env.DATABASE_URL,
  },
  server: {
    port: process.env.PORT || 4000,
  },
  node_env: process.env.NODE_ENV || 'development',
};
