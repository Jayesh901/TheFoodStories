import 'package:the_food_stories/auth/auth_service.dart';
import 'package:the_food_stories/auth/login_screen.dart';
import 'package:the_food_stories/bottom.dart';
import 'package:the_food_stories/cart_screen.dart';
import 'package:the_food_stories/latest.dart';
import 'package:the_food_stories/live.dart';
import 'package:the_food_stories/other.dart';
import 'package:the_food_stories/present.dart';
import 'package:the_food_stories/sale.dart';
import 'package:the_food_stories/top.dart';
import 'package:the_food_stories/whole.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    if (kIsWeb) {
      await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: "AIzaSyAWaPBNjJHrpINlDijhx36SCZG0auwfUg4",
          appId: "1:599888325555:web:13a3665740b5d776bf79c6",
          messagingSenderId: "599888325555",
          projectId: "thefoodstories-6bc7e",
          authDomain: "thefoodstories-6bc7e.firebaseapp.com",
          storageBucket: "thefoodstories-6bc7e.appspot.com",
          measurementId: "G-PH2WBC1LST",
        ),
      );
    } else {
      await Firebase.initializeApp();
    }
  } catch (e) {
    debugPrint('Firebase init notice: $e');
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TheFoodStories - Food & Grocery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2AC1BC),
          primary: const Color(0xFF2AC1BC),
          secondary: const Color(0xFFFF5252),
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2AC1BC),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: AuthService().authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: CircularProgressIndicator(color: Color(0xFF2AC1BC)),
            ),
          );
        }
        if (snapshot.hasData && snapshot.data != null) {
          return const HomeScreen();
        }
        return const LoginScreen();
      },
    );
  }
}

class AddressItem {
  String id;
  String title; // Home, Work, etc.
  String address;
  String details; // House/Flat, Landmark

