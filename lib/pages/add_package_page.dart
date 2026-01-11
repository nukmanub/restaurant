import 'package:flutter/material.dart';

class AddPackagePage extends StatefulWidget {
  @override
  _AddPackagePageState createState() => _AddPackagePageState();
}

class _AddPackagePageState extends State<AddPackagePage> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String description = '';
  String price = '';
  String imageUrl = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add New Package")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text(
                "Fill in the details to create a new package.",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(labelText: "Package Name"),
                onChanged: (val) => setState(() => name = val),
                validator: (val) => val!.isEmpty ? "Enter a package name" : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Description"),
                maxLines: 3,
                onChanged: (val) => setState(() => description = val),
                validator: (val) => val!.isEmpty ? "Enter a description" : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Price per Guest (RM)"),
                keyboardType: TextInputType.number,
                onChanged: (val) => setState(() => price = val),
                validator: (val) => val!.isEmpty ? "Enter a price" : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Image URL"),
                onChanged: (val) => setState(() => imageUrl = val),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Package added successfully!")),
                        );
                        Navigator.pop(context);
                      }
                    },
                    child: Text("Add Package"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
