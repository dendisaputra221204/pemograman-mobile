import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'list_screen.dart';
import 'profile_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const ListScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // Membuat body memanjang di bawah Navigation Bar yang transparan
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20), // Memberikan jarak agar melayang
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30), // Membuat pojok sangat melengkung
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 25,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              backgroundColor: Colors.white,
              selectedItemColor: Colors.blueAccent,
              unselectedItemColor: Colors.blueGrey.withOpacity(0.5),
              showSelectedLabels: true,
              showUnselectedLabels: false, // Menghilangkan label yang tidak dipilih agar lebih estetik
              type: BottomNavigationBarType.fixed,
              elevation: 0,
              items: [
                BottomNavigationBarItem(
                  icon: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: EdgeInsets.all(_currentIndex == 0 ? 8 : 0),
                    decoration: BoxDecoration(
                      color: _currentIndex == 0 ? Colors.blue.withOpacity(0.1) : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(_currentIndex == 0 ? Icons.home_rounded : Icons.home_outlined),
                  ),
                  label: 'Beranda',
                ),
                BottomNavigationBarItem(
                  icon: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: EdgeInsets.all(_currentIndex == 1 ? 8 : 0),
                    decoration: BoxDecoration(
                      color: _currentIndex == 1 ? Colors.blue.withOpacity(0.1) : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(_currentIndex == 1 ? Icons.explore_rounded : Icons.explore_outlined),
                  ),
                  label: 'Kelola',
                ),
                BottomNavigationBarItem(
                  icon: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: EdgeInsets.all(_currentIndex == 2 ? 8 : 0),
                    decoration: BoxDecoration(
                      color: _currentIndex == 2 ? Colors.blue.withOpacity(0.1) : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(_currentIndex == 2 ? Icons.person_rounded : Icons.person_outline_rounded),
                  ),
                  label: 'Profil',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}