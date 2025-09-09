import 'dart:convert';

import 'package:crud/screens/product_form.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../model/productmodel.dart';
import '../utils/urls.dart';
import '../widgets/productlistcard.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() {
    return HomePageState();
  }
}

class HomePageState extends State<HomePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getProductData();
  }
  ProductItem option_update = ProductItem.update;
  ProductItem option_delete = ProductItem.delete;
  bool getProductInProgress = false;
  late VoidCallback refreshProduct;

  List _productList = [];
  
  Future<void> _getProductData()async{
    _productList.clear();
    getProductInProgress = true;
    setState(() {

    });

    Uri uri = Uri.parse(Urls.ProductredUrl);
    Response response = await get(uri);
    debugPrint(response.statusCode.toString());
    debugPrint(response.body);
    if (response.statusCode == 200) {
      final decodeJeson = jsonDecode(response.body);
      setState(() {
        for (Map<String, dynamic> productjson in decodeJeson['data']) {
          ProductModel productModel = ProductModel.fromJeson(productjson);
          _productList.add(productModel);
        }
      });


    }

    getProductInProgress = false;
    setState(() {

    });



  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product List"),
        actions: [
          IconButton(onPressed: _getProductData, icon: Icon(Icons.refresh))
        ],
      ),
      body: Visibility(
        visible: getProductInProgress == false,
        replacement: Center(
          child: CircularProgressIndicator(),
        ),
        child: ListView.separated(
          itemCount: _productList.length,
          itemBuilder: (context, index) {
            return ProductListCard(productModel:  _productList[index], refreshProduct: () { _getProductData(); },);
          },
          separatorBuilder: (BuildContext context, int index) {
            return const Divider(
              thickness: 1,
              height: 1,
              indent: 75,
              color: Colors.grey,
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  ProductForm(),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                return FadeTransition(
                  opacity: animation,
                  child: child,
                );
              },
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}



enum ProductItem { update, delete }
