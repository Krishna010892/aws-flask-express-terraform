const express = require("express");
const app = express();

app.get("/", (req, res) => {
  res.send("Express frontend running on ECS!");
});

app.listen(3000, "0.0.0.0", () => {
  console.log("Express running on port 3000");
});
