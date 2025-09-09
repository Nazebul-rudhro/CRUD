import 'package:http/http.dart' as http;

class ProductModel{
  late String id;
  late String name;
  late int code;
  late String img;
  late int Qty;
  late int unitPrice;
  late int totalPrice;

  ProductModel.fromJeson(Map<String, dynamic> productJeson){
    id = productJeson['_id'];
    name = productJeson['ProductName'];
    code = productJeson['ProductCode'];
    img = productJeson['Img'];
    Qty = productJeson['Qty'];
    unitPrice = productJeson['UnitPrice'];
    totalPrice = productJeson['UnitPrice'];

  }
}


