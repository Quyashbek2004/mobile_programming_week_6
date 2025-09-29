import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter State Tasks',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const StateTasksScreen(),
    );
  }
}

class StateTasksScreen extends StatelessWidget {
  const StateTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter State Practice'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const <Widget>[
            // --- Task 2:
            Text('Task 2: ProductCard (Stateless)', style: TextStyle(fontWeight: FontWeight.bold)),
            ProductCard(productName: 'Flutter Mug', price: 19.99),
            SizedBox(height: 20),

            // --- Task 3 & 4:
            Text('Task 3 & 4: Interactive LikeButton (Stateful)', style: TextStyle(fontWeight: FontWeight.bold)),
            LikeButton(),
            SizedBox(height: 20),

            // --- Task 5:
            Text('Task 5: User Input Tracker (Stateful)', style: TextStyle(fontWeight: FontWeight.bold)),
            UserInputTracker(),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}


//                       Task 2 (Easy)

class ProductCard extends StatelessWidget {
  final String productName;
  final double price;

  const ProductCard({
    required this.productName,
    required this.price,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: ListTile(
        leading: const Icon(Icons.shopping_bag_outlined, color: Colors.blue),
        title: Text(
          productName,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          'Price: \$${price.toStringAsFixed(2)}',
          style: const TextStyle(color: Colors.green),
        ),
      ),
    );
  }
}


/// Task 3
/// Task 4 

class LikeButton extends StatefulWidget {
  const LikeButton({super.key});

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  // Task 3: State variable initialized to false
  bool _isLiked = false;

  // Task 4: Method to toggle the state
  void _toggleLike() {
    // setState notifies Flutter to rebuild the widget with the new data
    setState(() {
      _isLiked = !_isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      iconSize: 40,
      // Task 3: Icon changes based on the state
      icon: Icon(
        _isLiked ? Icons.favorite : Icons.favorite_border,
        color: _isLiked ? Colors.red : Colors.grey,
      ),
      // Task 4: onTap calls the state-changing function
      onPressed: _toggleLike,
    );
  }
}


// Task 5 
class UserInputTracker extends StatefulWidget {
  const UserInputTracker({super.key});

  @override
  State<UserInputTracker> createState() => _UserInputTrackerState();
}

class _UserInputTrackerState extends State<UserInputTracker> {
 
  String _userName = '';

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
           
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Enter Your Name',
                border: OutlineInputBorder(),
              ),
              
              onChanged: (newValue) {
                
                setState(() {
                  _userName = newValue;
                });
              },
            ),
            const SizedBox(height: 15),
            
            
            Text(
              _userName.isEmpty
                  ? 'Start typing to see the result...'
                  : 'Hello, $_userName! Your input is tracked.',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}