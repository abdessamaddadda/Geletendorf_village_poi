const poiService = require("../services/poiService");

// ==============================
// GET /api/pois
// ==============================
function getAllPOIs(req, res) {

    try {

        const page = parseInt(req.query.page) || 1;
        const limit = parseInt(req.query.limit) || 20;

        const result = poiService.getAllPOIs(page, limit);

        res.status(200).json({
            success: true,
            ...result
        });

    } catch (error) {

        res.status(500).json({
            success: false,
            message: error.message
        });

    }

}

// ==============================
// GET /api/pois/:id
// ==============================
function getPOIById(req, res) {

    try {

        const poi = poiService.getPOIById(req.params.id);

        if (!poi) {

            return res.status(404).json({
                success: false,
                message: "POI not found"
            });

        }

        res.status(200).json({
            success: true,
            data: poi
        });

    } catch (error) {

        res.status(500).json({
            success: false,
            message: error.message
        });

    }

}

// ==============================
// GET /api/pois/category/:category
// ==============================
function getByCategory(req, res) {

    try {

        const category = req.params.category;

        const pois = poiService.getByCategory(category);

        res.status(200).json({
            success: true,
            total: pois.length,
            data: pois
        });

    } catch (error) {

        res.status(500).json({
            success: false,
            message: error.message
        });

    }

}

// ==============================
// GET /api/pois/search?name=...
// ==============================
function searchPOIs(req, res) {

    try {

        const keyword = req.query.name;

        if (!keyword) {

            return res.status(400).json({
                success: false,
                message: "Search parameter 'name' is required"
            });

        }

        const result = poiService.searchPOIs(keyword);

        res.status(200).json({
            success: true,
            total: result.length,
            data: result
        });

    } catch (error) {

        res.status(500).json({
            success: false,
            message: error.message
        });

    }

}

// ==============================
// GET /api/categories
// ==============================
function getCategories(req, res) {

    try {

        const categories = poiService.getCategories();

        res.status(200).json({
            success: true,
            total: categories.length,
            data: categories
        });

    } catch (error) {

        res.status(500).json({
            success: false,
            message: error.message
        });

    }

}

// ==============================
// GET /api/statistics
// ==============================
function getStatistics(req, res) {

    try {

        const stats = poiService.getStatistics();

        res.status(200).json({
            success: true,
            data: stats
        });

    } catch (error) {

        res.status(500).json({
            success: false,
            message: error.message
        });

    }

}

module.exports = {

    getAllPOIs,
    getPOIById,
    getByCategory,
    searchPOIs,
    getCategories,
    getStatistics

};