import 'package:flutter/material.dart';
import 'dart:math' as math;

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
      title: 'Book Library Admin',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: blue,
        scaffoldBackgroundColor: background,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: navy,
        ),
      ),
      home: const AdminLogin(),
    );
  }
}

// ================= LOGIN PAGE =================

class AdminLogin extends StatefulWidget {
  const AdminLogin({super.key});

  @override
  State<AdminLogin> createState() => _AdminLoginState();
}

class _AdminLoginState extends State<AdminLogin> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool hidePassword = true;

  void login() {
    if (emailController.text.trim() == 'admin@booklibrary.com' &&
        passwordController.text == '123456') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const AdminPanel(),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Incorrect email or password'),
        ),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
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
                Container(
                  height: 85,
                  width: 85,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF0F8),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Icon(
                    Icons.menu_book_rounded,
                    color: navy,
                    size: 50,
                  ),
                ),
                const SizedBox(height: 20),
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
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 35),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Admin Login',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Sign in to manage your bookstore.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                const SizedBox(height: 25),
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Admin Email',
                    prefixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(
                        hidePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          hidePassword = !hidePassword;
                        });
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
                    child: const Text(
                      'LOGIN TO DASHBOARD',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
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

// ================= BOOK MODEL =================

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

// ================= SALE MODEL =================

class Sale {
  String customer;
  String book;
  String format;
  int quantity;
  double total;
  DateTime date;

  Sale({
    required this.customer,
    required this.book,
    required this.format,
    required this.quantity,
    required this.total,
    required this.date,
  });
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
  String storeName = 'Book Library';
  String currency = 'USD';
  List<String> availableLanguages = ['English', 'Somali'];

  final List<Book> books = [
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

  final List<Sale> sales = [];
  final List<String> customers = [];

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
          const Text(
            'BOOK LIBRARY',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'ADMIN PANEL',
            style: TextStyle(color: Colors.white60, fontSize: 11),
          ),
          const SizedBox(height: 35),
          Expanded(
            child: ListView.builder(
              itemCount: menu.length,
              itemBuilder: (context, index) {
                final item = menu[index];
                final active = selectedPage == index;

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  child: ListTile(
                    selected: active,
                    selectedTileColor:
                        Colors.white.withValues(alpha: 0.15),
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
            title: const Text(
              'Logout',
              style: TextStyle(color: Colors.white70),
            ),
            onTap: logout,
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }

  // ================= MOBILE NAVIGATION =================

  Widget mobileNavigation() {
    final index = selectedPage > 4 ? 0 : selectedPage;

    return NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (value) {
        setState(() => selectedPage = value);
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.dashboard), label: 'Home'),
        NavigationDestination(
          icon: Icon(Icons.menu_book), label: 'Books'),
        NavigationDestination(
          icon: Icon(Icons.shopping_cart), label: 'Sales'),
        NavigationDestination(
          icon: Icon(Icons.people), label: 'Customers'),
        NavigationDestination(
          icon: Icon(Icons.inventory), label: 'Stock'),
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
          const Icon(Icons.notifications_none, color: navy),
          const SizedBox(width: 15),
          const CircleAvatar(
            backgroundColor: Color(0xFFE8EEF7),
            child: Icon(Icons.person, color: navy),
          ),
          const SizedBox(width: 8),
          const Text(
            'Admin',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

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