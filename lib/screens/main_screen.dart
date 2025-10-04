import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/user_role.dart';
import '../providers/app_state_provider.dart';
import '../widgets/common_drawer.dart';
import 'ngo/ngo_home_screen.dart';
import 'admin/admin_home_screen.dart';
import 'investor/investor_home_screen.dart';
import 'role_selector_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Consumer<AppStateProvider>(
      builder: (context, appState, child) {
        if (appState.currentRole == null) {
          return const RoleSelectorScreen();
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(_getAppBarTitle(appState.currentRole!)),
            actions: [
              IconButton(
                icon: const Icon(Icons.switch_account),
                onPressed: () {
                  appState.logout();
                },
              ),
            ],
          ),
          drawer: const CommonDrawer(),
          body: _buildBody(appState.currentRole!),
          bottomNavigationBar: _buildBottomNavigationBar(appState.currentRole!),
        );
      },
    );
  }

  String _getAppBarTitle(UserRole role) {
    switch (role) {
      case UserRole.ngo:
        return 'Field Officer Dashboard';
      case UserRole.admin:
        return 'Admin Dashboard';
      case UserRole.investor:
        return 'Investor Dashboard';
    }
  }

  Widget _buildBody(UserRole role) {
    switch (role) {
      case UserRole.ngo:
        return NGOHomeScreen(currentIndex: _currentIndex);
      case UserRole.admin:
        return AdminHomeScreen(currentIndex: _currentIndex);
      case UserRole.investor:
        return InvestorHomeScreen(currentIndex: _currentIndex);
    }
  }

  BottomNavigationBar _buildBottomNavigationBar(UserRole role) {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) => setState(() => _currentIndex = index),
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Theme.of(context).primaryColor,
      items: _getBottomNavItems(role),
    );
  }

  List<BottomNavigationBarItem> _getBottomNavItems(UserRole role) {
    switch (role) {
      case UserRole.ngo:
        return const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: 'New Survey',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.folder),
            label: 'Projects',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'Wallet',
          ),
        ];
      case UserRole.admin:
        return const [
          BottomNavigationBarItem(
            icon: Icon(Icons.pending),
            label: 'Pending',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.folder_open),
            label: 'Projects',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: 'Registry',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics),
            label: 'Reports',
          ),
        ];
      case UserRole.investor:
        return const [
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: 'Projects',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Registry',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.insights),
            label: 'Reports',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'Knowledge',
          ),
        ];
    }
  }
}
