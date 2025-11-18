import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:footballchamps_shop/widgets/left_drawer.dart';
import 'package:footballchamps_shop/screens/menu.dart';
import 'dart:convert';
import 'package:provider/provider.dart';
import 'package:pbp_django_auth/pbp_django_auth.dart';

class ProductFormPage extends StatefulWidget {
  const ProductFormPage({super.key});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();

  String _name = "";
  String _brand = "";
  int? _price;
  int? _stock;
  String _description = "";
  String _category = "other"; // default
  String _thumbnail = "";     // optional

  final List<String> _categories = const [
    'footwear',
    'accessories',
    'supplements',
    'jersey',
    'ball',
    'other',
  ];

  bool _isValidUrl(String v) {
    try {
      final uri = Uri.tryParse(v.trim());
      if (uri == null) return false;
      return (uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https') && uri.host.isNotEmpty);
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final request = context.watch<CookieRequest>();
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text(
            'Create New Product',
          ),
        ),
        backgroundColor: Colors.orange[700],
        foregroundColor: Colors.black,
      ),
      drawer: const LeftDrawer(),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === Name ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  maxLength: 255,
                  decoration: InputDecoration(
                    hintText: "Product Name",
                    labelText: "Product Name",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onChanged: (v) => _name = v,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return "Name can't be empty!";
                    if (v.trim().length > 255) return "Max length is 255 characters.";
                    return null;
                  },
                ),
              ),

              // === Brand ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  maxLength: 255,
                  decoration: InputDecoration(
                    hintText: "Brand",
                    labelText: "Brand",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onChanged: (v) => _brand = v,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return "Brand can't be empty!";
                    if (v.trim().length > 255) return "Max length is 255 characters.";
                    return null;
                  },
                ),
              ),

              // === Price (Integer, non-negative) ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Price (IDR)",
                    labelText: "Price",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (v) => _price = v.isEmpty ? null : int.tryParse(v),
                  validator: (v) {
                    if (v == null || v.isEmpty) return "Price is required.";
                    final n = int.tryParse(v);
                    if (n == null) return "Price must be a valid integer.";
                    if (n < 0) return "Price can't be negative.";
                    return null;
                  },
                ),
              ),

              // === Stock (Integer, non-negative) ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Stock",
                    labelText: "Stock",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (v) => _stock = v.isEmpty ? null : int.tryParse(v),
                  validator: (v) {
                    if (v == null || v.isEmpty) return "Stock is required.";
                    final n = int.tryParse(v);
                    if (n == null) return "Stock must be a valid integer.";
                    if (n < 0) return "Stock can't be negative.";
                    return null;
                  },
                ),
              ),

              // === Description ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  maxLines: 5,
                  decoration: InputDecoration(
                    hintText: "Product Description",
                    labelText: "Description",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onChanged: (v) => _description = v,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return "Description can't be empty!";
                    return null;
                  },
                ),
              ),

              // === Category ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: "Category",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  value: _category,
                  items: _categories
                      .map((cat) => DropdownMenuItem(
                            value: cat,
                            child: Text(cat[0].toUpperCase() + cat.substring(1)),
                          ))
                      .toList(),
                  onChanged: (v) => setState(() => _category = v!),
                ),
              ),

              // === Thumbnail URL (optional) ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Thumbnail URL (optional)",
                    labelText: "Thumbnail URL",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onChanged: (v) => _thumbnail = v,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return null; // optional
                    if (!_isValidUrl(v)) return "Please enter a valid http/https URL.";
                    return null;
                  },
                ),
              ),

              // === Save Button ===
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final response = await request.postJson(
                          "http://localhost:8000/create-flutter/",
                          jsonEncode({
                            "name": _name,
                            "brand": _brand,
                            "price": _price ?? 0,
                            "stock": _stock ?? 0,
                            "description": _description,
                            "category": _category,
                            "thumbnail": _thumbnail,
                          }),
                        );

                        if (context.mounted) {
                          if (response['status'] == 'success') {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Product successfully saved!"),
                              ),
                            );
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MyHomePage(),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Something went wrong, please try again.",
                                ),
                              ),
                            );
                          }
                        }
                      }
                    },
                    child: const Text("Simpan", style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
