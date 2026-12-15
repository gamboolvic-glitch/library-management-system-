part of 'main.dart';

class FirestoreService {
  FirestoreService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _books =>
      _firestore.collection('books');

  CollectionReference<Map<String, dynamic>> get _sales =>
      _firestore.collection('sales');

  CollectionReference<Map<String, dynamic>> get _customers =>
      _firestore.collection('customers');

  Future<List<Book>> getBooks() async {
    final snapshot = await _books.orderBy('title').get();
    return snapshot.docs.map(Book.fromDocument).toList();
  }

  Future<List<Sale>> getSales() async {
    final snapshot = await _sales.orderBy('date', descending: true).get();
    return snapshot.docs.map(Sale.fromDocument).toList();
  }

  Future<List<String>> getCustomers() async {
    final snapshot = await _customers.orderBy('name').get();
    return snapshot.docs
        .map((document) => document.data()['name'] as String)
        .toList();
  }

  Future<void> seedBooks(List<Book> books) async {
    final batch = _firestore.batch();
    for (final book in books) {
      batch.set(_books.doc(), book.toMap());
    }
    await batch.commit();
  }

  Future<String> addBook(Book book) async {
    final document = await _books.add(book.toMap());
    return document.id;
  }

  Future<void> updateBook(Book book) async {
    final id = book.id;
    if (id == null) {
      throw StateError('Cannot update a book without a Firestore document ID.');
    }
    await _books.doc(id).update(book.toMap());
  }

  Future<void> deleteBook(Book book) async {
    final id = book.id;
    if (id == null) {
      throw StateError('Cannot delete a book without a Firestore document ID.');
    }
    await _books.doc(id).delete();
  }

  Future<void> recordSale({
    required Sale sale,
    required Book book,
    required int quantity,
  }) async {
    final bookId = book.id;
    if (bookId == null) {
      throw StateError('Cannot record a sale for a book without a document ID.');
    }

    final bookReference = _books.doc(bookId);
    final saleReference = _sales.doc();
    final customerReference = _customers.doc(_customerDocumentId(sale.customer));

    await _firestore.runTransaction((transaction) async {
      final bookSnapshot = await transaction.get(bookReference);
      final data = bookSnapshot.data();
      if (data == null) {
        throw StateError('The selected book no longer exists.');
      }

      if (sale.format == 'Physical') {
        final currentStock = (data['stock'] as num).toInt();
        if (currentStock < quantity) {
          throw StateError('Not enough physical stock available.');
        }
        transaction.update(bookReference, {
          'stock': currentStock - quantity,
        });
      }

      transaction.set(saleReference, sale.toMap());
      transaction.set(
        customerReference,
        {
          'name': sale.customer,
          'updatedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    });
  }

  String _customerDocumentId(String name) {
    return base64Url.encode(utf8.encode(name));
  }
}
