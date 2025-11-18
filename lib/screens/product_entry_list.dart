import 'package:flutter/material.dart';
import 'package:footballchamps_shop/models/product_entry.dart';
import 'package:footballchamps_shop/widgets/left_drawer.dart';
import 'package:footballchamps_shop/screens/product_detail.dart';
import 'package:footballchamps_shop/widgets/product_entry_card.dart';
import 'package:provider/provider.dart';
import 'package:pbp_django_auth/pbp_django_auth.dart';

class ProductEntryListPage extends StatefulWidget {
  final bool showOnlyMyProducts;
  const ProductEntryListPage({super.key, this.showOnlyMyProducts = false});

  @override
  State<ProductEntryListPage> createState() => _ProductEntryListPageState();
}

class _ProductEntryListPageState extends State<ProductEntryListPage> {
  bool _showOnlyMyProducts = false;
  @override
  void initState() {
    super.initState();
    _showOnlyMyProducts = widget.showOnlyMyProducts;
  }
  Future<List<ProductEntry>> fetchProduct(CookieRequest request) async {
    // TODO: Replace the URL with your app's URL and don't forget to add a trailing slash (/)!
    // To connect Android emulator with Django on localhost, use URL http://10.0.2.2/
    // If you using chrome,  use URL http://localhost:8000
    
    final response = await request.get('http://localhost:8000/json/');
    
    // Decode response to json format
    var data = response;
    
    // Convert json data to ProductEntry objects
    List<ProductEntry> listProduct = [];
    for (var d in data) {
      if (d != null) {
        listProduct.add(ProductEntry.fromJson(d));
      }
    }
    return listProduct;
  }

  @override
  Widget build(BuildContext context) {
    final request = context.watch<CookieRequest>();
    final currentUsername = request.jsonData['username'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product List'),
        backgroundColor: Colors.orange[700],
        foregroundColor: Colors.black,
      ),
      drawer: const LeftDrawer(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  onPressed: () {
                    setState(() {
                      _showOnlyMyProducts = false;
                    });
                  },
                  child: Text(
                    'All Products',
                    style: TextStyle(
                      color: _showOnlyMyProducts
                          ? Colors.grey
                          : Colors.orange[700],
                      fontWeight:
                          _showOnlyMyProducts ? FontWeight.normal : FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _showOnlyMyProducts = true;
                    });
                  },
                  child: Text(
                    'My Products',
                    style: TextStyle(
                      color: _showOnlyMyProducts
                          ? Colors.orange[700]
                          : Colors.grey,
                      fontWeight:
                          _showOnlyMyProducts ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: FutureBuilder(
              future: fetchProduct(request),
              builder: (context, AsyncSnapshot snapshot) {
                if (snapshot.data == null) {
                  return const Center(child: CircularProgressIndicator());
                } else {
                  if (!snapshot.hasData) {
                    return const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'No products found.\nHand down your first product to other champs.',
                          textAlign: TextAlign.center,
                          style:
                              TextStyle(fontSize: 20, color: Color(0xff59A5D8)),
                        ),
                        SizedBox(height: 8),
                      ],
                    );
                  } else {
                    List<ProductEntry> products = List<ProductEntry>.from(
                      snapshot.data!,
                    );

                    if (_showOnlyMyProducts &&
                        currentUsername != null &&
                        currentUsername.toString().isNotEmpty) {
                      products = products
                          .where((p) => p.username == currentUsername)
                          .toList();
                    }

                    if (products.isEmpty) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Text(
                            'No products found.\nHand down your first product to other champs.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              color: Color(0xFFFF7B00),
                            ),
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: products.length,
                      itemBuilder: (_, index) => ProductEntryCard(
                        product: products[index],
                        onTap: () {
                          // Navigate to product detail page
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                product: products[index],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
