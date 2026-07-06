import express from "express";

const app = express();


app.get("/", (req, res) => {
  res.json({message: "Hello, World!"});
});

app.get("/health", (req, res) => {
  res.json({ status: "ok" });
});

const PORT = process.env.PORT || 3100;

app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});