const dbcreds = require('./DbConfig');
const mysql = require('mysql');

// Create connection
const con = mysql.createConnection({
    host: dbcreds.DB_HOST,
    user: dbcreds.DB_USER,
    password: dbcreds.DB_PWD,
    database: dbcreds.DB_DATABASE
});

// Test the connection at startup
con.connect((err) => {
    if (err) {
        console.error('❌ Database connection failed:', err.message);
    } else {
        console.log('✅ Successfully connected to the database!');

        // Ensure the transactions table exists
        const createTableQuery = `
        CREATE TABLE IF NOT EXISTS transactions (
            id INT AUTO_INCREMENT PRIMARY KEY,
            amount DECIMAL(10,2) NOT NULL,
            description VARCHAR(255) NOT NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
        `;
        con.query(createTableQuery, (err) => {
            if (err) {
                console.error('❌ Error creating transactions table:', err.message);
            } else {
                console.log('✅ transactions table is ready');
            }
        });
    }
});

// Add a transaction
function addTransaction(amount, desc, callback) {
    const sql = `INSERT INTO transactions (amount, description) VALUES (?, ?)`;
    con.query(sql, [amount, desc], (err, result) => {
        if (err) return callback(err);
        console.log("✅ Transaction added successfully");
        return callback(null, result);
    });
}

// Get all transactions
function getAllTransactions(callback) {
    const sql = "SELECT * FROM transactions";
    con.query(sql, (err, results) => {
        if (err) return callback(err);
        console.log("📄 Retrieved all transactions");
        return callback(null, results);
    });
}

// Find transaction by ID
function findTransactionById(id, callback) {
    const sql = `SELECT * FROM transactions WHERE id = ?`;
    con.query(sql, [id], (err, results) => {
        if (err) return callback(err);
        console.log(`🔍 Retrieved transaction with id ${id}`);
        return callback(null, results);
    });
}

// Delete all transactions
function deleteAllTransactions(callback) {
    const sql = "DELETE FROM transactions";
    con.query(sql, (err, result) => {
        if (err) return callback(err);
        console.log("🗑️ Deleted all transactions");
        return callback(null);
    });
}

// Delete transaction by ID
function deleteTransactionById(id, callback) {
    const sql = "DELETE FROM transactions WHERE id = ?";
    con.query(sql, [id], (err, result) => {
        if (err) return callback(err);
        console.log(`🗑️ Deleted transaction with id ${id}`);
        return callback(null);
    });
}

// Export functions
module.exports = {
    addTransaction,
    getAllTransactions,
    findTransactionById,
    deleteAllTransactions,
    deleteTransactionById
};
