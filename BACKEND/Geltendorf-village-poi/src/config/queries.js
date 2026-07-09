const area = `
area["name"="Geltendorf"]->.searchArea;
`;

module.exports = {

    "Food & Drink": `
[out:json][timeout:120];
${area}
(
    node["amenity"="restaurant"](area.searchArea);
    way["amenity"="restaurant"](area.searchArea);

    node["amenity"="cafe"](area.searchArea);
    way["amenity"="cafe"](area.searchArea);

    node["amenity"="bar"](area.searchArea);
    way["amenity"="bar"](area.searchArea);

    node["amenity"="fast_food"](area.searchArea);
    way["amenity"="fast_food"](area.searchArea);
);
out center tags;
`,



    "Retail": `
[out:json][timeout:120];
${area}
(
    node["shop"="supermarket"](area.searchArea);
    way["shop"="supermarket"](area.searchArea);

    node["shop"="clothes"](area.searchArea);
    way["shop"="clothes"](area.searchArea);

    node["shop"="electronics"](area.searchArea);
    way["shop"="electronics"](area.searchArea);
);
out center tags;
`,



    "Transport": `
[out:json][timeout:120];
${area}
(
    node["highway"="bus_stop"](area.searchArea);

    node["railway"="station"](area.searchArea);
    way["railway"="station"](area.searchArea);

    node["aeroway"="aerodrome"](area.searchArea);
    way["aeroway"="aerodrome"](area.searchArea);

    node["aeroway"="terminal"](area.searchArea);
    way["aeroway"="terminal"](area.searchArea);
);
out center tags;
`,



    "Healthcare": `
[out:json][timeout:120];
${area}
(
    node["amenity"="hospital"](area.searchArea);
    way["amenity"="hospital"](area.searchArea);

    node["amenity"="clinic"](area.searchArea);
    way["amenity"="clinic"](area.searchArea);

    node["amenity"="pharmacy"](area.searchArea);
    way["amenity"="pharmacy"](area.searchArea);
);
out center tags;
`,



    "Tourism": `
[out:json][timeout:120];
${area}
(
    node["tourism"="hotel"](area.searchArea);
    way["tourism"="hotel"](area.searchArea);

    node["tourism"="museum"](area.searchArea);
    way["tourism"="museum"](area.searchArea);

    node["tourism"="attraction"](area.searchArea);
    way["tourism"="attraction"](area.searchArea);
);
out center tags;
`,



    "Municipality": `
[out:json][timeout:120];
${area}
(
    relation["boundary"="administrative"]["admin_level"](area.searchArea);

    node["office"="government"](area.searchArea);
    way["office"="government"](area.searchArea);

    node["amenity"="school"](area.searchArea);
    way["amenity"="school"](area.searchArea);

    node["office"](area.searchArea);
    way["office"](area.searchArea);
);
out center tags;
`

};