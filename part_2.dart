import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'setState Tasks',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SetStateTasksScreen(),
    );
  }
}


class SetStateTasksScreen extends StatefulWidget {
  const SetStateTasksScreen({super.key});

  @override
  State<SetStateTasksScreen> createState() => _SetStateTasksScreenState();
}

class _SetStateTasksScreenState extends State<SetStateTasksScreen> {
  // Task 2 
  int _counter = 0;

  //Task 3 
  bool _isVisible = true;

  //Task 4 
  final List<String> _items = ['Initial Item 1', 'Initial Item 2'];
  final TextEditingController _textController = TextEditingController();

  // Task 5
  Color _boxColor = Colors.grey;

  // 
  //Task 2 Methods:
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      
      if (_counter > 0) {
        _counter--;
      }
    });
  }

  
  //Task 3 Method: -
  void _toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  
  //Task 4 
  void _addItem() {
    final newItem = _textController.text.trim();
    if (newItem.isNotEmpty) {
      setState(() {
        _items.add(newItem);
        _textController.clear(); 
      });
    }
  }

  
  //Task 5
  void _changeColor(Color newColor) {
    setState(() {
      _boxColor = newColor;
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('State Management Tasks')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            
            // Task 2
            const Text('Task 2: Counter (Increment/Decrement)', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(
              'Count: $_counter',
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _decrementCounter,
                  icon: const Icon(Icons.remove),
                  label: const Text('Decrement'),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: _incrementCounter,
                  icon: const Icon(Icons.add),
                  label: const Text('Increment'),
                ),
              ],
            ),
            const Divider(height: 30),

            
            // Task 3:
            const Text('Task 3: Visibility Toggle', style: TextStyle(fontWeight: FontWeight.bold)),
            if (_isVisible)
              const Text('I am visible!', style: TextStyle(color: Colors.purple, fontSize: 18))
            else
              const Text('I am hidden!', style: TextStyle(color: Colors.grey, fontSize: 18)),
            
            ElevatedButton(
              onPressed: _toggleVisibility,
              child: Text(_isVisible ? 'Hide Text' : 'Show Text'),
            ),
            const Divider(height: 30),

            
            // Task 4:
            const Text('Task 4: List Item Adder', style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: const InputDecoration(hintText: 'New item text'),
                  ),
                ),
                ElevatedButton(
                  onPressed: _addItem,
                  child: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            
            
            SizedBox(
              height: 150, 
              child: ListView.builder(
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Text('${index + 1}.'),
                    title: Text(_items[index]),
                  );
                },
              ),
            ),
            const Divider(height: 30),

            
            // Task 5: Color 
            const Text('Task 5: Color Box Changer', style: TextStyle(fontWeight: FontWeight.bold)),
            Center(
              child: Container(
                width: 200,
                height: 200,
                color: _boxColor, /
                margin: const EdgeInsets.symmetric(vertical: 10),
                alignment: Alignment.center,
                child: const Text('Color Box', style: TextStyle(color: Colors.white)),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => _changeColor(Colors.red),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text('Red', style: TextStyle(color: Colors.white)),
                ),
                ElevatedButton(
                  onPressed: () => _changeColor(Colors.green),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  child: const Text('Green', style: TextStyle(color: Colors.white)),
                ),
                ElevatedButton(
                  onPressed: () => _changeColor(Colors.blue),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text('Blue', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}