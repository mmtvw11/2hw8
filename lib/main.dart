import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  DateTime? selectedDate; 

  void updateDate(DateTime date) {
    setState(() {
      selectedDate = date;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainView(
        selectedDate: selectedDate,
        onDateSelected: updateDate,
      ),
    );
  }
}

class MainView extends StatelessWidget {
  final DateTime? selectedDate;
  final Function(DateTime) onDateSelected;

  const MainView({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Главный экран")),
      drawer: NavigationDrawerWidget(
        onDateSelected: onDateSelected,
      ),
      body: Center(
        child: selectedDate == null
            ? const Text(
                "Дата не выбрана",
                style: TextStyle(fontSize: 20),
              )
            : Text(
                "Вы выбрали:\n${selectedDate!.day}.${selectedDate!.month}.${selectedDate!.year}",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22),
              ),
      ),
    );
  }
}

class NavigationDrawerWidget extends StatelessWidget {
  final Function(DateTime) onDateSelected;

  const NavigationDrawerWidget({
    super.key,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              "Меню",
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.calendar_month),
            title: const Text("Выбрать дату"),
            onTap: () async {

              DateTime? pickedDate = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
              );

              if (pickedDate != null) {
                onDateSelected(pickedDate);
              }

              Navigator.pop(context); 
            },
          ),
        ],
      ),
    );
  }
}