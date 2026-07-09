const mongoose = require("mongoose");

const poiSchema = new mongoose.Schema({
  osm_id: Number,
  osm_type: String,

  name: String,

  category: String,
  subcategory: String,

  latitude: Number,
  longitude: Number,

  address: String,
  postcode: String,

  phone: String,
  website: String,

  opening_hours: String,

  source: String,

  tags: Object,

  updated_at: Date
});

module.exports =
mongoose.model("POI", poiSchema);