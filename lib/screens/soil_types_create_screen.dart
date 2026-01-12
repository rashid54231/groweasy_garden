import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SoilTypeCreateScreen extends StatefulWidget {
  const SoilTypeCreateScreen({super.key});

  @override
  State<SoilTypeCreateScreen> createState() => _SoilTypeCreateScreenState();
}

class _SoilTypeCreateScreenState extends State<SoilTypeCreateScreen> {
  final _formKey = GlobalKey<FormState>();

  final soilTypeController = TextEditingController();
  final textureController = TextEditingController();
  final drainageController = TextEditingController();

  bool loading = false;

  Future<void> saveSoilType() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => loading = true);

    try {
      final supabase = Supabase.instance.client;

      await supabase.from('soil_types').insert({
        'soil_type': soilTypeController.text.trim(),
        'texture': textureController.text.trim(),
        'drainage': drainageController.text.trim(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Soil Type Saved 🌱")),
      );

      soilTypeController.clear();
      textureController.clear();
      drainageController.clear();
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
        title: const Text("Create Soil Type"),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              /// Soil Type
              TextFormField(
                controller: soilTypeController,
                decoration: const InputDecoration(
                  labelText: "Soil Type",
                  hintText: "Sandy / Clay / Loam",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                v!.isEmpty ? "Soil type required" : null,
              ),
              const SizedBox(height: 16),

              /// Texture
              TextFormField(
                controller: textureController,
                decoration: const InputDecoration(
                  labelText: "Texture",
                  hintText: "Fine / Coarse / Soft",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                v!.isEmpty ? "Texture required" : null,
              ),
              const SizedBox(height: 16),

              /// Drainage
              TextFormField(
                controller: drainageController,
                decoration: const InputDecoration(
                  labelText: "Drainage",
                  hintText: "Good / Medium / Poor",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                v!.isEmpty ? "Drainage required" : null,
              ),
              const SizedBox(height: 30),

              /// Save Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: loading ? null : saveSoilType,
                  child: loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Save"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
