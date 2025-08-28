class ApiEndpoint {
  static const String baseUrl = 'https://supermarket-dan1.onrender.com/api/v1';
  static const String login = '/auth/signIn';
  static const String register = '/auth/signUp';
  static const String resetPassCode = '/auth/resetPassCode';
  static const String activeResetPass = '/auth/activeResetPass';
  static const String resetPassword = '/auth/resetPassword';

  // products
  static const String products = '/home/products';
  // category
  static const String categories = '/home/categories';
  static const String categoryNames = '/home/categories/names';
  // brands
  static const String brands = '/home/brands';

  static const String searchFilter = '/home/productsFilter';

  static const  String getCart ='/user/getCart';
  static const  String addCart ='/user/addCart';
  static const  String deleteCart ='/user/deleteCart';
  // static const String productsFilter = '/home/productsFilter';
  // static String getProductById(int id) => '/home/products/$id';
  // static String getProductsByCategory(String category) =>
  //     '/home/products/category/$category';
  // static String getProductsByBrand(String brand) =>
  //     '/home/products/brand/$brand';
}
