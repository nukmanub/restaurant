import 'package:flutter/material.dart';

class EditPackagePage extends StatefulWidget {
  final Map<String, dynamic> package;

  const EditPackagePage({Key? key, required this.package}) : super(key: key);

  @override
  State<EditPackagePage> createState() => _EditPackagePageState();
}

class _EditPackagePageState extends State<EditPackagePage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _priceController;
  late TextEditingController _imageUrlController;

  @override
  void initState() {
    super.initState();
    final pkg = widget.package;
    _nameController = TextEditingController(text: pkg['title'] ?? '');
    _descriptionController = TextEditingController(text: pkg['description'] ?? '');
    _priceController = TextEditingController(text: pkg['price']?.toString() ?? '');
    _imageUrlController = TextEditingController(text: pkg['image'] ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  void _savePackage() {
    if (_formKey.currentState!.validate()) {
      final updatedPackage = {
        "title": _nameController.text,
        "description": _descriptionController.text,
        "price": double.tryParse(_priceController.text) ?? 0.0,
        "image": _imageUrlController.text,
        "premium": widget.package['premium'] ?? false,
        "cuisines": widget.package['cuisines'] ?? [],
        "courses": widget.package['courses'] ?? [],
      };
      Navigator.pop(context, updatedPackage);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Package')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Package Name'),
                validator: (val) => val == null || val.isEmpty ? 'Enter a name' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(labelText: 'Price'),
                keyboardType: TextInputType.number,
                validator: (val) => val == null || val.isEmpty ? 'Enter a price' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _imageUrlController,
                decoration: const InputDecoration(labelText: 'Image URL'),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _savePackage,
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
