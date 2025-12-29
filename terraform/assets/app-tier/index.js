const transactionService = require('./TransactionService');
const express = require('express');
const bodyParser = require('body-parser');
const cors = require('cors');

const app = express();
const port = 4000;

app.use(bodyParser.urlencoded({ extended: true }));
app.use(bodyParser.json());
app.use(cors());

/**
 * ==========================
 * HEALTH CHECK (ALB)
 * ==========================
 */
app.get('/health', (req, res) => {
  res.status(200).json({ status: 'ok' });
});

/**
 * ==========================
 * ADD TRANSACTION
 * ==========================
 */
app.post('/transaction', (req, res) => {
  try {
    const { amount, desc } = req.body;

    if (!amount || !desc) {
      return res.status(400).json({ message: 'amount and desc are required' });
    }

    transactionService.addTransaction(amount, desc, (err, result) => {
      if (err) {
        return res.status(500).json({ message: 'failed to add transaction', error: err.message });
      }

      res.status(200).json({ message: 'added transaction successfully' });
    });
  } catch (err) {
    res.status(500).json({ message: 'something went wrong', error: err.message });
  }
});

/**
 * ==========================
 * GET ALL TRANSACTIONS
 * ==========================
 */
app.get('/transaction', (req, res) => {
  transactionService.getAllTransactions((err, results) => {
    if (err) {
      return res.status(500).json({ message: 'could not get all transactions', error: err.message });
    }

    const transactionList = results.map(row => ({
      id: row.id,
      amount: row.amount,
      description: row.description
    }));

    res.status(200).json({ result: transactionList });
  });
});

/**
 * ==========================
 * DELETE ALL TRANSACTIONS
 * ==========================
 */
app.delete('/transaction', (req, res) => {
  transactionService.deleteAllTransactions((err) => {
    if (err) {
      return res.status(500).json({ message: 'delete failed', error: err.message });
    }

    res.status(200).json({ message: 'all transactions deleted' });
  });
});

/**
 * ==========================
 * DELETE SINGLE TRANSACTION
 * ==========================
 */
app.delete('/transaction/:id', (req, res) => {
  const { id } = req.params;

  transactionService.deleteTransactionById(id, (err) => {
    if (err) {
      return res.status(500).json({ message: 'error deleting transaction', error: err.message });
    }

    res.status(200).json({ message: `transaction with id ${id} deleted` });
  });
});

/**
 * ==========================
 * GET SINGLE TRANSACTION
 * ==========================
 */
app.get('/transaction/:id', (req, res) => {
  const { id } = req.params;

  transactionService.findTransactionById(id, (err, result) => {
    if (err) {
  console.error('❌ DB ERROR in GET /transaction:', err);
  return res.status(500).json({
    message: 'could not get all transactions',
    error: err.sqlMessage || err.message
  });
}

    if (!result || result.length === 0) {
      return res.status(404).json({ message: 'transaction not found' });
    }

    const txn = result[0];
    res.status(200).json({
      id: txn.id,
      amount: txn.amount,
      desc: txn.desc
    });
  });
});

/**
 * ==========================
 * START SERVER
 * ==========================
 */
app.listen(port, '0.0.0.0', () => {
  console.log(`AB3 backend app listening at http://0.0.0.0:${port}`);
});
