class Urls {
  static const String _baseurl='http://35.73.30.144:2008/api/v1';
  static const String getProducturl='$_baseurl/ReadProduct';
  static  String deleteproducturl(String id)=>'$_baseurl/DeleteProduct/$id';
  static  String updateproducturl(String id)=>'$_baseurl/UpdateProduct/$id';

}