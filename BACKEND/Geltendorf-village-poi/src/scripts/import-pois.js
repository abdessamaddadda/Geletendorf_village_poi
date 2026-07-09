const mongoose = require("mongoose");
const fs = require("fs");

const POI = require("../models/poi.model");

async function importData() {

  await mongoose.connect(
    "mongodb://127.0.0.1:27017/smart_village"
  );

  const pois = JSON.parse(
    fs.readFileSync("./data/pois.json")
  );

  await POI.deleteMany({});

  await POI.insertMany(pois);

  console.log(
    `${pois.length} POIs imported`
  );

  process.exit();
}

importData();