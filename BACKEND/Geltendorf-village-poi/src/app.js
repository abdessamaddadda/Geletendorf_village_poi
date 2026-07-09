const express = require("express");
const cors = require("cors");
const morgan = require("morgan");

const poiRoutes = require("./routes/poiRoutes");

const app = express();
const errorHandler = require("./middleware/errorHandler");
// Middlewares
app.use(cors());
app.use(express.json());
app.use(morgan("dev"));

// Route d'accueil
app.get("/", (req, res) => {
    res.status(200).json({
        success: true,
        application: "Smart Village POI API",
        version: "1.0.0",
        status: "Running"
    });
});

// Routes API
app.use("/api", poiRoutes);

// Route 404
app.use((req, res) => {
    res.status(404).json({
        success: false,
        message: "Route not found"
    });
});

module.exports = app;