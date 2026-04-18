// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:userslist/services/user_services.dart';
import '../models/user_model.dart';
import 'user_detail_page.dart';

class UserListPage extends StatefulWidget {
  const UserListPage({super.key});

  @override
  _UserListPageState createState() => _UserListPageState();
}

class _UserListPageState extends State<UserListPage> {
  final TextEditingController _searchController = TextEditingController();
  List<User> _allUsers = [];
  List<User> _visibleUsers = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadallUsers();
  }

  void loadallUsers() async {
    final data = await UserService.fetchUsers();
    setState(() {
      _allUsers = data;
      _visibleUsers = data;
      isLoading = false;
    });
  }

  void search(String query) {
    final results = _allUsers.where((user) {
      return user.name.toLowerCase().contains(query.toLowerCase());
    }).toList();

    setState(() {
      _visibleUsers = results;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: TextField(
                    controller: _searchController,
                    onChanged: search,
                    decoration: const InputDecoration(
                      hintText: 'Search user...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: _visibleUsers.length,
                    itemBuilder: (context, index) {
                      final user = _visibleUsers[index];
                      return ListTile(
                        title: Text(user.name),
                        subtitle: Text(user.email),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => UserDetailPage(user: user),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
