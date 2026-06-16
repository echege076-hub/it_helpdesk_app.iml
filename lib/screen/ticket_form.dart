import 'package:flutter/material.dart';
import '  login_screen.dart';
import 'data_helper.dart';


class TicketForm extends StatefulWidget {
  const TicketForm({super.key});

  @override
  State<TicketForm> createState() => _TicketFormState();
}

class _TicketFormState extends State<TicketForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _issueController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  String? _selectedCategory;
  String? _selectedPriority;
  final List<String> _categories = ['Hardware', 'Software', 'Network'];
  final List<String> _priorities = ['Low', 'Medium', 'High'];
  void _logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Submit IT Ticket'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Column(
                children: <Widget>[
                  TextFormField(controller: _issueController, decoration: const InputDecoration(labelText: 'Issue')),

                  // PASTE DROPDOWNS HERE:
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(labelText: 'Category'),
                    value: _selectedCategory,
                    items: _categories.map((cat) => DropdownMenuItem(value: cat, child: Text(cat))).toList(),
                    onChanged: (val) => setState(() => _selectedCategory = val),
                  ),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(labelText: 'Priority'),
                    value: _selectedPriority,
                    items: _priorities.map((prio) => DropdownMenuItem(value: prio, child: Text(prio))).toList(),
                    onChanged: (val) => setState(() => _selectedPriority = val),
                  ),

                  TextFormField(controller: _descriptionController, decoration: const InputDecoration(labelText: 'Description')),
                  // ... rest of your code
                ],
              ),
              TextFormField(
                controller: _issueController,
                decoration: const InputDecoration(labelText: 'Issue'),
                validator: (value) => value!.isEmpty ? 'Enter issue' : null,
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                validator: (value) => value!.isEmpty ? 'Enter description' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Add your database logic here
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Processing Data')),
                    );
                  }
                },
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}