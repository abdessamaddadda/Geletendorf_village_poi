function errorHandler(err, req, res, next) {

    console.error("========================================");
    console.error("ERROR:");
    console.error(err);
    console.error("========================================");

    const statusCode = err.status || 500;

    res.status(statusCode).json({

        success: false,

        error: {

            status: statusCode,

            message: err.message || "Internal Server Error"

        }

    });

}

module.exports = errorHandler;