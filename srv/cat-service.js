const cds = require('@sap/cds');

module.exports = cds.service.impl(async function() {
  const {Books} = this.entities;
  this.on('submitOrder', async (req) => {
    console.log('[submitOrder] called, req.data =', req.data);
    const { quantity } = req.data;
    const tx = cds.tx(req);

    const rows = await tx.run(req.query);      // <-- executes the bound SELECT
    const book = Array.isArray(rows) ? rows[0] : rows;

    console.log('[submitOrder] bound book from req.query:', book);
    if (!book) return req.reject(404, "Book not found");

    if (book.stock < quantity) {
      return req.reject(400, 'Insufficient stock');
    }

    await tx.update(Books).set({ stock: book.stock - quantity}).where({ID: book.ID});

    await this.emit('OrderedBook', {
      book: book.ID,
      quantity,
      buyer: req.user && req.user.id,
    });

    return {stock: book.stock - quantity};
  });
}); 