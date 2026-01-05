#!/bin/bash
yum update -y

yum install -y python3
pip3 install flask

curl -fsSL https://rpm.nodesource.com/setup_18.x | bash -
yum install -y nodejs

mkdir /flask
cat <<EOF > /flask/app.py
from flask import Flask
app = Flask(__name__)

@app.route("/")
def home():
    return "Flask Backend Running!"
app.run(host="0.0.0.0", port=5000)
EOF

mkdir /express
cat <<EOF > /express/index.js
const express = require("express");
const app = express();

app.get("/", (req, res) => {
  res.send("Express Frontend Running!");
});

app.listen(3000);
EOF

nohup python3 /flask/app.py &
nohup node /express/index.js &
