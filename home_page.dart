
import 'package:flutter/material.dart';
import '../models/user.dart';
import 'login_page.dart';
import 'movie_page.dart';
import 'todo_page.dart';
class HomePage extends StatefulWidget {

  @override
  State<HomePage> createState() {
    return _HomePageState();
  }

}

class _HomePageState extends State<HomePage> {

  bool _isAuthenticated = false;
  User? _currentUser;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Authentification"),
      ),

      drawer: Drawer(

        child: _isAuthenticated
            ? _buildAuthenticatedDrawer()
            : _buildUnauthenticatedDrawer(),

      ),

      body: _isAuthenticated
          ? const MoviesPage()
          : const TodoPage(),

    );

  }

  // Drawer avant connexion
  Widget _buildUnauthenticatedDrawer() {

    return Column(
      children: [

        DrawerHeader(
          decoration: BoxDecoration(
            color: Colors.indigo,
          ),
          child: Align(
            alignment: Alignment.topLeft,
            child: Text(
              "Menu",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
              ),
            ),
          ),
        ),

        ListTile(
          leading: Icon(Icons.login),
          title: Text("Login"),

          onTap: () {

            Navigator.pop(context);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => LoginPage(

                  onLogin: (user) {

                    setState(() {
                      _isAuthenticated = true;
                      _currentUser = user;
                    });

                  },

                ),
              ),
            );

          },
        ),

      ],
    );

  }

  // Drawer après connexion
  Widget _buildAuthenticatedDrawer() {

    return Column(
      children: [

        UserAccountsDrawerHeader(

          accountName: Text(_currentUser!.name),

          accountEmail: Text(_currentUser!.email),

          currentAccountPicture: CircleAvatar(
            child: Text(_currentUser!.getInitials()),
          ),
          decoration: BoxDecoration(
            color: Colors.indigo,
          ),
        ),

        ListTile(
          leading: Icon(Icons.logout),
          title: Text("Logout"),

          onTap: () {

            setState(() {
              _isAuthenticated = false;
              _currentUser = null;
            });

            Navigator.pop(context);

          },
        ),

      ],
    );

  }

}
