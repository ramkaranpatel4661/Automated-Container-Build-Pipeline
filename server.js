'use strict';

const express = require('express');

const app = express();

// When running inside a container, the app should always bind to 0.0.0.0
// (not 127.0.0.1) so traffic from outside the container can actually reach it.
// The PORT env var lets us override the default without touching this file.
const PORT = process.env.PORT || 3000;
const HOST = '0.0.0.0';

app.use(express.json());

// --- Routes ---

// Main endpoint – just enough to confirm the service is alive and responding.
// In a real project this would eventually return something more useful,
// but for now it proves the pipeline works end-to-end.
app.get('/', (req, res) => {
  res.status(200).json({
    status: 'success',
    message: 'API is running optimally',
    timestamp: new Date().toISOString(),
  });
});

// Lightweight health check used by Docker / load balancers.
// Keeps it dead simple – if this route responds, the process is healthy.
app.get('/ping', (req, res) => {
  res.status(200).json({ pong: true });
});

// --- Start ---

app.listen(PORT, HOST, () => {
  console.log(`[server] Listening on http://${HOST}:${PORT}`);
});
