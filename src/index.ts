import express from "express";

const app = express();


app.get("/", (req, res) => {
  res.json({message: "Its working file", version: process.env.APP_VERSION});
});

app.get("/health", (req, res) => {
  res.json({ status: "ok" });
});

const PORT = process.env.PORT || 4000;

app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});