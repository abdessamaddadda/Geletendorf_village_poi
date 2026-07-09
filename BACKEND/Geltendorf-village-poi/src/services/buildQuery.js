const config = require("../config/overpass");

function buildQuery(categoryConfig) {

    const query = [];

    query.push(`[out:${config.outputFormat}][timeout:${config.timeout}];`);

    query.push(
        `area["boundary"="administrative"]["admin_level"="8"]["name"="${config.city}"]->.searchArea;`
    );

    query.push("(");

    for (const key of Object.keys(categoryConfig)) {

        const values = categoryConfig[key];

        values.forEach(value => {

            query.push(
                `nwr["${key}"="${value}"](area.searchArea);`
            );

        });

    }

    query.push(");");

    query.push("out center tags;");

    return query.join("\n");

}

module.exports = buildQuery;