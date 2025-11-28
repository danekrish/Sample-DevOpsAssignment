const request = require("supertest");
const express = require("express");

const app = express();
app.get("/health", (req, res) => {
  res.json({ status: "ok" });
});

(async () => {
  try {
    const res = await request(app).get("/health");
    if (res.status !== 200 || res.body.status !== "ok") {
      console.error("Health check test failed");
      process.exit(1);
    }
    console.log("Health check test passed");
    process.exit(0);
  } catch (err) {
    console.error("Test error:", err);
    process.exit(1);
  }
})();