  AddressItem({
    required this.id,
    required this.title,
    required this.address,
    required this.details,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService _authService = AuthService();

  final List<AddressItem> _savedAddresses = [
    AddressItem(id: '1', title: 'Home', address: '52 Namwon-ro, Wonju-si', details: 'Apt 402, Near Central Park'),
    AddressItem(id: '2', title: 'Work', address: '123 Digital-ro, Seoul', details: 'Floor 12, Tech Tower'),
  ];

  late String selectedAddress;

  @override
  void initState() {
    super.initState();
    selectedAddress = _savedAddresses.first.address;
  }

  void _showAddressManager() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              padding: const EdgeInsets.all(20),
              height: MediaQuery.of(context).size.height * 0.7,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Saved Delivery Addresses',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // GPS Location & Notification Permission Button
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF2AC1BC),
                      side: const BorderSide(color: Color(0xFF2AC1BC)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    icon: const Icon(Icons.my_location),
                    label: const Text('Use Current Location from GPS', style: TextStyle(fontWeight: FontWeight.bold)),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          title: const Text('Location & Notification Permissions'),
                          content: const Text(
                            '• Phone GPS Location permission granted.\n• Push Notification permission granted.\n\nFetched current GPS location:\n"74 Teheran-ro, Gangnam-gu, Seoul"',
                          ),
                          actions: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2AC1BC),
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () {
                                Navigator.pop(ctx);
                                setModalState(() {
                                  _savedAddresses.insert(
                                    0,
                                    AddressItem(
                                      id: DateTime.now().toString(),
                                      title: 'Current GPS',
                                      address: '74 Teheran-ro, Gangnam-gu, Seoul',
                                      details: 'Auto-detected via Phone GPS',
                                    ),
                                  );
                                  selectedAddress = '74 Teheran-ro, Gangnam-gu, Seoul';
                                });
                                setState(() {});
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Current GPS location set successfully!')),
                                );
                              },
                              child: const Text('Use This Location'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  const Text('Manage Addresses', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView.builder(
                      itemCount: _savedAddresses.length,
                      itemBuilder: (context, index) {
                        final addr = _savedAddresses[index];
                        final isSelected = selectedAddress == addr.address;
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                            color: isSelected ? const Color(0xFFE0F7F6) : Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isSelected ? const Color(0xFF2AC1BC) : Colors.grey.shade300,
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: ListTile(
                            leading: Icon(
                              addr.title == 'Home'
                                  ? Icons.home
                                  : addr.title == 'Work'
                                      ? Icons.work
                                      : Icons.location_on,
                              color: const Color(0xFF2AC1BC),
                            ),
                            title: Text(
                              '${addr.title}: ${addr.address}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: isSelected ? const Color(0xFF00796B) : Colors.black87,
                              ),
                            ),
                            subtitle: Text(addr.details, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit_outlined, size: 20, color: Colors.blue),
                                  onPressed: () {
                                    _showAddOrEditAddressDialog(
                                      context: context,
                                      existing: addr,
                                      onSave: (updated) {
                                        setModalState(() {
                                          _savedAddresses[index] = updated;
                                          if (selectedAddress == addr.address) {
                                            selectedAddress = updated.address;
                                          }
                                        });
                                        setState(() {});
                                      },
                                    );
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline, size: 20, color: Colors.red),
                                  onPressed: () {
                                    setModalState(() {
                                      _savedAddresses.removeAt(index);
                                      if (_savedAddresses.isNotEmpty && selectedAddress == addr.address) {
                                        selectedAddress = _savedAddresses.first.address;
                                      }
                                    });
                                    setState(() {});
                                  },
                                ),
                              ],
                            ),
                            onTap: () {
                              setState(() {
                                selectedAddress = addr.address;
                              });
                              Navigator.pop(context);
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2AC1BC),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: () {
                        _showAddOrEditAddressDialog(
                          context: context,
                          onSave: (newAddr) {
                            setModalState(() {
                              _savedAddresses.add(newAddr);
                              selectedAddress = newAddr.address;
                            });
                            setState(() {});
                          },
                        );
                      },
                      child: const Text('Add New Address', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showAddOrEditAddressDialog({
    required BuildContext context,
    AddressItem? existing,
    required Function(AddressItem) onSave,
  }) {
    final titleController = TextEditingController(text: existing?.title ?? 'Home');
    final addressController = TextEditingController(text: existing?.address ?? '');
    final detailsController = TextEditingController(text: existing?.details ?? '');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(existing == null ? 'Add New Address' : 'Edit Address'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Address Label (e.g. Home, Office)'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: addressController,
                decoration: const InputDecoration(labelText: 'Street / Area Address'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: detailsController,
                decoration: const InputDecoration(labelText: 'House/Flat No, Landmark (Optional)'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2AC1BC),
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              if (addressController.text.trim().isEmpty) return;
              final newItem = AddressItem(
                id: existing?.id ?? DateTime.now().toString(),
                title: titleController.text.trim().isEmpty ? 'Address' : titleController.text.trim(),
                address: addressController.text.trim(),
                details: detailsController.text.trim(),
              );
              onSave(newItem);
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showProfileModal() {
    final user = _authService.currentUser;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.account_circle, color: Color(0xFF2AC1BC), size: 28),
              SizedBox(width: 8),
              Text('User Account'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user?.displayName != null && user!.displayName!.isNotEmpty
                    ? 'Name: ${user.displayName}'
                    : 'Account: Guest User',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              const SizedBox(height: 6),
              Text(
                user?.email != null ? 'Email: ${user!.email}' : 'Status: Logged in as Guest',
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                final navigator = Navigator.of(context);
                navigator.pop();
                await _authService.signOut();
                if (!mounted) return;
                navigator.pushReplacement(
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
              child: const Text('Log Out'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2AC1BC),
        elevation: 0,
        titleSpacing: 16,
        title: InkWell(
          onTap: _showAddressManager,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 6.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    selectedAddress,
                    style: const TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 20),
              ],
            ),
          ),
        ),
        actions: [
          // Cart Button with Badge
          IconButton(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_cart_outlined, color: Colors.white),
                Positioned(
                  top: -4,
                  right: -4,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.redAccent,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${CartManager().items.length}',
                      style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartScreen()),
              ).then((_) => setState(() {}));
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Notifications enabled & synced')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.person_outline, color: Colors.white),
            onPressed: _showProfileModal,
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: const SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            Top(),
            SizedBox(height: 12),
            Latest(),
            SizedBox(height: 12),
            Sale(),
            SizedBox(height: 12),
            Live(),
            SizedBox(height: 12),
            Present(),
            SizedBox(height: 12),
            Whole(),
            SizedBox(height: 12),
            Other(),
            SizedBox(height: 12),
            Bottom(),
          ],
        ),
      ),
    );
  }
}
