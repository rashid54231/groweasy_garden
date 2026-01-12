import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PlantCreateScreen extends StatefulWidget {
  const PlantCreateScreen({super.key});

  @override
  State<PlantCreateScreen> createState() => _PlantCreateScreenState();
}

class _PlantCreateScreenState extends State<PlantCreateScreen> {
  final _formKey = GlobalKey<FormState>();

  final plantNameController = TextEditingController();
  final plantTypeController = TextEditingController();
  final sunlightController = TextEditingController();

  bool loading = false;

  Future<void> savePlant() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => loading = true);

    try {
      final supabase = Supabase.instance.client;

      await supabase.from('plants').insert({
        'plant_name': plantNameController.text.trim(),
        'plant_type': plantTypeController.text.trim(),
        'sunlight': sunlightController.text.trim(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Plant Saved 🌱")),
      );

      plantNameController.clear();
      plantTypeController.clear();
      sunlightController.clear();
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
        title: const Text("Add Plant"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              /// Plant Name
              TextFormField(
                controller: plantNameController,
                decoration: const InputDecoration(
                  labelText: "Plant Name",
                  hintText: "Rose / Tomato / Mint",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                v!.isEmpty ? "Plant name required" : null,
              ),
              const SizedBox(height: 16),

              /// Plant Type
              TextFormField(
                controller: plantTypeController,
                decoration: const InputDecoration(
                  labelText: "Plant Type",
                  hintText: "Flower / Vegetable / Herb",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                v!.isEmpty ? "Plant type required" : null,
              ),
              const SizedBox(height: 16),

              /// Sunlight
              TextFormField(
                controller: sunlightController,
                decoration: const InputDecoration(
                  labelText: "Sunlight Requirement",
                  hintText: "Full Sun / Partial / Shade",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                v!.isEmpty ? "Sunlight info required" : null,
              ),
              const SizedBox(height: 30),

              /// Save Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: loading ? null : savePlant,
                  child: loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Save Plant"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
