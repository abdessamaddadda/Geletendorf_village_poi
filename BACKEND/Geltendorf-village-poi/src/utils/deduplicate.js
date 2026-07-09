function createKey(poi) {

    // Priority 1 : OSM Unique ID
    if (poi.id && poi.id.trim() !== "") {
        return poi.id;
    }

    // Priority 2 : Name + Coordinates
    if (
        poi.name &&
        poi.coordinates?.latitude !== null &&
        poi.coordinates?.longitude !== null
    ) {
        return `${poi.name.toLowerCase()}_${poi.coordinates.latitude}_${poi.coordinates.longitude}`;
    }

    // Priority 3 : Category + Coordinates
    return `${poi.category}_${poi.coordinates?.latitude}_${poi.coordinates?.longitude}`;
}

function deduplicate(pois) {

    const unique = [];
    const keys = new Set();

    for (const poi of pois) {

        const key = createKey(poi);

        if (!keys.has(key)) {

            keys.add(key);

            unique.push(poi);

        }

    }

    return unique;
}

module.exports = deduplicate;