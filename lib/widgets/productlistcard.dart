import 'package:crud/model/productmodel.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../screens/product_update_form.dart';
import '../utils/urls.dart';

enum ProductItem { update, delete }

class ProductListCard extends StatefulWidget {
  final ProductModel productModel;
  final VoidCallback? refreshProduct; // callback to remove item from UI
  const ProductListCard({
    super.key,
    required this.productModel,
    required this.refreshProduct,
  });

  @override
  State<ProductListCard> createState() => _ProductListCardState();
}

class _ProductListCardState extends State<ProductListCard> {
  bool onLoadingProgress = false;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.grey[200],
        child: ClipOval(
          child: (widget.productModel.img != null &&
              widget.productModel.img!.isNotEmpty)
              ? Image.network(
            widget.productModel.img!,
            fit: BoxFit.cover,
            width: 50,
            height: 50,
            errorBuilder: (_, __, ___) {
              return const Icon(Icons.error_outline);
            },
          )
              : const Icon(Icons.image_not_supported),
        ),
      ),
      title: Text(widget.productModel.name ?? 'No Name'),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Description"),
          Text("Qty : ${widget.productModel.Qty ?? 0}"),
        ],
      ),
      trailing: Visibility(
        visible: !onLoadingProgress, // spinner show/hide
        replacement: const SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
        child: PopupMenuButton<ProductItem>(
          onSelected: (ProductItem selectedOption) {
            if (selectedOption == ProductItem.delete) {
              _deleteProduct(widget.productModel.id.toString());
            } else if (selectedOption == ProductItem.update) {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductUpdateForm(productmodel: widget.productModel, UpdateRefresh: () {
                if (widget.refreshProduct != null) widget.refreshProduct!();
              },  )));

            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: ProductItem.update,
              child: Text("Update"),
            ),
            const PopupMenuItem(
              value: ProductItem.delete,
              child: Text("Delete"),
            ),
          ],
        ),
      ),
    );
  }

  // Delete product from server
  Future<void> _deleteProduct(String id) async {
    try {
      setState(() {
        onLoadingProgress = true; // spinner on
      });

      Uri uri = Uri.parse(Urls.deleteProduct(id));
      final response = await http.get(uri); // DELETE method

      debugPrint("Deleting URL: $uri");
      debugPrint("Response status: ${response.statusCode}");

      if (response.statusCode == 200) {
        if (widget.refreshProduct != null) widget.refreshProduct!(); // remove from UI
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Product deleted successfully')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Delete failed: ${response.statusCode}')),
        );
      }
    } catch (e) {
      debugPrint("Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error deleting product')),
      );
    } finally {
      setState(() {
        onLoadingProgress = false; // spinner off
      });
    }
  }
}




