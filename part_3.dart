import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lifting State Up - Task 2',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(title: const Text('State Lift Up')),
        body: const Center(
          // Parent Widget manages the state
          child: NameManager(),
        ),
      ),
    );
  }
}

// Parent Widget (Stateful)

class NameManager extends StatefulWidget {
  const NameManager({super.key});

  @override
  State<NameManager> createState() => _NameManagerState();
}

class _NameManagerState extends State<NameManager> {
  // State held by the parent
  String _name = 'Guest';
  
  
  final TextEditingController _controller = TextEditingController();

  void _updateName() {
    setState(() {
     
      _name = _controller.text.isEmpty ? 'Guest' : _controller.text;
    });
    
    FocusScope.of(context).unfocus(); 
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          
          Greeting(name: _name),
          const SizedBox(height: 20),

          
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Enter a name',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (_) => _updateName(), 
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: _updateName,
            child: const Text('Update Greeting'),
          ),
        ],
      ),
    );
  }
}

//Task 2
class Greeting extends StatelessWidget {
  final String name;

  const Greeting({
    required this.name,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    
    return Text(
      'Hello, $name!',
      style: Theme.of(context).textTheme.headlineMedium,
      textAlign: TextAlign.center,
    );
  }
}