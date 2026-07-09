const express = require("express");

const router = express.Router();

const poiController = require("../controllers/poiController");

// Health
router.get("/health", poiController.health || ((req, res) => {
    res.json({
        success: true,
        message: "Backend is running"
    });
}));

// Statistics
router.get("/statistics", poiController.getStatistics);

// Categories
router.get("/categories", poiController.getCategories);

// Search
router.get("/pois/search", poiController.searchPOIs);

// Category
router.get("/pois/category/:category", poiController.getByCategory);

// All POIs
router.get("/pois", poiController.getAllPOIs);

// POI by ID (⚠️ TOUJOURS EN DERNIER)
router.get("/pois/:id", poiController.getPOIById);

module.exports = router;