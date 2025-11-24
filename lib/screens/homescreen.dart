import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:productmanagementapp/models/product.dart';
import 'package:productmanagementapp/screens/addnewproduct.dart';
import 'package:productmanagementapp/utils/urls.dart';
import '../widget/productitem.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List<Product> _prodectlist = [];
  bool _addinginprogress = false;
  @override
  void initState() {
    super.initState();
    _getproductlist();
  }

  Future<void> _getproductlist() async {
    _prodectlist.clear();
    _addinginprogress = true;
    setState(() {});
    Uri uri = Uri.parse(Urls.getProducturl);
    Response response = await get(uri);

    if (response.statusCode == 200) {
      final decodedjson = jsonDecode(response.body);

      for (Map<String, dynamic> productjson in decodedjson['data']) {
        Product product = Product();
        product.id = productjson['_id'];
        product.ProductName = productjson['ProductName'];
        product.Code = productjson['ProductCode'];
        product.Image = productjson['Img'];
        product.quantity = productjson['Qty'];
        product.uniteprice = productjson['UnitPrice'];
        product.totalprice = productjson['TotalPrice'];

        _prodectlist.add(product);
      }

      setState(() {});
      _addinginprogress = false;
      // UI refresh
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product List'),
        centerTitle: true,
        backgroundColor: Colors.blue,

        actions: [
          IconButton(
            onPressed: () {
              _getproductlist();
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: Visibility(
        visible: _addinginprogress == false,
        replacement: Center(child: CircularProgressIndicator()),

        child: ListView.separated(
          itemCount: _prodectlist.length,
          itemBuilder: (context, index) {
            return productitem(
              product: _prodectlist[index],
              refreshproductlist: () {
                _getproductlist();
              },
            );
          },
          separatorBuilder: (context, index) {
            return Divider(indent: 60);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => addnewproductscreen()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
