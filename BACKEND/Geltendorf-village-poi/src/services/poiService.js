const fs = require("fs");
const path = require("path");

const dataPath = path.join(__dirname, "../../data/pois.json");

// Lire le fichier JSON
function loadData() {

    if (!fs.existsSync(dataPath)) {
        throw new Error("Le fichier pois.json est introuvable.");
    }

    const file = fs.readFileSync(dataPath, "utf8");

    return JSON.parse(file);

}

// Tous les POIs
function getAllPOIs(page = 1, limit = 20) {

    page = Number(page);
    limit = Number(limit);

    if (page < 1) page = 1;

    if (limit < 1) limit = 20;

    if (limit > 100) limit = 100;

    const data = loadData();

    const pois = data.pois || [];

    const start = (page - 1) * limit;

    const end = start + limit;

    return {

        total: pois.length,

        page,

        limit,

        totalPages: Math.ceil(pois.length / limit),

        data: pois.slice(start, end)

    };

}

// POI par ID
function getPOIById(id) {

    const data = loadData();

    return data.pois.find(

        poi => String(poi.id) === String(id)

    );

}

// Filtrer par catégorie
function getByCategory(category) {

    const data = loadData();

    return data.pois.filter(

        poi => poi.category.toLowerCase() === category.toLowerCase()

    );

}

// Recherche par nom
function searchPOIs(keyword) {

    const data = loadData();

    keyword = keyword.toLowerCase();

    return data.pois.filter(poi => {

        return (

            (poi.name || "").toLowerCase().includes(keyword) ||

            (poi.category || "").toLowerCase().includes(keyword) ||

            (poi.subcategory || "").toLowerCase().includes(keyword) ||

            (poi.address || "").toLowerCase().includes(keyword)

        );

    });

}

// Liste des catégories
function getCategories() {

    const data = loadData();

    const categories = {};

    data.pois.forEach(poi => {

        categories[poi.category] =

            (categories[poi.category] || 0) + 1;

    });

    return Object.keys(categories).map(category => ({

        category,

        count: categories[category]

    }));

}

// Statistiques
function getStatistics() {

    const data = loadData();

    const stats = {

        total: data.pois.length,

        categories: {}

    };

    data.pois.forEach(poi => {

        stats.categories[poi.category] =

            (stats.categories[poi.category] || 0) + 1;

    });

    return stats;

}

module.exports = {

    getAllPOIs,

    getPOIById,

    getByCategory,

    searchPOIs,

    getCategories,

    getStatistics

};