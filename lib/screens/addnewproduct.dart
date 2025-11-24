import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';

class addnewproductscreen extends StatefulWidget {
  const addnewproductscreen({super.key});

  @override
  State<addnewproductscreen> createState() => _addnewproductscreenState();
}

class _addnewproductscreenState extends State<addnewproductscreen> {
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final TextEditingController _productnameTEcontroler = TextEditingController();
  final TextEditingController _productcodeTEcontroler = TextEditingController();
  final TextEditingController _productquantityTEcontroler =
      TextEditingController();
  final TextEditingController _productunitepriceTEcontroler =
      TextEditingController();
  final TextEditingController _productimageurlTEcontroler =
      TextEditingController();

  bool _addproductinprogress = false;

  @override
  void dispose() {
    super.dispose();
    _productnameTEcontroler.dispose();
    _productcodeTEcontroler.dispose();
    _productquantityTEcontroler.dispose();
    _productunitepriceTEcontroler.dispose();
    _productimageurlTEcontroler.dispose();
  }

  void _cleretextfied() {
    _productnameTEcontroler.clear();
    _productcodeTEcontroler.clear();
    _productquantityTEcontroler.clear();
    _productunitepriceTEcontroler.clear();
    _productimageurlTEcontroler.clear();
  }

  Future<void> _otapaddnewproduct() async {
    if (_formkey.currentState!.validate() == false) {
      return;
    }

    _addproductinprogress = true;
    setState(() {});
    Uri uri = Uri.parse('http://35.73.30.144:2008/api/v1/CreateProduct');

    int totalprice =
        int.parse(_productquantityTEcontroler.text) *
        int.parse(_productunitepriceTEcontroler.text);

    Map<String, dynamic> requestbody = {
      "ProductName": _productnameTEcontroler.text,
      "ProductCode": _productcodeTEcontroler.text,
      "Img": _productimageurlTEcontroler.text,
      "Qty": int.parse(_productquantityTEcontroler.text),
      "UnitPrice": int.parse(_productunitepriceTEcontroler.text),
      "TotalPrice": totalprice,
    };

    Response response = await post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(requestbody),
    );

    print(response.statusCode);
    print(response.body);

    if (response.statusCode == 200) {
      final decodedjson = jsonDecode(response.body);
      if (decodedjson['status'] == 'success') {
        _cleretextfied();

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Product Created Successfully')));
      } else {
        String ErrorMassage = decodedjson['data'];
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(ErrorMassage)));
      }
    }
    _addproductinprogress = false;
    setState(() {});
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add New Product'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formkey,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextFormField(
                  controller: _productnameTEcontroler,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    hintText: 'Product Name',
                    labelText: 'Product Name',
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter Your Value';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _productcodeTEcontroler,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    hintText: 'Product Code',
                    labelText: 'Product Code',
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter Your Value';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _productquantityTEcontroler,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    hintText: 'Product Quantity',
                    labelText: 'Product Quantity',
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter Your Value';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _productunitepriceTEcontroler,
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'Unite Price',
                    labelText: 'Unite Price',
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter Your Value';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _productimageurlTEcontroler,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    hintText: 'Image URL',
                    labelText: ' Image URL',
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter Your Value';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 20),
                Visibility(
                  visible: _addproductinprogress == false,
                  replacement: Center(child: CircularProgressIndicator()),
                  child: ElevatedButton(
                    onPressed: () {
                      _otapaddnewproduct();
                    },
                    child: Text('Add Product'),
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
