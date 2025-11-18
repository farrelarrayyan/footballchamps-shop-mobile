import 'package:flutter/material.dart';
import 'package:footballchamps_shop/screens/menu.dart';
import 'package:footballchamps_shop/screens/product_entry_list.dart';
import 'package:footballchamps_shop/screens/productlist_form.dart';

class LeftDrawer extends StatelessWidget {
  const LeftDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          SizedBox(
            height: 200,
            child: DrawerHeader(
              decoration: BoxDecoration(color: Colors.orange[700]),
              child: Column(
                children: [
                  Text(
                    'FootballChamps Shop',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Padding(padding: EdgeInsets.all(10)),
                  Text(
                    "Your One Stop Shop For Everything Football!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text('Home'),
            // Bagian redirection ke MyHomePage
            onTap: () {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MyHomePage(),
                  ));
            },
          ),
          ListTile(
            leading: const Icon(Icons.post_add),
            title: const Text('Create Product'),
            // Bagian redirection ke ProductFormPage
            onTap: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const ProductFormPage()));
            },
          ),
          ListTile(
            leading: const Icon(Icons.shelves),
            title: const Text('Product List'),
            onTap: () {
              // Bagian redirection ke product list page
              Navigator.push(context, MaterialPageRoute(builder: (context) => const ProductEntryListPage()));
            },
          ),
        ],
      ),
    );
  }
}