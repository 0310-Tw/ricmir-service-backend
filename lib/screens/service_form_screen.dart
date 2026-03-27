import 'package:flutter/material.dart';
import '../models/service_item.dart';
import '../services/api_service.dart';

class ServiceFormScreen extends StatefulWidget {
  final ServiceItem? service;

  const ServiceFormScreen({super.key, this.service});

  @override
  State<ServiceFormScreen> createState() => _ServiceFormScreenState();
}

class _ServiceFormScreenState extends State<ServiceFormScreen> {
  final ApiService api = ApiService();

  late TextEditingController nameController;
  late TextEditingController descriptionController;
  late TextEditingController priceController;
  late TextEditingController durationController;
  bool isAvailable = true;
  bool isSaving = false;

  bool get isEditing => widget.service != null;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.service?.name ?? '');
    descriptionController = TextEditingController(text: widget.service?.description ?? '');
    priceController = TextEditingController(
      text: widget.service?.price.toString() ?? '',
    );
    durationController = TextEditingController(
      text: widget.service?.estimatedDurationMinutes.toString() ?? '',
    );
    isAvailable = widget.service?.isAvailable ?? true;
  }

  Future<void> _save() async {
    final name = nameController.text.trim();
    final description = descriptionController.text.trim();
    final price = double.tryParse(priceController.text.trim());
    final duration = int.tryParse(durationController.text.trim());

    if (name.isEmpty || description.isEmpty || price == null || duration == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields correctly')),
      );
      return;
    }

    setState(() => isSaving = true);

    try {
      if (isEditing) {
        await api.updateService(
          id: widget.service!.id,
          name: name,
          description: description,
          price: price,
          estimatedDurationMinutes: duration,
          isAvailable: isAvailable,
        );
      } else {
        await api.createService(
          name: name,
          description: description,
          price: price,
          estimatedDurationMinutes: duration,
          isAvailable: isAvailable,
        );
      }

      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) {
        setState(() => isSaving = false);
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    durationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Service' : 'Add Service'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Service Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descriptionController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Price',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: durationController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Estimated Duration (minutes)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              value: isAvailable,
              onChanged: (value) => setState(() => isAvailable = value),
              title: const Text('Available'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: isSaving ? null : _save,
              child: isSaving
                  ? const CircularProgressIndicator()
                  : Text(isEditing ? 'Update Service' : 'Create Service'),
            ),
          ],
        ),
      ),
    );
  }
}