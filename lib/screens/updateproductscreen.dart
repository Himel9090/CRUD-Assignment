import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:productmanagementapp/models/product.dart';

import '../utils/urls.dart';

class updateproductscreen extends StatefulWidget {
  const updateproductscreen({super.key, required this.product});

  final Product product;


  @override
  State<updateproductscreen> createState() => _updateproductscreenState();
}

class _updateproductscreenState extends State<updateproductscreen> {
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final TextEditingController _productnameTEcontroler=TextEditingController();
  final TextEditingController _productcodeTEcontroler=TextEditingController();
  final TextEditingController _productquantityTEcontroler=TextEditingController();
  final TextEditingController _productunitepriceTEcontroler=TextEditingController();
  final TextEditingController _productimageurlTEcontroler=TextEditingController();

  bool _updatinginprogress =false;

@override
  void initState() {
    // TODO: implement initState
    super.initState();
    _productnameTEcontroler.text=widget.product.ProductName;
    _productcodeTEcontroler.text=widget.product.Code.toString();
    _productquantityTEcontroler.text=widget.product.quantity.toString();
   _productunitepriceTEcontroler.text=widget.product.uniteprice.toString();
    _productimageurlTEcontroler.text=widget.product.Image;





  }
  void _cleretextfied() {
    _productnameTEcontroler.clear();
    _productcodeTEcontroler.clear();
    _productquantityTEcontroler.clear();
    _productunitepriceTEcontroler.clear();
    _productimageurlTEcontroler.clear();
  }

  Future<void>_updateproduct()async{
    if (_formkey.currentState!.validate() == false) {
      return;
    }
    _updatinginprogress=true;
    setState(() {});
    Uri uri = Uri.parse(Urls.updateproducturl(widget.product.id));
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
    if (response.statusCode == 200) {
      final decodedjson = jsonDecode(response.body);
      if (decodedjson['status'] == 'success') {
        _cleretextfied();

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Product Updated Successfully')));
      } else {
        String ErrorMassage = decodedjson['data'];
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(ErrorMassage)));
      }
    }
    _updatinginprogress = false;
    setState(() {});
    Navigator.pop(context);

  }

  void dispose(){
    super.dispose();
    _productnameTEcontroler.dispose();
    _productcodeTEcontroler.dispose();
    _productquantityTEcontroler.dispose();
    _productunitepriceTEcontroler.dispose();
    _productimageurlTEcontroler.dispose();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Update Product'),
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
                    labelText: ' IMage URL',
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
                  visible: _updatinginprogress==false,
                  replacement: Center(
                    child: CircularProgressIndicator(),
                  ),
                  child: ElevatedButton(onPressed: () {
                    _updateproduct();
                  }, child: Text('Update Product')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

