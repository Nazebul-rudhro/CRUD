import 'dart:convert';
import 'package:crud/model/productmodel.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ProductUpdateForm extends StatefulWidget {
  final ProductModel productmodel;
  final VoidCallback? UpdateRefresh;

  const ProductUpdateForm({
    super.key,
    required this.productmodel,
    this.UpdateRefresh,
  });



  @override
  State<ProductUpdateForm> createState() => _ProductupdateFormState();
}

class _ProductupdateFormState extends State<ProductUpdateForm> {

  @override

  bool isLoading = false;
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  final TextEditingController Product_Name_Controller = TextEditingController();
  final TextEditingController Product_Code_Controller = TextEditingController();
  final TextEditingController Product_Quentity_Controller = TextEditingController();
  final TextEditingController Product_Price_Controller = TextEditingController();
  final TextEditingController Product_Image_Controller = TextEditingController();


  void initState() {
    // TODO: implement initState
    super.initState();
    if(widget.productmodel != null){
      Product_Name_Controller.text = widget.productmodel.name;
      Product_Code_Controller.text = widget.productmodel.code.toString();
      Product_Quentity_Controller.text = widget.productmodel.Qty.toString();
      Product_Price_Controller.text = widget.productmodel.unitPrice.toString();
      Product_Image_Controller.text = widget.productmodel.img.toString();

    }



    // debugPrint("print id ${widget.productmodel.id.toString()}");
  }



  Future<void> _submitForm() async {
    if (_globalKey.currentState!.validate()) {
      setState(() {
        isLoading = true;
      });

      final productName = Product_Name_Controller.text;
      final productCode = Product_Code_Controller.text;
      final productQty = int.tryParse(Product_Quentity_Controller.text) ?? 0;
      final productPrice = int.tryParse(Product_Price_Controller.text) ?? 0;
      final productImage = Product_Image_Controller.text ?? "";

      await Future.delayed(const Duration(seconds: 2));

      Uri uri = Uri.parse("http://35.73.30.144:2008/api/v1/UpdateProduct/${widget.productmodel.id}");
      Map<String, dynamic> responseBody = {
        "ProductName": productName,
        "ProductCode": productCode,
        "Img": productImage,
        "Qty": productQty,
        "UnitPrice": productPrice,
        "TotalPrice": productQty * productPrice,
      };

      try {
        final response = await http.post(
          uri,
          body: jsonEncode(responseBody),
          headers: {'Content-Type': 'application/json'},
        );

        print(response.statusCode);
        print(response.body);
        // if(response.statusCode == 200){
        //
        //  final decodeJoson =  jsonDecode(response.body);
        //  if(decodeJoson['status'] == "success"){
        //    ScaffoldMessenger.of(context).showSnackBar(
        //      SnackBar(content: Text(decodeJoson['status']), duration: Duration(seconds: 2),)
        //    );
        //    Navigator.pop(context);
        //
        //  }else{
        //    ScaffoldMessenger.of(context).showSnackBar(
        //      SnackBar(content: Text(decodeJoson['status']), duration: Duration(seconds: 2),),
        //
        //    );
        //  }
        // }
        if(response.statusCode == 200){
          final decodeJson = jsonDecode(response.body);
          if(decodeJson['status'] == "success"){
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Product updated successfully"), duration: Duration(seconds: 2))
            );
            widget.UpdateRefresh?.call(); // optional refresh
            Navigator.pop(context);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(decodeJson['status']), duration: Duration(seconds: 2))
            );
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Error: ${response.statusCode}"))
          );
        }
      } catch (e) {
        print("Error: $e");
      }

      setState(() {
        isLoading = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Product Update Form",
          style: TextStyle(color: Colors.teal, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Form(
            key: _globalKey,
            child: Column(
              children: [
                const SizedBox(height: 10),
                TextFormField(
                  controller: Product_Name_Controller,
                  decoration: InputDecoration(
                    hintText: "Product Name",
                    labelText: "Product Name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) =>
                  value == null || value.isEmpty ? "Product name can't be empty" : null,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: Product_Code_Controller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Product Code",
                    labelText: "Product Code",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) =>
                  value == null || value.isEmpty ? "Product code can't be empty" : null,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: Product_Quentity_Controller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Quantity",
                    labelText: "Quantity",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) =>
                  value == null || value.isEmpty ? "Quantity can't be empty" : null,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: Product_Price_Controller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Unit Price",
                    labelText: "Unit Price",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) =>
                  value == null || value.isEmpty ? "Price can't be empty" : null,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: Product_Image_Controller,
                  keyboardType: TextInputType.url,
                  decoration: InputDecoration(
                    hintText: "Image URL",
                    labelText: "Image URL",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) =>
                  value == null || value.isEmpty ? "Image URL can't be empty" : null,
                ),
                const SizedBox(height: 20),

                // 🔥 Button <-> Loading Toggle
                isLoading
                    ? const CircularProgressIndicator()
                    : FilledButton(
                  onPressed: _submitForm,
                  child: const Text("Update Product"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    Product_Name_Controller.dispose();
    Product_Code_Controller.dispose();
    Product_Quentity_Controller.dispose();
    Product_Price_Controller.dispose();
    Product_Image_Controller.dispose();
    super.dispose();
  }
}
