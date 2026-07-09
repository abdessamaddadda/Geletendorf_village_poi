function classify(tags = {}) {

    // ===========================
    // Food & Drink
    // ===========================

    if (tags.amenity === "restaurant")
        return {
            category: "Food & Drink",
            subcategory: "Restaurant"
        };

    if (tags.amenity === "cafe")
        return {
            category: "Food & Drink",
            subcategory: "Cafe"
        };

    if (tags.amenity === "bar")
        return {
            category: "Food & Drink",
            subcategory: "Bar"
        };

    if (tags.amenity === "fast_food")
        return {
            category: "Food & Drink",
            subcategory: "Fast Food"
        };



    // ===========================
    // Retail
    // ===========================

    if (tags.shop === "supermarket")
        return {
            category: "Retail",
            subcategory: "Supermarket"
        };

    if (tags.shop === "clothes")
        return {
            category: "Retail",
            subcategory: "Clothes"
        };

    if (tags.shop === "electronics")
        return {
            category: "Retail",
            subcategory: "Electronics"
        };



    // ===========================
    // Transport
    // ===========================

    if (tags.highway === "bus_stop")
        return {
            category: "Transport",
            subcategory: "Bus Stop"
        };

    if (tags.railway === "station")
        return {
            category: "Transport",
            subcategory: "Railway Station"
        };

    if (
        tags.aeroway === "aerodrome" ||
        tags.aeroway === "terminal"
    )
        return {
            category: "Transport",
            subcategory: "Airport"
        };



    // ===========================
    // Healthcare
    // ===========================

    if (tags.amenity === "hospital")
        return {
            category: "Healthcare",
            subcategory: "Hospital"
        };

    if (tags.amenity === "clinic")
        return {
            category: "Healthcare",
            subcategory: "Clinic"
        };

    if (tags.amenity === "pharmacy")
        return {
            category: "Healthcare",
            subcategory: "Pharmacy"
        };



    // ===========================
    // Tourism
    // ===========================

    if (tags.tourism === "hotel")
        return {
            category: "Tourism",
            subcategory: "Hotel"
        };

    if (tags.tourism === "museum")
        return {
            category: "Tourism",
            subcategory: "Museum"
        };

    if (tags.tourism === "attraction")
        return {
            category: "Tourism",
            subcategory: "Attraction"
        };



    // ===========================
    // Municipality
    // ===========================

    if (tags.office === "government")
        return {
            category: "Municipality",
            subcategory: "Administrative"
        };

    if (tags.amenity === "school")
        return {
            category: "Municipality",
            subcategory: "School"
        };

    if (tags.office === "company")
        return {
            category: "Municipality",
            subcategory: "Enterprise"
        };

    if (tags.boundary === "administrative")
        return {
            category: "Municipality",
            subcategory: "Borders"
        };



    // ===========================
    // Unknown
    // ===========================

    return {
        category: "Other",
        subcategory: "Other"
    };

}

module.exports = classify;