function buildAddress(tags = {}) {

    const parts = [];

    if (tags["addr:housenumber"])
        parts.push(tags["addr:housenumber"]);

    if (tags["addr:street"])
        parts.push(tags["addr:street"]);

    if (tags["addr:postcode"])
        parts.push(tags["addr:postcode"]);

    if (tags["addr:city"])
        parts.push(tags["addr:city"]);

    return parts.join(", ");
}

function getSubCategory(tags = {}) {

    if (tags.amenity) {

        switch (tags.amenity) {

            case "restaurant":
                return "Restaurant";

            case "cafe":
                return "Cafe";

            case "bar":
                return "Bar";

            case "fast_food":
                return "Fast Food";

            case "hospital":
                return "Hospital";

            case "clinic":
                return "Clinic";

            case "pharmacy":
                return "Pharmacy";

            case "school":
                return "School";

            default:
                return tags.amenity;
        }

    }

    if (tags.shop) {

        switch (tags.shop) {

            case "supermarket":
                return "Supermarket";

            case "clothes":
                return "Clothes";

            case "electronics":
                return "Electronics";

            default:
                return tags.shop;
        }

    }

    if (tags.tourism) {

        switch (tags.tourism) {

            case "hotel":
                return "Hotel";

            case "museum":
                return "Museum";

            case "attraction":
                return "Attraction";

            default:
                return tags.tourism;
        }

    }

    if (tags.highway === "bus_stop")
        return "Bus Stop";

    if (tags.railway === "station")
        return "Railway Station";

    if (
        tags.aeroway === "aerodrome" ||
        tags.aeroway === "terminal"
    )
        return "Airport";

    if (tags.boundary === "administrative")
        return "Borders";

    if (tags.office)
        return tags.office;

    return "Unknown";
}

function normalize(item) {

    const tags = item.tags || {};

    return {

        id: `${item.type}_${item.id}`,

        name: tags.name || "",

        category: item.category,

        subcategory: getSubCategory(tags),

        address: buildAddress(tags),

        phone: tags.phone || "",

        website: tags.website || "",

        opening_hours: tags.opening_hours || "",

        coordinates: {

            latitude: item.lat || item.center?.lat || null,

            longitude: item.lon || item.center?.lon || null

        }

    };

}

module.exports = normalize;