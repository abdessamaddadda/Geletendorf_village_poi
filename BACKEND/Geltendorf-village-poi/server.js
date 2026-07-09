const app = require("./src/app");

const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {

    console.log("");
    console.log("======================================");
    console.log(" Smart Village Backend");
    console.log("======================================");
    console.log(` Server running : http://localhost:${PORT}`);
    console.log(` API Base URL   : http://localhost:${PORT}/api`);
    console.log("======================================");
    console.log("");

});