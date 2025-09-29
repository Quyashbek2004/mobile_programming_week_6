import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        // Task 2 & 3: Counter and User Model
        ChangeNotifierProvider(create: (_) => CounterModel()),
        ChangeNotifierProvider(create: (_) => UserModel()),
        // Task 4: Theme Model
        ChangeNotifierProvider(create: (_) => ThemeModel()),
        // Task 5: Todo Model
        ChangeNotifierProvider(create: (_) => TodoListModel()),
      ],
      child: const ThemedAppWrapper(),
    ),
  );
}


// Task 4: Theme Model and App Wrapper

class ThemeModel extends ChangeNotifier {
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}


class ThemedAppWrapper extends StatelessWidget {
  const ThemedAppWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeModel>(
      builder: (context, themeModel, child) {
        return MaterialApp(
          title: 'Provider Tasks',
          
          theme: themeModel.isDarkMode ? ThemeData.dark() : ThemeData.light(),
          home: const ProviderTasksScreen(),
        );
      },
    );
  }
}

// Task 2: User Model
class UserModel extends ChangeNotifier {
  String _username = 'Guest';
  String get username => _username;

  void changeToAdmin() {
    _username = 'Admin';
    notifyListeners();
  }
}


// Task 3: Extended Counter Model

class CounterModel extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }

  // Task 3: Decrement method
  void decrement() {
    if (_count > 0) {
      _count--;
      notifyListeners();
    }
  }

  // Task 3: Reset method
  void reset() {
    _count = 0;
    notifyListeners();
  }
}


// Task 5: Todo List 
class TodoListModel extends ChangeNotifier {
  final List<String> _tasks = ['Buy Groceries', 'Finish Flutter Tasks'];
  List<String> get tasks => _tasks;

  void addTask(String task) {
    if (task.isNotEmpty) {
      _tasks.add(task);
      notifyListeners();
    }
  }

  void removeTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }
}


class ProviderTasksScreen extends StatelessWidget {
  const ProviderTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Provider Tasks')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const <Widget>[
            Divider(),
            Text('Task 2: User Model', style: TextStyle(fontWeight: FontWeight.bold)),
            UserWidget(),
            Divider(),
            Text('Task 3: Extended Counter', style: TextStyle(fontWeight: FontWeight.bold)),
            CounterWidget(),
            Divider(),
            Text('Task 4: Theme Switch', style: TextStyle(fontWeight: FontWeight.bold)),
            ThemeSwitchWidget(),
            Divider(),
            Text('Task 5: Todo List', style: TextStyle(fontWeight: FontWeight.bold)),
            TodoWidget(),
            Divider(),
          ],
        ),
      ),
    );
  }
}


// Task 2 
class UserWidget extends StatelessWidget {
  const UserWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Consumer<UserModel>(
          builder: (context, userModel, child) => Text('Username: ${userModel.username}', style: const TextStyle(fontSize: 16)),
        ),
        ElevatedButton(
          onPressed: () {
            Provider.of<UserModel>(context, listen: false).changeToAdmin();
          },
          child: const Text('Change to Admin'),
        ),
      ],
    );
  }
}


// Task 3 
class CounterWidget extends StatelessWidget {
  const CounterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = Provider.of<CounterModel>(context, listen: false);

    return Column(
      children: [
        Consumer<CounterModel>(
          builder: (context, c, child) => Text('Count: ${c.count}', style: Theme.of(context).textTheme.headlineMedium),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(onPressed: counter.increment, child: const Text('+')),
            ElevatedButton(onPressed: counter.decrement, child: const Text('-')),
            ElevatedButton(onPressed: counter.reset, child: const Text('Reset')),
          ],
        ),
      ],
    );
  }
}


// Task 4 
class ThemeSwitchWidget extends StatelessWidget {
  const ThemeSwitchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Dark Mode:', style: TextStyle(fontSize: 16)),
        Consumer<ThemeModel>(
          builder: (context, themeModel, child) => Switch(
            value: themeModel.isDarkMode,
            onChanged: (value) => themeModel.toggleTheme(),
          ),
        ),
      ],
    );
  }
}


// Task 5 
class TodoWidget extends StatefulWidget {
  const TodoWidget({super.key});

  @override
  State<TodoWidget> createState() => _TodoWidgetState();
}

class _TodoWidgetState extends State<TodoWidget> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final todoModel = Provider.of<TodoListModel>(context);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(hintText: 'New task'),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                todoModel.addTask(_controller.text);
                _controller.clear();
              },
              child: const Text('Add'),
            ),
          ],
        ),
        SizedBox(
          height: 200, 
          child: ListView.builder(
            itemCount: todoModel.tasks.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(todoModel.tasks[index]),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => todoModel.removeTask(index),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}