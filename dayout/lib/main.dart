import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dayout/mapWidget.dart';
import 'package:dayout/routeList.dart';
import 'package:dayout/app_theme.dart';
import 'package:dayout/login_popup.dart';
import 'package:dayout/create_route_form.dart'; // TODO: update path/name if different

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: buildAppTheme(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 1. Create a GlobalKey to link RouteList and MapWidget
  final GlobalKey _mapKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      LoginPopup.show(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DayOut'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: AppColors.appBarGradient,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: 'Profile',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 35,
            child: MapWidget(
              key: _mapKey, // 2. Pass the key to the MapWidget
              widthFraction: 1.0,
              heightFraction: 1.0,
            ),
          ),
          Expanded(
            flex: 65,
            child: RouteList(
              mapWidgetKey: _mapKey, // 3. Pass the SAME key to the RouteList
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CreateRouteForm()),
          );
        },
        backgroundColor: AppColors.red,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.add_location_alt_outlined),
        label: Text(
          'Add Route',
          style: GoogleFonts.fredoka(
            fontWeight: FontWeight.w600,
            fontSize: 15,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}

// ==========================================
// PLACEHOLDER PAGES
// ==========================================

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // DefaultTabController manages the state for the TabBar and TabBarView
    return DefaultTabController(
      length: 2, // "Your Routes" and "Saved Routes"
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Profile'),
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              // Using the gradient defined in app_theme.dart
              gradient: AppColors.appBarGradient,
            ),
          ),
        ),
        body: Column(
          children: [
            const SizedBox(height: 40),
            
            // Profile Picture
            const CircleAvatar(
              radius: 56,
              // Fallback background color using the theme's blue tint
              backgroundColor: Color.fromARGB(255, 79, 118, 148),
              // A placeholder image - replace with your actual user image logic
              backgroundImage: NetworkImage('https://via.placeholder.com/150'), 
            ),
            const SizedBox(height: 16),
            
            // Username
            Text(
              'Username123', // Replace with dynamic username variable
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.ink,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 32),
            
            // Tab Section Underneath
            const TabBar(
              // Styling tabs with the Yelp-inspired red and neutrals from app_theme
              labelColor: AppColors.red,
              unselectedLabelColor: AppColors.inkSoft,
              indicatorColor: AppColors.red,
              indicatorWeight: 3.0,
              tabs: [
                Tab(text: 'Your Routes'),
                Tab(text: 'Saved Routes'),
              ],
            ),
            
            // Tab Views (The content for each tab)
            const Expanded(
              child: TabBarView(
                children: [
                  // Tab 1 Content
                  Center(
                    child: Text(
                      'Your Routes will appear here.',
                      style: TextStyle(color: AppColors.inkSoft),
                    ),
                  ),
                  // Tab 2 Content
                  Center(
                    child: Text(
                      'Saved Routes will appear here.',
                      style: TextStyle(color: AppColors.inkSoft),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = false;
  bool _favoriteNotificationsEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: AppColors.appBarGradient,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          // --- Notifications Section ---
          Text(
            'Notifications',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          
          SwitchListTile(
            title: const Text('enable notifications'),
            value: _notificationsEnabled,
            activeColor: AppColors.red,
            contentPadding: EdgeInsets.zero,
            onChanged: (bool value) {
              setState(() {
                _notificationsEnabled = value;
                // Automatically disable the sub-setting if main notifications are turned off
                if (!value) {
                  _favoriteNotificationsEnabled = false;
                }
              });
            },
          ),
          
          // Tabbed-in sub-toggle
          Padding(
            padding: const EdgeInsets.only(left: 32.0),
            child: SwitchListTile(
              title: const Text('enable notifications for your route being favorited'),
              value: _favoriteNotificationsEnabled,
              activeColor: AppColors.red,
              contentPadding: EdgeInsets.zero,
              // Only allow changing this if main notifications are enabled
              onChanged: _notificationsEnabled
                  ? (bool value) {
                      setState(() {
                        _favoriteNotificationsEnabled = value;
                      });
                    }
                  : null, 
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Little separating line
          const Divider(
            color: AppColors.divider,
            thickness: 1.5,
          ),
          
          const SizedBox(height: 24),

          // --- Other Settings Section ---
          Text(
            'Other Settings',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          
          ElevatedButton(
            onPressed: () {
              // Add delete logic here
            },
            child: const Text('delete all created routes'),
          ),
          const SizedBox(height: 16),
          
          ElevatedButton(
            onPressed: () {
              // Add delete logic here
            },
            child: const Text('delete all user data'),
          ),
          const SizedBox(height: 16),
          
          ElevatedButton(
            onPressed: () {
              // Add log out logic here
            },
            child: const Text('log out'),
          ),
        ],
      ),
    );
  }
}