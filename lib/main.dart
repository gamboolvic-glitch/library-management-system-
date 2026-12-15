import 'package:flutter/material.dart';
import 'dart:math' as math;

// =====================================================
//  BOOK LIBRARY - ADMIN + CUSTOMER (hal fayl)
// =====================================================

void main() {
  runApp(const BookLibraryApp());
}

const Color navy = Color(0xFF142C4F);
const Color blue = Color(0xFF315C81);
const Color background = Color(0xFFF4F6FA);

class BookLibraryApp extends StatelessWidget {
  const BookLibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Book Library',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: blue,
        scaffoldBackgroundColor: background,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: navy,
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

// =====================================================
//  ADMIN SECTION
// =====================================================

// ================= LOGIN =================

class AdminLogin extends StatefulWidget {
  const AdminLogin({super.key});

  @override
  State<AdminLogin> createState() => _AdminLoginState();
}

class _AdminLoginState extends State<AdminLogin> {
  final email = TextEditingController();
  final password = TextEditingController();
  bool hidePassword = true;

  void login() {
    if (email.text.trim() == 'admin@booklibrary.com' &&
        password.text == '123456') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AdminPanel()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Incorrect email or password')),
      );
    }
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 420),
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                const Icon(Icons.menu_book, color: navy, size: 75),
                const SizedBox(height: 15),
                const Text(
                  'BOOK LIBRARY',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),
                const Text(
                  'ADMIN MANAGEMENT SYSTEM',
                  style: TextStyle(color: Colors.grey, letterSpacing: 2),
                ),
                const SizedBox(height: 35),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Admin Login',
                    style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Sign in to manage your bookstore.'),
                ),
                const SizedBox(height: 25),
                TextField(
                  controller: email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Admin Email',
                    prefixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: password,
                  obscureText: hidePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(hidePassword
                          ? Icons.visibility_off
                          : Icons.visibility),
                      onPressed: () {
                        setState(() => hidePassword = !hidePassword);
                      },
                    ),
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: navy,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('LOGIN TO DASHBOARD'),
                  ),
                ),
                const SizedBox(height: 20),
                const Text('Demo Email: admin@booklibrary.com',
                    style: TextStyle(fontSize: 12, color: Colors.grey)),
                const Text('Demo Password: 123456',
                    style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================= MODELS =================

class Book {
  String title;
  String author;
  String category;
  String language;
  String format;
  String pdfFile;
  double price;
  int stock;

  Book({
    required this.title,
    required this.author,
    required this.category,
    required this.language,
    required this.format,
    required this.pdfFile,
    required this.price,
    required this.stock,
  });
}

class Sale {
  String customer;
  String book;
  String format;
  int quantity;
  double total;
  DateTime date;

  // Only filled for online orders placed by customers
  String? orderId;
  String? payment;
  String? phone;
  String? address;

  Sale({
    required this.customer,
    required this.book,
    required this.format,
    required this.quantity,
    required this.total,
    required this.date,
    this.orderId,
    this.payment,
    this.phone,
    this.address,
  });
}

// ================= SHARED DATA (admin + customer) =================

class LibraryData {
  static final List<Book> books = [
    Book(title: 'Atomic Habits', author: 'James Clear',
      category: 'Self Development', language: 'English',
      format: 'Both', pdfFile: 'atomic_habits.pdf',
      price: 15, stock: 20),
    Book(title: 'Rich Dad Poor Dad', author: 'Robert Kiyosaki',
      category: 'Business', language: 'English',
      format: 'Both', pdfFile: 'rich_dad.pdf',
      price: 14, stock: 15),
    Book(title: 'The Alchemist', author: 'Paulo Coelho',
      category: 'Fiction', language: 'English',
      format: 'Physical', pdfFile: '',
      price: 12, stock: 12),
    Book(title: 'Think and Grow Rich', author: 'Napoleon Hill',
      category: 'Business', language: 'English',
      format: 'PDF', pdfFile: 'think_grow_rich.pdf',
      price: 10, stock: 0),
    Book(title: 'Deep Work', author: 'Cal Newport',
      category: 'Productivity', language: 'English',
      format: 'Both', pdfFile: 'deep_work.pdf',
      price: 16, stock: 10),
    Book(title: 'The Psychology of Money', author: 'Morgan Housel',
      category: 'Finance', language: 'English',
      format: 'Both', pdfFile: 'psychology_money.pdf',
      price: 18, stock: 9),
    Book(title: 'Start With Why', author: 'Simon Sinek',
      category: 'Leadership', language: 'English',
      format: 'Physical', pdfFile: '',
      price: 13, stock: 8),
    Book(title: 'The Power of Now', author: 'Eckhart Tolle',
      category: 'Personal Growth', language: 'English',
      format: 'PDF', pdfFile: 'power_now.pdf',
      price: 11, stock: 0),
    Book(title: 'How to Win Friends and Influence People',
      author: 'Dale Carnegie', category: 'Personal Growth',
      language: 'English', format: 'Both',
      pdfFile: 'friends.pdf', price: 15, stock: 10),
    Book(title: 'The 7 Habits of Highly Effective People',
      author: 'Stephen Covey', category: 'Leadership',
      language: 'English', format: 'Both',
      pdfFile: 'seven_habits.pdf', price: 17, stock: 12),
    Book(title: 'Halgankii Xornimada Soomaaliya',
      author: 'Qoraa Soomaaliyeed', category: 'History',
      language: 'Somali', format: 'Physical',
      pdfFile: '', price: 10, stock: 15),
    Book(title: 'Taariikhda Soomaaliya',
      author: 'Qoraa Soomaaliyeed', category: 'History',
      language: 'Somali', format: 'Both',
      pdfFile: 'taariikh.pdf', price: 12, stock: 10),
    Book(title: 'Hiddo iyo Dhaqan Soomaaliyeed',
      author: 'Qoraa Soomaaliyeed', category: 'Culture',
      language: 'Somali', format: 'PDF',
      pdfFile: 'hiddo.pdf', price: 8, stock: 0),
    Book(title: 'Sheekooyin Soomaaliyeed',
      author: 'Qoraa Soomaaliyeed', category: 'Stories',
      language: 'Somali', format: 'Both',
      pdfFile: 'sheekooyin.pdf', price: 7, stock: 8),
    Book(title: 'Maansada Soomaaliyeed',
      author: 'Qoraa Soomaaliyeed', category: 'Literature',
      language: 'Somali', format: 'Physical',
      pdfFile: '', price: 9, stock: 7),
    Book(title: 'Barashada Af-Soomaaliga',
      author: 'Qoraa Soomaaliyeed', category: 'Education',
      language: 'Somali', format: 'Both',
      pdfFile: 'afsoomaali.pdf', price: 6, stock: 12),
    Book(title: 'Horumarka iyo Hogaaminta',
      author: 'Qoraa Soomaaliyeed', category: 'Leadership',
      language: 'Somali', format: 'PDF',
      pdfFile: 'hogaamin.pdf', price: 11, stock: 0),
    Book(title: 'Dhaqaalaha iyo Ganacsiga',
      author: 'Qoraa Soomaaliyeed', category: 'Business',
      language: 'Somali', format: 'Both',
      pdfFile: 'ganacsi.pdf', price: 13, stock: 14),
  ];

  static final List<Sale> sales = [];
  static final List<String> customers = [];
}

extension BookFormat on Book {
  bool get hasPhysical => format != 'PDF';
  bool get hasPdf => format != 'Physical';
}

// ================= ADMIN PANEL =================

class AdminPanel extends StatefulWidget {
  const AdminPanel({super.key});

  @override
  State<AdminPanel> createState() => _AdminPanelState();
}

class _AdminPanelState extends State<AdminPanel> {
  int selectedPage = 0;
  String search = '';

  // SETTINGS DATA

  String storeName = 'Book Library';
  String adminName = 'mr yahye';
  String adminEmail = 'yahye@gmail.com';
  String language = 'English';
  String currency = 'USD';
  String accountType = 'Administrator';

  String get symbol {
    switch (currency) {
      case 'USD':
        return '\$';
      case 'EUR':
        return '€';
      case 'GBP':
        return '£';
      case 'SOS':
        return 'Sh.So.';
      default:
        return '\$';
    }
  }

  String money(double amount) =>
      '$symbol${amount.toStringAsFixed(2)}';

  // Xogtan waa la wadaagaa (admin + customer) - eeg LibraryData
  List<Book> get books => LibraryData.books;

  List<Sale> get sales => LibraryData.sales;
  List<String> get customers => LibraryData.customers;

  final List<Map<String, dynamic>> menu = [
    {'name': 'Dashboard', 'icon': Icons.dashboard_outlined},
    {'name': 'Books Management', 'icon': Icons.menu_book_outlined},
    {'name': 'Book Sales', 'icon': Icons.shopping_cart_outlined},
    {'name': 'Customers', 'icon': Icons.people_outline},
    {'name': 'Inventory', 'icon': Icons.inventory_2_outlined},
    {'name': 'Analytics & Reports', 'icon': Icons.analytics_outlined},
    {'name': 'Settings', 'icon': Icons.settings_outlined},
  ];

  double get revenue =>
      sales.fold(0.0, (sum, sale) => sum + sale.total);

  int get totalSold =>
      sales.fold(0, (sum, sale) => sum + sale.quantity);

  int get physicalStock => books
      .where((b) => b.format != 'PDF')
      .fold(0, (sum, b) => sum + b.stock);

  int get digitalBooks =>
      books.where((b) => b.format != 'Physical').length;

  int get lowStock => books
      .where((b) => b.format != 'PDF' && b.stock <= 3)
      .length;

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final desktop = constraints.maxWidth >= 850;

        return Scaffold(
          body: Row(
            children: [
              if (desktop) sideBar(),
              Expanded(
                child: Column(
                  children: [
                    topBar(),
                    Expanded(child: pageContent()),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: desktop ? null : mobileNavigation(),
        );
      },
    );
  }

  // ================= SIDEBAR =================

  Widget sideBar() {
    return Container(
      width: 245,
      color: navy,
      child: Column(
        children: [
          const SizedBox(height: 25),
          const Icon(Icons.menu_book, color: Colors.white, size: 45),
          const SizedBox(height: 10),
          Text(
            storeName.toUpperCase(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text('ADMIN PANEL',
              style: TextStyle(color: Colors.white60, fontSize: 11)),
          const SizedBox(height: 35),
          Expanded(
            child: ListView.builder(
              itemCount: menu.length,
              itemBuilder: (context, index) {
                final item = menu[index];
                final active = selectedPage == index;

                return Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 4),
                  child: ListTile(
                    selected: active,
                    selectedTileColor: Colors.white.withValues(alpha: 0.15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    leading: Icon(
                      item['icon'] as IconData,
                      color: active ? Colors.white : Colors.white70,
                    ),
                    title: Text(
                      item['name'] as String,
                      style: TextStyle(
                        color: active ? Colors.white : Colors.white70,
                        fontSize: 13,
                        fontWeight:
                            active ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    onTap: () {
                      setState(() => selectedPage = index);
                    },
                  ),
                );
              },
            ),
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.white70),
            title: const Text('Logout',
                style: TextStyle(color: Colors.white70)),
            onTap: logout,
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }

  // ================= MOBILE NAV =================

  Widget mobileNavigation() {
    final index = selectedPage > 4 ? 0 : selectedPage;

    return NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (value) {
        setState(() => selectedPage = value);
      },
      destinations: const [
        NavigationDestination(icon: Icon(Icons.dashboard), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.menu_book), label: 'Books'),
        NavigationDestination(icon: Icon(Icons.shopping_cart), label: 'Sales'),
        NavigationDestination(icon: Icon(Icons.people), label: 'Customers'),
        NavigationDestination(icon: Icon(Icons.inventory), label: 'Stock'),
      ],
    );
  }

  // ================= TOP BAR =================

  Widget topBar() {
    return Container(
      height: 75,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Row(
        children: [
          Expanded(
            child: Text(
              menu[selectedPage]['name'] as String,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
          ),
          Stack(
            children: [
              IconButton(
                onPressed: showNotifications,
                icon: const Icon(Icons.notifications_none,
                    color: navy, size: 27),
              ),
              if (lowStock > 0)
                Positioned(
                  right: 7,
                  top: 7,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text('$lowStock',
                        style: const TextStyle(
                            color: Colors.white, fontSize: 9)),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          InkWell(
            onTap: showAdminProfileDialog,
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0xFFE8EEF7),
                  child: Icon(Icons.person, color: navy),
                ),
                const SizedBox(width: 8),
                Text(adminName,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: navy)),
                const Icon(Icons.keyboard_arrow_down, color: navy),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= ADMIN PROFILE =================

  void showAdminProfileDialog() {
    final name = TextEditingController(text: adminName);
    final email = TextEditingController(text: adminEmail);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Admin Profile'),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundColor: Color(0xFFE8EEF7),
                child: Icon(Icons.person, size: 45, color: navy),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: name,
                decoration: const InputDecoration(
                  labelText: 'Admin Name',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Admin Email',
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (name.text.trim().isEmpty ||
                  !email.text.trim().contains('@')) {
                showMessage('Please enter valid information');
                return;
              }

              setState(() {
                adminName = name.text.trim();
                adminEmail = email.text.trim();
              });

              Navigator.pop(dialogContext);
              showMessage('Profile updated successfully');
            },
            child: const Text('Save Profile'),
          ),
        ],
      ),
    );
  }

  // ================= NOTIFICATIONS =================

  void showNotifications() {
    final alerts = books
        .where((b) => b.format != 'PDF' && b.stock <= 3)
        .toList();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Notifications'),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (alerts.isNotEmpty) ...[
                  const Text('Low Stock Alerts',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  ...alerts.map((book) => ListTile(
                    leading: const Icon(Icons.warning_amber,
                        color: Colors.orange),
                    title: Text(book.title),
                    subtitle: Text('${book.stock} units remaining'),
                    onTap: () {
                      Navigator.pop(dialogContext);
                      setState(() => selectedPage = 4);
                    },
                  )),
                ],
                if (sales.isNotEmpty) ...[
                  const SizedBox(height: 15),
                  const Text('Recent Sales',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  ...sales.reversed.take(3).map((sale) => ListTile(
                    leading: const Icon(Icons.shopping_cart,
                        color: Colors.green),
                    title: Text(sale.book),
                    subtitle: Text('Customer: ${sale.customer}'),
                    trailing: Text(money(sale.total)),
                  )),
                ],
                if (alerts.isEmpty && sales.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(25),
                    child: Text('No new notifications'),
                  ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  // ================= PAGE CONTENT =================

  Widget pageContent() {
    switch (selectedPage) {
      case 0:
        return dashboardPage();
      case 1:
        return booksPage();
      case 2:
        return salesPage();
      case 3:
        return customersPage();
      case 4:
        return inventoryPage();
      case 5:
        return analyticsPage();
      default:
        return settingsPage();
    }
  }

  // ================= DASHBOARD =================

  Widget dashboardPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [navy, blue]),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Welcome Back, $adminName!',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text(
                  'Manage your books, sales and business performance.',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text('Business Overview',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          GridView.count(
            crossAxisCount:
                MediaQuery.of(context).size.width > 600 ? 4 : 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
            children: [
              statCard('Total Books', '${books.length}',
                  Icons.menu_book, blue),
              statCard('Total Sales', '$totalSold',
                  Icons.shopping_bag, Colors.green),
              statCard('Revenue', money(revenue),
                  Icons.account_balance_wallet, Colors.orange),
              statCard('Customers', '${customers.length}',
                  Icons.people, Colors.purple),
            ],
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Sales Performance',
                  style: TextStyle(fontSize: 19,
                      fontWeight: FontWeight.bold)),
              TextButton(
                onPressed: () => setState(() => selectedPage = 5),
                child: const Text('View Analysis'),
              ),
            ],
          ),
          revenueChart(),
          const SizedBox(height: 25),
          const Text('Recent Transactions',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          if (sales.isEmpty)
            emptyState('No transactions yet')
          else
            ...sales.reversed.take(5).map(saleTile),
          const SizedBox(height: 20),
          const Text('Quick Actions',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              actionButton('Add Book', Icons.add, () => showBookDialog()),
              actionButton('New Sale', Icons.sell, showSaleDialog),
              actionButton('View Reports', Icons.analytics,
                  () => setState(() => selectedPage = 5)),
            ],
          ),
        ],
      ),
    );
  }

  Widget statCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 27),
          const Spacer(),
          FittedBox(
            child: Text(value,
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: navy)),
          ),
          Text(title,
              style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget actionButton(String title, IconData icon, VoidCallback action) {
    return ElevatedButton.icon(
      onPressed: action,
      icon: Icon(icon),
      label: Text(title),
    );
  }

  // ================= BOOK MANAGEMENT =================

  Widget booksPage() {
    final filtered = books.where((book) {
      return book.title.toLowerCase().contains(search.toLowerCase()) ||
          book.author.toLowerCase().contains(search.toLowerCase());
    }).toList();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (value) => setState(() => search = value),
                  decoration: const InputDecoration(
                    hintText: 'Search books...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                onPressed: showBookDialog,
                icon: const Icon(Icons.add),
                label: const Text('Add Book'),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Expanded(
            child: filtered.isEmpty
                ? emptyState('No books found')
                : ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final book = filtered[index];
                      return Card(
                        color: Colors.white,
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: const Color(0xFFEAF0F8),
                            child: Icon(
                              book.format == 'PDF'
                                  ? Icons.picture_as_pdf
                                  : Icons.menu_book,
                              color: navy,
                            ),
                          ),
                          title: Text(book.title,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold)),
                          subtitle: Text(
                            '${book.author} • ${book.language}\n'
                            '${book.format} • Stock: ${book.stock}',
                          ),
                          isThreeLine: true,
                          trailing: PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'edit') {
                                showBookDialog(book: book);
                              } else {
                                confirmDelete(book);
                              }
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                  value: 'edit', child: Text('Edit')),
                              PopupMenuItem(
                                  value: 'delete', child: Text('Delete')),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  void showBookDialog({Book? book}) {
    final title = TextEditingController(text: book?.title ?? '');
    final author = TextEditingController(text: book?.author ?? '');
    final category = TextEditingController(text: book?.category ?? '');
    final price = TextEditingController(
        text: book == null ? '' : book.price.toString());
    final stock = TextEditingController(
        text: book == null ? '0' : book.stock.toString());
    final pdf = TextEditingController(text: book?.pdfFile ?? '');

    String bookLanguage = book?.language ?? 'English';
    String format = book?.format ?? 'Physical';

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, updateDialog) {
          return AlertDialog(
            title: Text(book == null ? 'Add New Book' : 'Edit Book'),
            content: SizedBox(
              width: 420,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    dialogField(title, 'Book Title'),
                    dialogField(author, 'Author'),
                    dialogField(category, 'Category'),
                    dialogField(price, 'Price',
                        keyboard: TextInputType.number),
                    dialogField(stock, 'Physical Stock',
                        keyboard: TextInputType.number),
                    DropdownButtonFormField<String>(
                      value: bookLanguage,
                      decoration: const InputDecoration(
                        labelText: 'Language',
                        border: OutlineInputBorder(),
                      ),
                      items: ['English', 'Somali'].map((v) =>
                          DropdownMenuItem(value: v, child: Text(v))).toList(),
                      onChanged: (v) =>
                          updateDialog(() => bookLanguage = v ?? 'English'),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: format,
                      decoration: const InputDecoration(
                        labelText: 'Book Format',
                        border: OutlineInputBorder(),
                      ),
                      items: ['Physical', 'PDF', 'Both'].map((v) =>
                          DropdownMenuItem(value: v, child: Text(v))).toList(),
                      onChanged: (v) =>
                          updateDialog(() => format = v ?? 'Physical'),
                    ),
                    if (format != 'Physical') ...[
                      const SizedBox(height: 12),
                      dialogField(pdf, 'PDF filename / file reference'),
                    ],
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  final p = double.tryParse(price.text);
                  final s = int.tryParse(stock.text);

                  if (title.text.trim().isEmpty ||
                      author.text.trim().isEmpty ||
                      p == null || p < 0 ||
                      s == null || s < 0 ||
                      (format != 'Physical' && pdf.text.trim().isEmpty)) {
                    showMessage('Please enter valid book information');
                    return;
                  }

                  setState(() {
                    if (book == null) {
                      books.add(Book(
                        title: title.text.trim(),
                        author: author.text.trim(),
                        category: category.text.trim(),
                        language: bookLanguage,
                        format: format,
                        pdfFile: format == 'Physical' ? '' : pdf.text.trim(),
                        price: p,
                        stock: format == 'PDF' ? 0 : s,
                      ));
                    } else {
                      book.title = title.text.trim();
                      book.author = author.text.trim();
                      book.category = category.text.trim();
                      book.language = bookLanguage;
                      book.format = format;
                      book.pdfFile =
                          format == 'Physical' ? '' : pdf.text.trim();
                      book.price = p;
                      book.stock = format == 'PDF' ? 0 : s;
                    }
                  });

                  Navigator.pop(dialogContext);
                  showMessage('Book saved successfully');
                },
                child: const Text('Save Book'),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget dialogField(
    TextEditingController controller,
    String label, {
    TextInputType keyboard = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: keyboard,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  void confirmDelete(Book book) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Book?'),
        content: Text('Do you want to delete ${book.title}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() => books.remove(book));
              Navigator.pop(dialogContext);
              showMessage('Book deleted');
            },
            child: const Text('Delete',
                style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // ================= SALES =================

  Widget salesPage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: statCard('Total Revenue', money(revenue),
                    Icons.attach_money, Colors.green),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: statCard('Transactions', '${sales.length}',
                    Icons.receipt_long, blue),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: showSaleDialog,
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text('Create New Sale'),
            ),
          ),
          const SizedBox(height: 15),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('Sales Transactions',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19)),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: sales.isEmpty
                ? emptyState('No sales recorded yet')
                : ListView(
                    children: sales.reversed.map(saleTile).toList(),
                  ),
          ),
        ],
      ),
    );
  }

  void showSaleDialog() {
    if (books.isEmpty) {
      showMessage('Add a book first');
      return;
    }

    final name = TextEditingController();
    final quantity = TextEditingController(text: '1');

    Book selected = books.first;
    String format =
        selected.format == 'Both' ? 'Physical' : selected.format;

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, updateDialog) {
          final count = int.tryParse(quantity.text) ?? 1;
          final total = selected.price * math.max(1, count);

          return AlertDialog(
            title: const Text('New Book Sale'),
            content: SizedBox(
              width: 420,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    dialogField(name, 'Customer Name'),
                    DropdownButtonFormField<Book>(
                      value: selected,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Select Book',
                        border: OutlineInputBorder(),
                      ),
                      items: books.map((b) =>
                          DropdownMenuItem(
                            value: b,
                            child: Text(b.title,
                                overflow: TextOverflow.ellipsis),
                          )).toList(),
                      onChanged: (v) {
                        if (v != null) {
                          updateDialog(() {
                            selected = v;
                            format = v.format == 'Both'
                                ? 'Physical'
                                : v.format;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: format,
                      decoration: const InputDecoration(
                        labelText: 'Sale Format',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        if (selected.format != 'PDF')
                          const DropdownMenuItem(
                              value: 'Physical', child: Text('Physical')),
                        if (selected.format != 'Physical')
                          const DropdownMenuItem(
                              value: 'PDF', child: Text('Digital PDF')),
                      ],
                      onChanged: (v) {
                        if (v != null) updateDialog(() => format = v);
                      },
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: quantity,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Quantity',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => updateDialog(() {}),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF0F8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Amount',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text(money(total),
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: navy)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  final qty = int.tryParse(quantity.text);

                  if (name.text.trim().isEmpty ||
                      qty == null || qty < 1) {
                    showMessage('Enter customer name and valid quantity');
                    return;
                  }

                  if (format == 'Physical' && selected.stock < qty) {
                    showMessage('Not enough physical stock available');
                    return;
                  }

                  setState(() {
                    if (format == 'Physical') selected.stock -= qty;

                    if (!customers.contains(name.text.trim())) {
                      customers.add(name.text.trim());
                    }

                    sales.add(Sale(
                      customer: name.text.trim(),
                      book: selected.title,
                      format: format,
                      quantity: qty,
                      total: selected.price * qty,
                      date: DateTime.now(),
                    ));
                  });

                  Navigator.pop(dialogContext);
                  showMessage('Sale recorded successfully');
                },
                child: const Text('Complete Sale'),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget saleTile(Sale sale) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFEAF0F8),
          child: Icon(
            sale.format == 'PDF' ? Icons.picture_as_pdf : Icons.menu_book,
            color: navy,
          ),
        ),
        title: Text(sale.book,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
          '${sale.customer} • ${sale.format} • Qty: ${sale.quantity}\n'
          '${sale.date.toString().substring(0, 16)}'
          '${sale.orderId != null ? '  •  ${sale.orderId} (Online)' : ''}',
        ),
        isThreeLine: true,
        onTap: sale.orderId == null ? null : () => showSaleDetails(sale),
        trailing: Text(money(sale.total),
            style: const TextStyle(
                color: Colors.green, fontWeight: FontWeight.bold)),
      ),
    );
  }

  void showSaleDetails(Sale sale) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Online Order ${sale.orderId}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Customer: ${sale.customer}'),
            Text('Phone: ${sale.phone ?? '-'}'),
            Text('Address: ${sale.address ?? '-'}'),
            Text('Payment: ${sale.payment ?? '-'}'),
            const Divider(),
            Text('Book: ${sale.book}'),
            Text('Format: ${sale.format}'),
            Text('Quantity: ${sale.quantity}'),
            Text('Total: ${money(sale.total)}'),
            Text('Date: ${sale.date.toString().substring(0, 16)}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  // ================= CUSTOMERS =================

  Widget customersPage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Total Customers: ${customers.length}',
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          Expanded(
            child: customers.isEmpty
                ? emptyState('No customers registered yet')
                : ListView.builder(
                    itemCount: customers.length,
                    itemBuilder: (context, index) {
                      final customer = customers[index];
                      final customerSales = sales
                          .where((s) => s.customer == customer)
                          .toList();

                      final spent = customerSales.fold(
                          0.0, (sum, s) => sum + s.total);

                      return Card(
                        color: Colors.white,
                        child: ListTile(
                          leading: const CircleAvatar(
                              child: Icon(Icons.person)),
                          title: Text(customer),
                          subtitle: Text(
                              '${customerSales.length} transactions'),
                          trailing: Text(money(spent),
                              style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold)),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // ================= INVENTORY =================

  Widget inventoryPage() {
    final physical = books.where((b) => b.format != 'PDF').toList();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount:
                MediaQuery.of(context).size.width > 1000 ? 4 : 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.7,
            children: [
              statCard('Physical Stock', '$physicalStock',
                  Icons.inventory, blue),
              statCard('Digital Books', '$digitalBooks',
                  Icons.picture_as_pdf, Colors.purple),
              statCard('Low Stock', '$lowStock',
                  Icons.warning_amber, Colors.orange),
              statCard('Total Titles', '${books.length}',
                  Icons.library_books, Colors.green),
            ],
          ),
          const SizedBox(height: 20),
          const Text('Physical Book Inventory',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Expanded(
            child: ListView(
              children: physical.map((book) {
                return Card(
                  color: Colors.white,
                  child: ListTile(
                    title: Text(book.title),
                    subtitle: Text('Price: ${money(book.price)}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('${book.stock} units',
                            style: TextStyle(
                                color: book.stock <= 3
                                    ? Colors.red
                                    : Colors.green,
                                fontWeight: FontWeight.bold)),
                        IconButton(
                          icon: const Icon(Icons.edit, color: blue),
                          onPressed: () => updateStock(book),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  void updateStock(Book book) {
    final controller = TextEditingController(
        text: book.stock.toString());

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Update Stock'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
              labelText: 'New stock quantity'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final value = int.tryParse(controller.text);
              if (value == null || value < 0) {
                showMessage('Enter a valid quantity');
                return;
              }

              setState(() => book.stock = value);
              Navigator.pop(dialogContext);
              controller.dispose();
              showMessage('Stock updated successfully');
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  // ================= ANALYTICS =================

  Widget analyticsPage() {
    final pdfSales = sales
        .where((s) => s.format == 'PDF')
        .fold(0.0, (sum, s) => sum + s.total);

    final physicalSales = sales
        .where((s) => s.format == 'Physical')
        .fold(0.0, (sum, s) => sum + s.total);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Business Analytics',
              style: TextStyle(fontSize: 23,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          statCard('Total Revenue', money(revenue),
              Icons.account_balance_wallet, Colors.green),
          const SizedBox(height: 15),
          revenueChart(),
          const SizedBox(height: 25),
          const Text('Sales by Format',
              style: TextStyle(fontSize: 19,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Card(
            color: Colors.white,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.menu_book, color: blue),
                  title: const Text('Physical Book Revenue'),
                  trailing: Text(money(physicalSales),
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.picture_as_pdf,
                      color: Colors.purple),
                  title: const Text('PDF Book Revenue'),
                  trailing: Text(money(pdfSales),
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text('Business Summary',
              style: TextStyle(fontSize: 19,
                  fontWeight: FontWeight.bold)),
          Card(
            color: Colors.white,
            child: Column(
              children: [
                summaryRow('Total Books', '${books.length}'),
                summaryRow('Total Transactions', '${sales.length}'),
                summaryRow('Total Items Sold', '$totalSold'),
                summaryRow('Total Customers', '${customers.length}'),
                summaryRow('Physical Stock', '$physicalStock'),
                summaryRow('Low Stock Warnings', '$lowStock'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                showMessage(
                  'Report: ${sales.length} sales, '
                  '${money(revenue)} revenue.',
                );
              },
              icon: const Icon(Icons.summarize),
              label: const Text('View Report Summary'),
            ),
          ),
        ],
      ),
    );
  }

  Widget summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: 16, vertical: 13),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value,
              style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // ================= REVENUE CHART =================

  Widget revenueChart() {
    final now = DateTime.now();

    final monthValues = List<double>.generate(6, (index) {
      final month = DateTime(now.year, now.month - 5 + index);
      return sales
          .where((s) =>
              s.date.year == month.year &&
              s.date.month == month.month)
          .fold(0.0, (sum, s) => sum + s.total);
    });

    final maxValue = monthValues.fold<double>(
      0,
      (previous, value) => math.max(previous, value).toDouble(),
    );

    final labels = List.generate(6, (index) {
      final date = DateTime(now.year, now.month - 5 + index);
      const months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
      ];
      return months[date.month - 1];
    });

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Monthly Revenue',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 25),
          SizedBox(
            height: 165,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(6, (index) {
                final height = maxValue == 0
                    ? 5.0
                    : 110 * monthValues[index] / maxValue;

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(money(monthValues[index]),
                            style: const TextStyle(
                                fontSize: 9, color: Colors.grey)),
                        const SizedBox(height: 5),
                        Container(
                          height: math.max(5.0, height).toDouble(),
                          decoration: BoxDecoration(
                            color: blue,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(labels[index],
                            style: const TextStyle(fontSize: 10)),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  // ================= SETTINGS =================

  Widget settingsPage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'System Settings',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),

        // STORE NAME

        Card(
          color: Colors.white,
          child: ListTile(
            leading: const Icon(Icons.store, color: blue),
            title: const Text('Store Name'),
            subtitle: Text(storeName),
            trailing: IconButton(
              icon: const Icon(Icons.edit),
              onPressed: editStoreName,
            ),
          ),
        ),

        // ADMIN NAME

        Card(
          color: Colors.white,
          child: ListTile(
            leading: const Icon(Icons.person, color: blue),
            title: const Text('Admin Name'),
            subtitle: Text(adminName),
            trailing: IconButton(
              icon: const Icon(Icons.edit),
              onPressed: showAdminProfileDialog,
            ),
          ),
        ),

        // ADMIN EMAIL

        Card(
          color: Colors.white,
          child: ListTile(
            leading: const Icon(Icons.email, color: blue),
            title: const Text('Admin Email'),
            subtitle: Text(adminEmail),
            trailing: IconButton(
              icon: const Icon(Icons.edit),
              onPressed: showAdminProfileDialog,
            ),
          ),
        ),

        // LANGUAGE

        Card(
          color: Colors.white,
          child: ListTile(
            leading: const Icon(Icons.language, color: blue),
            title: const Text('Available Languages'),
            subtitle: Text(language),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: changeLanguage,
          ),
        ),

        // CURRENCY

        Card(
          color: Colors.white,
          child: ListTile(
            leading: const Icon(Icons.payments, color: blue),
            title: const Text('Currency'),
            subtitle: Text('$currency ($symbol)'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: changeCurrency,
          ),
        ),

        // ACCOUNT TYPE

        Card(
          color: Colors.white,
          child: ListTile(
            leading: const Icon(
                Icons.admin_panel_settings, color: blue),
            title: const Text('Account Type'),
            subtitle: Text(accountType),
          ),
        ),

        const SizedBox(height: 25),

        // LOGOUT

        SizedBox(
          height: 48,
          child: OutlinedButton.icon(
            onPressed: logout,
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
            style: OutlinedButton.styleFrom(
              foregroundColor: blue,
            ),
          ),
        ),
      ],
    );
  }

  // ================= EDIT STORE NAME =================

  void editStoreName() {
    final controller = TextEditingController(text: storeName);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Store Name'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Store Name',
            prefixIcon: Icon(Icons.store),
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isEmpty) {
                showMessage('Store name cannot be empty');
                return;
              }

              setState(() {
                storeName = controller.text.trim();
              });

              Navigator.pop(dialogContext);
              controller.dispose();
              showMessage('Store name updated successfully');
            },
            child: const Text('Save Changes'),
          ),
        ],
      ),
    );
  }

  // ================= CHANGE LANGUAGE =================

  void changeLanguage() {
    String selected = language;

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, updateDialog) {
          return AlertDialog(
            title: const Text('Select Language'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RadioListTile<String>(
                  title: const Text('English'),
                  value: 'English',
                  groupValue: selected,
                  onChanged: (v) {
                    updateDialog(() => selected = v!);
                  },
                ),
                RadioListTile<String>(
                  title: const Text('Somali'),
                  value: 'Somali',
                  groupValue: selected,
                  onChanged: (v) {
                    updateDialog(() => selected = v!);
                  },
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() => language = selected);
                  Navigator.pop(dialogContext);
                  showMessage('Language preference updated');
                },
                child: const Text('Save'),
              ),
            ],
          );
        },
      ),
    );
  }

  // ================= CHANGE CURRENCY =================

  void changeCurrency() {
    String selected = currency;

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, updateDialog) {
          return AlertDialog(
            title: const Text('Select Currency'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                currencyOption('USD', 'US Dollar (\$)', selected,
                    (v) => updateDialog(() => selected = v)),
                currencyOption('EUR', 'Euro (€)', selected,
                    (v) => updateDialog(() => selected = v)),
                currencyOption('GBP', 'British Pound (£)', selected,
                    (v) => updateDialog(() => selected = v)),
                currencyOption('SOS', 'Somali Shilling (Sh.So.)', selected,
                    (v) => updateDialog(() => selected = v)),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() => currency = selected);
                  Navigator.pop(dialogContext);
                  showMessage('Currency updated successfully');
                },
                child: const Text('Save Currency'),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget currencyOption(
    String value,
    String title,
    String selected,
    ValueChanged<String> onChanged,
  ) {
    return RadioListTile<String>(
      title: Text(title),
      value: value,
      groupValue: selected,
      onChanged: (v) {
        if (v != null) onChanged(v);
      },
    );
  }

  // ================= HELPERS =================

  Widget emptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.inbox_outlined,
              size: 60, color: Colors.grey),
          const SizedBox(height: 12),
          Text(message,
              style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  // ================= LOGOUT =================

  void logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const WelcomeScreen()),
      (route) => false,
    );
  }
}


// =====================================================
//  CUSTOMER SECTION  (faylkan gooni ah - admin lama taaban)
// =====================================================

// ================= MODELS =================

class CartItem {
  final Book book;
  final String format; // Physical / PDF
  int qty;

  CartItem({required this.book, required this.format, required this.qty});

  double get total => book.price * qty;
}

class OrderItem {
  final String title;
  final String format;
  final String pdfFile;
  final int qty;
  final double price;

  OrderItem({
    required this.title,
    required this.format,
    required this.pdfFile,
    required this.qty,
    required this.price,
  });
}

class CustomerOrder {
  final String id;
  final String customerEmail;
  final String customerName;
  final List<OrderItem> items;
  final double total;
  final String payment;
  final String phone;
  final String address;
  final DateTime date;
  String status;

  CustomerOrder({
    required this.id,
    required this.customerEmail,
    required this.customerName,
    required this.items,
    required this.total,
    required this.payment,
    required this.phone,
    required this.address,
    required this.date,
    this.status = 'Pending',
  });
}

class CustomerAccount {
  String name;
  String email;
  String phone;
  String password;

  CustomerAccount({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
  });
}

// ================= STORE (xogta customer-ka) =================

class CustomerStore {
  static CustomerAccount? current;

  static final List<CustomerAccount> accounts = [
    CustomerAccount(
      name: 'Demo Customer',
      email: 'customer@booklibrary.com',
      phone: '615000000',
      password: '123456',
    ),
  ];

  static final List<CartItem> cart = [];
  static final List<CustomerOrder> orders = [];

}

String cMoney(double v) => '\$${v.toStringAsFixed(2)}';

// ================= WELCOME (dooro: Customer / Admin) =================

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 420),
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                const Icon(Icons.menu_book, color: navy, size: 75),
                const SizedBox(height: 15),
                const Text('BOOK LIBRARY',
                    style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: navy)),
                const Text('Welcome / Ku soo dhawaaw',
                    style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 35),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const CustomerLogin()),
                    ),
                    icon: const Icon(Icons.person),
                    label: const Text('CUSTOMER LOGIN'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: navy,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AdminLogin()),
                    ),
                    icon: const Icon(Icons.admin_panel_settings),
                    label: const Text('ADMIN LOGIN'),
                    style: OutlinedButton.styleFrom(foregroundColor: navy),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================= CUSTOMER LOGIN / REGISTER =================

class CustomerLogin extends StatefulWidget {
  const CustomerLogin({super.key});

  @override
  State<CustomerLogin> createState() => _CustomerLoginState();
}

class _CustomerLoginState extends State<CustomerLogin> {
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();
  bool isLogin = true;
  bool hidePassword = true;

  void msg(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  void goHome() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const CustomerHome()),
      (route) => false,
    );
  }

  void submit() {
    final e = email.text.trim().toLowerCase();
    final p = password.text;

    if (isLogin) {
      final matches = CustomerStore.accounts
          .where((a) => a.email.toLowerCase() == e && a.password == p);
      if (matches.isEmpty) {
        msg('Incorrect email or password');
        return;
      }
      CustomerStore.current = matches.first;
      CustomerStore.cart.clear();
      goHome();
    } else {
      if (name.text.trim().isEmpty ||
          !e.contains('@') ||
          phone.text.trim().isEmpty ||
          p.length < 6) {
        msg('Fill all fields (password min 6 characters)');
        return;
      }
      if (CustomerStore.accounts.any((a) => a.email.toLowerCase() == e)) {
        msg('This email is already registered');
        return;
      }
      final acc = CustomerAccount(
        name: name.text.trim(),
        email: e,
        phone: phone.text.trim(),
        password: p,
      );
      CustomerStore.accounts.add(acc);
      CustomerStore.current = acc;
      CustomerStore.cart.clear();
      goHome();
    }
  }

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    phone.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 420),
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                const Icon(Icons.local_library, color: navy, size: 65),
                const SizedBox(height: 12),
                Text(isLogin ? 'Customer Login' : 'Create Account',
                    style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: navy)),
                const SizedBox(height: 6),
                Text(isLogin
                    ? 'Sign in to buy and order books.'
                    : 'Register to start buying books.'),
                const SizedBox(height: 24),
                if (!isLogin) ...[
                  TextField(
                    controller: name,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      prefixIcon: Icon(Icons.person_outline),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: phone,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      prefixIcon: Icon(Icons.phone_outlined),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
                TextField(
                  controller: email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: password,
                  obscureText: hidePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(hidePassword
                          ? Icons.visibility_off
                          : Icons.visibility),
                      onPressed: () =>
                          setState(() => hidePassword = !hidePassword),
                    ),
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: navy,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(isLogin ? 'LOGIN' : 'REGISTER'),
                  ),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () => setState(() => isLogin = !isLogin),
                  child: Text(isLogin
                      ? "Don't have an account? Register"
                      : 'Already have an account? Login'),
                ),
                if (isLogin) ...[
                  const SizedBox(height: 6),
                  const Text('Demo Email: customer@booklibrary.com',
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                  const Text('Demo Password: 123456',
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================= CUSTOMER HOME =================

class CustomerHome extends StatefulWidget {
  const CustomerHome({super.key});

  @override
  State<CustomerHome> createState() => _CustomerHomeState();
}

class _CustomerHomeState extends State<CustomerHome> {
  int page = 0;
  String search = '';
  String languageFilter = 'All';
  String categoryFilter = 'All';

  CustomerAccount get me => CustomerStore.current!;
  List<Book> get books => LibraryData.books;
  List<CartItem> get cart => CustomerStore.cart;

  int get cartCount => cart.fold(0, (s, i) => s + i.qty);
  double get cartTotal => cart.fold(0.0, (s, i) => s + i.total);

  List<CustomerOrder> get myOrders => CustomerStore.orders
      .where((o) => o.customerEmail == me.email)
      .toList()
      .reversed
      .toList();

  void msg(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  void logout() {
    CustomerStore.current = null;
    CustomerStore.cart.clear();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const WelcomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    const titles = ['Browse Books', 'My Cart', 'My Orders', 'My Profile'];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[page],
            style: const TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'Cart',
            onPressed: () => setState(() => page = 1),
            icon: Badge(
              isLabelVisible: cartCount > 0,
              label: Text('$cartCount'),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: switch (page) {
        0 => browsePage(),
        1 => cartPage(),
        2 => ordersPage(),
        _ => profilePage(),
      },
      bottomNavigationBar: NavigationBar(
        selectedIndex: page,
        onDestinationSelected: (v) => setState(() => page = v),
        destinations: [
          const NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book),
              label: 'Books'),
          NavigationDestination(
              icon: Badge(
                  isLabelVisible: cartCount > 0,
                  label: Text('$cartCount'),
                  child: const Icon(Icons.shopping_cart_outlined)),
              selectedIcon: const Icon(Icons.shopping_cart),
              label: 'Cart'),
          const NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long),
              label: 'Orders'),
          const NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile'),
        ],
      ),
    );
  }

  // ================= BROWSE =================

  Color coverColor(String title) {
    const colors = [
      Color(0xFF142C4F),
      Color(0xFF315C81),
      Color(0xFF6A4C93),
      Color(0xFF2A9D8F),
      Color(0xFFE76F51),
      Color(0xFF5C677D),
    ];
    return colors[title.length % colors.length];
  }

  Widget browsePage() {
    final categories = [
      'All',
      ...{for (final b in books) b.category}
    ];

    final filtered = books.where((b) {
      final q = search.toLowerCase();
      final matchSearch = b.title.toLowerCase().contains(q) ||
          b.author.toLowerCase().contains(q);
      final matchLang =
          languageFilter == 'All' || b.language == languageFilter;
      final matchCat =
          categoryFilter == 'All' || b.category == categoryFilter;
      return matchSearch && matchLang && matchCat;
    }).toList();

    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          TextField(
            onChanged: (v) => setState(() => search = v),
            decoration: const InputDecoration(
              hintText: 'Search by title or author...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final l in ['All', 'English', 'Somali'])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(l == 'All' ? 'All Languages' : l),
                      selected: languageFilter == l,
                      onSelected: (_) =>
                          setState(() => languageFilter = l),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final c in categories)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(c),
                      selected: categoryFilter == c,
                      onSelected: (_) =>
                          setState(() => categoryFilter = c),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: filtered.isEmpty
                ? emptyState('No books found')
                : GridView.builder(
                    itemCount: filtered.length,
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 210,
                      mainAxisExtent: 285,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemBuilder: (context, i) => bookCard(filtered[i]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget bookCard(Book b) {
    final soldOut = !b.hasPdf && b.stock <= 0;

    return InkWell(
      onTap: () => openBook(b),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              width: double.infinity,
              color: coverColor(b.title),
              child: const Icon(Icons.menu_book,
                  color: Colors.white70, size: 52),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(b.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 13)),
                  const SizedBox(height: 3),
                  Text(b.author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: Colors.grey, fontSize: 11)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(cMoney(b.price),
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: navy,
                              fontSize: 16)),
                      const Spacer(),
                      if (b.hasPhysical)
                        const Icon(Icons.menu_book, size: 16, color: blue),
                      if (b.hasPdf)
                        const Padding(
                          padding: EdgeInsets.only(left: 4),
                          child: Icon(Icons.picture_as_pdf,
                              size: 16, color: Colors.purple),
                        ),
                    ],
                  ),
                  if (soldOut)
                    const Text('Out of stock',
                        style: TextStyle(color: Colors.red, fontSize: 11)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= BOOK DETAILS =================

  void openBook(Book b) {
    String fmt = (b.hasPhysical && b.stock > 0)
        ? 'Physical'
        : (b.hasPdf ? 'PDF' : 'Physical');
    int qty = 1;

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, update) {
          final outOfStock = fmt == 'Physical' && b.stock <= 0;
          final maxQty = fmt == 'PDF' ? 1 : b.stock;

          return AlertDialog(
            title: Text(b.title),
            content: SizedBox(
              width: 400,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 130,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: coverColor(b.title),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.menu_book,
                          color: Colors.white70, size: 64),
                    ),
                    const SizedBox(height: 14),
                    Text('by ${b.author}',
                        style: const TextStyle(color: Colors.grey)),
                    const SizedBox(height: 4),
                    Text('${b.category} • ${b.language}'),
                    const SizedBox(height: 10),
                    Text(cMoney(b.price),
                        style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: navy)),
                    const SizedBox(height: 14),
                    const Text('Choose format',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      children: [
                        if (b.hasPhysical)
                          ChoiceChip(
                            avatar: const Icon(Icons.menu_book, size: 18),
                            label: Text(b.stock > 0
                                ? 'Physical (${b.stock} left)'
                                : 'Physical (sold out)'),
                            selected: fmt == 'Physical',
                            onSelected: (_) => update(() {
                              fmt = 'Physical';
                              qty = 1;
                            }),
                          ),
                        if (b.hasPdf)
                          ChoiceChip(
                            avatar:
                                const Icon(Icons.picture_as_pdf, size: 18),
                            label: const Text('Digital PDF'),
                            selected: fmt == 'PDF',
                            onSelected: (_) => update(() {
                              fmt = 'PDF';
                              qty = 1;
                            }),
                          ),
                      ],
                    ),
                    if (outOfStock)
                      const Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text('This format is out of stock.',
                            style: TextStyle(color: Colors.red)),
                      ),
                    if (!outOfStock && fmt == 'Physical') ...[
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          const Text('Quantity',
                              style:
                                  TextStyle(fontWeight: FontWeight.bold)),
                          const Spacer(),
                          IconButton(
                            onPressed: qty > 1
                                ? () => update(() => qty--)
                                : null,
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Text('$qty',
                              style: const TextStyle(fontSize: 18)),
                          IconButton(
                            onPressed: qty < maxQty
                                ? () => update(() => qty++)
                                : null,
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Close'),
              ),
              ElevatedButton.icon(
                onPressed: outOfStock
                    ? null
                    : () {
                        if (addToCart(b, fmt, qty)) {
                          Navigator.pop(dialogContext);
                        }
                      },
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Add to Cart'),
              ),
            ],
          );
        },
      ),
    );
  }

  bool addToCart(Book b, String fmt, int qty) {
    final existing = cart.where((i) => i.book == b && i.format == fmt);

    if (existing.isNotEmpty) {
      final item = existing.first;
      if (fmt == 'PDF') {
        msg('This PDF is already in your cart');
        return false;
      }
      if (item.qty + qty > b.stock) {
        msg('Only ${b.stock} copies available');
        return false;
      }
      setState(() => item.qty += qty);
    } else {
      setState(() => cart.add(CartItem(book: b, format: fmt, qty: qty)));
    }

    msg('Added to cart');
    return true;
  }

  // ================= CART =================

  Widget cartPage() {
    if (cart.isEmpty) {
      return emptyState('Your cart is empty');
    }

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(14),
            itemCount: cart.length,
            itemBuilder: (context, i) {
              final item = cart[i];
              return Card(
                color: Colors.white,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFEAF0F8),
                    child: Icon(
                      item.format == 'PDF'
                          ? Icons.picture_as_pdf
                          : Icons.menu_book,
                      color: navy,
                    ),
                  ),
                  title: Text(item.book.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style:
                          const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                      '${item.format == 'PDF' ? 'Digital PDF' : 'Physical'} • ${cMoney(item.book.price)}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (item.format == 'Physical') ...[
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline),
                          onPressed: item.qty > 1
                              ? () => setState(() => item.qty--)
                              : null,
                        ),
                        Text('${item.qty}'),
                        IconButton(
                          icon: const Icon(Icons.add_circle_outline),
                          onPressed: item.qty < item.book.stock
                              ? () => setState(() => item.qty++)
                              : null,
                        ),
                      ],
                      IconButton(
                        icon: const Icon(Icons.delete_outline,
                            color: Colors.red),
                        onPressed: () => setState(() => cart.removeAt(i)),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total',
                      style: TextStyle(color: Colors.grey)),
                  Text(cMoney(cartTotal),
                      style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: navy)),
                ],
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: checkout,
                icon: const Icon(Icons.payment),
                label: const Text('Checkout'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: navy,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 14),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ================= CHECKOUT =================

  void checkout() {
    final phone = TextEditingController(text: me.phone);
    final address = TextEditingController();
    final needsAddress = cart.any((i) => i.format == 'Physical');
    String payment = 'EVC Plus';

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, update) {
          return AlertDialog(
            title: const Text('Checkout'),
            content: SizedBox(
              width: 420,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: phone,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        prefixIcon: Icon(Icons.phone_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (needsAddress) ...[
                      TextField(
                        controller: address,
                        decoration: const InputDecoration(
                          labelText: 'Delivery Address',
                          prefixIcon: Icon(Icons.location_on_outlined),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    DropdownButtonFormField<String>(
                      value: payment,
                      decoration: const InputDecoration(
                        labelText: 'Payment Method',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        'EVC Plus',
                        'Zaad',
                        'Sahal',
                        if (needsAddress) 'Cash on Delivery',
                      ]
                          .map((v) =>
                              DropdownMenuItem(value: v, child: Text(v)))
                          .toList(),
                      onChanged: (v) =>
                          update(() => payment = v ?? 'EVC Plus'),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF0F8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Amount',
                              style:
                                  TextStyle(fontWeight: FontWeight.bold)),
                          Text(cMoney(cartTotal),
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: navy)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  if (phone.text.trim().isEmpty ||
                      (needsAddress && address.text.trim().isEmpty)) {
                    msg('Please fill phone and address');
                    return;
                  }

                  // hubi stock-ga markale
                  for (final i in cart) {
                    if (i.format == 'Physical' && i.qty > i.book.stock) {
                      msg('Not enough stock for ${i.book.title}');
                      return;
                    }
                  }

                  final order = CustomerOrder(
                    id: 'ORD-${1001 + CustomerStore.orders.length}',
                    customerEmail: me.email,
                    customerName: me.name,
                    items: cart
                        .map((i) => OrderItem(
                              title: i.book.title,
                              format: i.format,
                              pdfFile: i.book.pdfFile,
                              qty: i.qty,
                              price: i.book.price,
                            ))
                        .toList(),
                    total: cartTotal,
                    payment: payment,
                    phone: phone.text.trim(),
                    address: needsAddress ? address.text.trim() : '-',
                    date: DateTime.now(),
                    status: cart.any((i) => i.format == 'Physical')
                        ? 'Processing'
                        : 'Completed',
                  );

                  setState(() {
                    for (final i in cart) {
                      if (i.format == 'Physical') i.book.stock -= i.qty;

                      // admin wuxuu arkaa iibkan (Sales, Dashboard, Customers)
                      LibraryData.sales.add(Sale(
                        customer: me.name,
                        book: i.book.title,
                        format: i.format,
                        quantity: i.qty,
                        total: i.total,
                        date: order.date,
                        orderId: order.id,
                        payment: payment,
                        phone: order.phone,
                        address: order.address,
                      ));
                    }
                    if (!LibraryData.customers.contains(me.name)) {
                      LibraryData.customers.add(me.name);
                    }
                    CustomerStore.orders.add(order);
                    cart.clear();
                    page = 2;
                  });

                  Navigator.pop(dialogContext);
                  msg('Order ${order.id} placed successfully');
                },
                child: const Text('Place Order'),
              ),
            ],
          );
        },
      ),
    );
  }

  // ================= ORDERS =================

  Widget ordersPage() {
    final orders = myOrders;
    if (orders.isEmpty) return emptyState('No orders yet');

    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: orders.length,
      itemBuilder: (context, i) {
        final o = orders[i];
        return Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(o.id,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    const Spacer(),
                    Chip(
                      label: Text(o.status,
                          style: const TextStyle(fontSize: 12)),
                      backgroundColor: o.status == 'Completed'
                          ? Colors.green.withValues(alpha: 0.15)
                          : Colors.orange.withValues(alpha: 0.15),
                    ),
                  ],
                ),
                Text(o.date.toString().substring(0, 16),
                    style:
                        const TextStyle(color: Colors.grey, fontSize: 12)),
                const Divider(height: 20),
                ...o.items.map((it) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Icon(
                            it.format == 'PDF'
                                ? Icons.picture_as_pdf
                                : Icons.menu_book,
                            size: 18,
                            color: navy,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                                '${it.title}  x${it.qty}',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis),
                          ),
                          if (it.format == 'PDF')
                            TextButton.icon(
                              onPressed: () =>
                                  msg('Downloading ${it.pdfFile} ...'),
                              icon: const Icon(Icons.download, size: 18),
                              label: const Text('Download'),
                            ),
                        ],
                      ),
                    )),
                const Divider(height: 20),
                Row(
                  children: [
                    Text('Paid via ${o.payment}',
                        style: const TextStyle(color: Colors.grey)),
                    const Spacer(),
                    Text(cMoney(o.total),
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                            fontSize: 16)),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ================= PROFILE =================

  Widget profilePage() {
    final spent = myOrders.fold(0.0, (s, o) => s + o.total);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Center(
          child: CircleAvatar(
            radius: 45,
            backgroundColor: Color(0xFFE8EEF7),
            child: Icon(Icons.person, size: 50, color: navy),
          ),
        ),
        const SizedBox(height: 14),
        Center(
          child: Text(me.name,
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: navy)),
        ),
        const SizedBox(height: 20),
        Card(
          color: Colors.white,
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.email, color: blue),
                title: const Text('Email'),
                subtitle: Text(me.email),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.phone, color: blue),
                title: const Text('Phone'),
                subtitle: Text(me.phone),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.receipt_long, color: blue),
                title: const Text('Total Orders'),
                trailing: Text('${myOrders.length}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.payments, color: blue),
                title: const Text('Total Spent'),
                trailing: Text(cMoney(spent),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        SizedBox(
          height: 48,
          child: OutlinedButton.icon(
            onPressed: logout,
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
            style: OutlinedButton.styleFrom(foregroundColor: blue),
          ),
        ),
      ],
    );
  }

  // ================= HELPERS =================

  Widget emptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.inbox_outlined, size: 60, color: Colors.grey),
          const SizedBox(height: 12),
          Text(message, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}