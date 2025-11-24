import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:productmanagementapp/models/product.dart';
import '../screens/updateproductscreen.dart';
import '../utils/urls.dart';

enum productoption { update, delete }

class productitem extends StatefulWidget {
  const productitem({
    super.key,
    required this.product,
    required this.refreshproductlist,
  });
  final Product product;
  final VoidCallback refreshproductlist;

  @override
  State<productitem> createState() => _productitemState();
}

class _productitemState extends State<productitem> {
  bool _deleteinprogress = false;

  Future<void> _deleteproduct() async {
    _deleteinprogress = true;
    setState(() {});
    Uri uri = Uri.parse(Urls.deleteproducturl(widget.product.id));
    Response response = await get(uri);

    if (response.statusCode == 200) {
      widget.refreshproductlist();
    }
    _deleteinprogress = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        child: Image.network(
          widget.product.Image,
          width: 40,
          errorBuilder: (_, __, ___) {
            return Icon(Icons.error_outline, size: 40);
          },
        ),
      ),
      title: Text(widget.product.ProductName),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Code: ${widget.product.Code}'),
          Row(
            children: [
              Text('Quantity: ${widget.product.quantity}'),
              SizedBox(width: 3),
              Text('Unit Price: ${widget.product.uniteprice}'),
            ],
          ),
        ],
      ),
      trailing: Visibility(
        visible: _deleteinprogress == false,
        replacement: CircularProgressIndicator(),
        child: PopupMenuButton<productoption>(
          itemBuilder: (context) {
            return [
              PopupMenuItem(value: productoption.update, child: Text('Update')),
              PopupMenuItem(value: productoption.delete, child: Text('Delete')),
            ];
          },
          onSelected: (productoption selectedoption) {
            if (selectedoption == productoption.delete) {
              _deleteproduct();
            } else if (selectedoption == productoption.update) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => updateproductscreen(product: widget.product,)),
              );
            }
          },
        ),
      ),
    );
  }
}
