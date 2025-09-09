class Urls{
  static const _baseUrl = "http://35.73.30.144:2008/api/v1";




//   product read url
static const ProductredUrl = "${_baseUrl}/ReadProduct";


static deleteProduct(String id) => "http://35.73.30.144:2008/api/v1/DeleteProduct/$id";
}