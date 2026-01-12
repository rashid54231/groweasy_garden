import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CareTaskCreateScreen extends StatefulWidget {
  const CareTaskCreateScreen({super.key});

  @override
  State<CareTaskCreateScreen> createState() => _CareTaskCreateScreenState();
}

class _CareTaskCreateScreenState extends State<CareTaskCreateScreen> {
  final _formKey = GlobalKey<FormState>();

  final taskNameController = TextEditingController();
  final frequencyController = TextEditingController();
  final notesController = TextEditingController();

  bool loading = false;

  Future<void> saveTask() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => loading = true);

    try {
      final supabase = Supabase.instance.client;

      await supabase.from('care_tasks').insert({
        'task_name': taskNameController.text.trim(),
        'frequency': frequencyController.text.trim(),
        'notes': notesController.text.trim(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Care Task Saved ✅")),
      );

      taskNameController.clear();
      frequencyController.clear();
      notesController.clear();
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Care Task"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              /// Task Name
              TextFormField(
                controller: taskNameController,
                decoration: const InputDecoration(
                  labelText: "Task Name",
                  hintText: "Watering / Pruning / Fertilizing",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                v!.isEmpty ? "Task name required" : null,
              ),
              const SizedBox(height: 16),

              /// Frequency
              TextFormField(
                controller: frequencyController,
                decoration: const InputDecoration(
                  labelText: "Frequency",
                  hintText: "Daily / Weekly / Monthly",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                v!.isEmpty ? "Frequency required" : null,
              ),
              const SizedBox(height: 16),

              /// Notes
              TextFormField(
                controller: notesController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Notes",
                  hintText: "Extra care instructions",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30),

              /// Save Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: loading ? null : saveTask,
                  child: loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Save Task"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
