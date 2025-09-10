import 'package:flutter/material.dart';

class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  _CustomAppBarState createState() => _CustomAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _CustomAppBarState extends State<CustomAppBar> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      leading: const Padding(
        padding: EdgeInsets.all(12),
        child: Text(
          'M',
          style: TextStyle(
            color: Color(0xFFFF3F6C),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      title: _isSearching ? _buildSearchField() : _buildLogo(),
      actions: [
        if (!_isSearching)
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF282C3F)),
            onPressed: () {
              setState(() {
                _isSearching = true;
              });
            },
          ),
        IconButton(
          icon: const Icon(Icons.favorite_border, color: Color(0xFF282C3F)),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.shopping_bag_outlined, color: Color(0xFF282C3F)),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.person_outline, color: Color(0xFF282C3F)),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildLogo() {
    return const Text(
      'Myntra',
      style: TextStyle(
        color: Color(0xFFFF3F6C),
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      autofocus: true,
      decoration: InputDecoration(
        hintText: 'Search for brands & products',
        border: InputBorder.none,
        hintStyle: TextStyle(color: Colors.grey[600]),
        suffixIcon: IconButton(
          icon: Icon(Icons.clear, color: Colors.grey[600]),
          onPressed: () {
            setState(() {
              _isSearching = false;
              _searchController.clear();
            });
          },
        ),
      ),
      style: const TextStyle(color: Color(0xFF282C3F), fontSize: 16),
    );
  }
}
