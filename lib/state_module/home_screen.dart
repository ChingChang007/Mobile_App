import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;


import 'counter_logic.dart';
import 'detail_screen.dart';
import 'theme_logic.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  
  Future<String> _readFakeData() {
    return Future.delayed(const Duration(seconds: 2), () {
      return "Some Fake Data";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      drawer: const Drawer(),
      body: _buildBody(),
    );
  }

  AppBar _buildAppBar() {
    bool isDark = context.watch<ThemeLogic>().dark;
    
    return AppBar(
      backgroundColor: Colors.pink,
      foregroundColor: Colors.white,
      title: const Text("Home Scre..."),
      actions: [
        IconButton(
          onPressed: () => context.read<ThemeLogic>().toggleDark(),
          icon: Icon(isDark ? Icons.light_mode : Icons.nightlight_round),
        ),
        IconButton(
          onPressed: () => context.read<CounterLogic>().decrease(),
          icon: const Icon(Icons.remove),
        ),
        IconButton(
          onPressed: () => context.read<CounterLogic>().increase(),
          icon: const Icon(Icons.add),
        ),
        IconButton(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const DetailScreen()),
            );
          },
          icon: const Icon(Icons.settings),
        ),
      ],
    );
  }

  Widget _buildBody() {
    return Center(
      child: FutureBuilder<String>(
        future: _readFakeData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.pink),
            );
          }
          
          if (snapshot.hasError) {
            return Text("Error: ${snapshot.error}");
          }

          return Text(
            snapshot.data ?? "No Data",
            style: const TextStyle(
              fontSize: 18, 
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          );
        },
      ),
    );
  }
}