const axios = require("axios");
const https = require("https");

const config = require("../config/overpass");
const categories = require("../config/categories.json");
const buildQuery = require("./buildQuery");

const sleep = (ms) => new Promise(resolve => setTimeout(resolve, ms));

async function executeQuery(query) {

    for (const endpoint of config.endpoints) {

        try {

            console.log(`Trying ${endpoint}`);

            const response = await axios({

                method: "post",

                url: endpoint,

                data: query,

                timeout: 120000,

                headers: {

                    "Content-Type": "text/plain",

                    "User-Agent": "SmartVillagePOI/2.0",

                    "Accept": "application/json"

                },

                httpsAgent: new https.Agent({
                    keepAlive: true
                })

            });

            console.log(`Success : ${endpoint}`);

            return response.data.elements || [];

        }

        catch (err) {

            console.log(`${endpoint} failed`);

        }

    }

    return [];

}

async function fetchPOIs() {

    const allPOIs = [];

    for (const category of Object.keys(categories)) {

        console.log(`\n========== ${category} ==========`);

        const query = buildQuery(categories[category]);

        const elements = await executeQuery(query);

        console.log(`${elements.length} POIs found`);

        elements.forEach(element => {

            element.category = category;

            allPOIs.push(element);

        });

        // Delay باش منضغطوش على السيرفر
        await sleep(1000);

    }

    return allPOIs;

}

module.exports = fetchPOIs;