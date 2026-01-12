import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class GardenZoneCreateScreen extends StatefulWidget {
  const GardenZoneCreateScreen({super.key});

  @override
  State<GardenZoneCreateScreen> createState() =>
      _GardenZoneCreateScreenState();
}

class _GardenZoneCreateScreenState extends State<GardenZoneCreateScreen> {
  final _formKey = GlobalKey<FormState>();

  final zoneNameController = TextEditingController();
  final areaSizeController = TextEditingController();
  final notesController = TextEditingController();

  bool loading = false;

  Future<void> saveZone() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => loading = true);

    try {
      final supabase = Supabase.instance.client;
      await supabase.from('garden_zones').insert({
        'zone_name': zoneNameController.text.trim(),
        'area_size': areaSizeController.text.trim(),
        'notes': notesController.text.trim(),
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Zone Saved ✅")));

      zoneNameController.clear();
      areaSizeController.clear();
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
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: const Text("Garden Zone")),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: zoneNameController,
                  decoration: const InputDecoration(
                    labelText: "Zone Name",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                  v!.isEmpty ? "Zone name required" : null,
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: areaSizeController,
                  decoration: const InputDecoration(
                    labelText: "Area Size",
                    hintText: "e.g. 10x15 ft",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                  v!.isEmpty ? "Area size required" : null,
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: notesController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: "Notes",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: loading ? null : saveZone,
                    child: loading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text("Save Zone"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
