const db = require("../config/db");

/**
 * Log aktivitas ke database
 */
async function logActivity({
    userId,
    username,
    role,
    action,
    module,
    description = null,
    oldValues = null,
    newValues = null,
    ipAddress = null,
    userAgent = null,
    status = "success",
    errorMessage = null,
}) {
    try {
        const query = `
            INSERT INTO activity_logs (
                user_id, 
                username, 
                role, 
                action, 
                module, 
                description, 
                old_values, 
                new_values, 
                ip_address, 
                user_agent, 
                status, 
                error_message
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        `;

        const values = [
            userId,
            username,
            role,
            action,
            module,
            description,
            oldValues ? JSON.stringify(oldValues) : null,
            newValues ? JSON.stringify(newValues) : null,
            ipAddress,
            userAgent,
            status,
            errorMessage,
        ];

        await db.promise().query(query, values);
        console.log(`[LOG] ${action} by ${username} on ${module}`);
    } catch (error) {
        console.error("[ERROR] Failed to log activity:", error);
    }
}

function getIpAddress(req) {
    return (
        req.headers["x-forwarded-for"]?.split(",")[0] ||
        req.socket.remoteAddress ||
        "unknown"
    );
}

function getUserAgent(req) {
    return req.headers["user-agent"] || "unknown";
}

function getDataChanges(oldData, newData) {
    const oldValues = {};
    const newValues = {};
    let hasChanges = false;

    for (const key in newData) {
        if (oldData[key] !== newData[key]) {
            oldValues[key] = oldData[key];
            newValues[key] = newData[key];
            hasChanges = true;
        }
    }

    return hasChanges ? { oldValues, newValues } : null;
}

module.exports = {
    logActivity,
    getIpAddress,
    getUserAgent,
    getDataChanges,
};
