import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('ar'),
    Locale('en'),
  ];

  bool get isArabic => locale.languageCode == 'ar';

  String get home => isArabic ? 'الرئيسية' : 'Home';
  String get categories => isArabic ? 'التصنيفات' : 'Categories';
  String get cart => isArabic ? 'السلة' : 'Cart';
  String get profile => isArabic ? 'الملف الشخصي' : 'Profile';
  String get wishlist => isArabic ? 'المفضلة' : 'Wishlist';
  
  String get search => isArabic ? 'البحث' : 'Search';
  String get searchProducts => isArabic ? 'البحث عن المنتجات...' : 'Search products...';
  
  String get allProducts => isArabic ? 'جميع المنتجات' : 'All Products';
  String get newArrivals => isArabic ? 'وصل حديثاً' : 'New Arrivals';
  String get featured => isArabic ? 'مميز' : 'Featured';
  String get bestSellers => isArabic ? 'الأكثر مبيعاً' : 'Best Sellers';
  
  String get addToCart => isArabic ? 'أضف إلى السلة' : 'Add to Cart';
  String get addedToCart => isArabic ? 'تم الإضافة للسلة' : 'Added to Cart';
  String get removeFromCart => isArabic ? 'إزالة من السلة' : 'Remove from Cart';
  String get addToWishlist => isArabic ? 'أضف للمفضلة' : 'Add to Wishlist';
  String get removeFromWishlist => isArabic ? 'إزالة من المفضلة' : 'Remove from Wishlist';
  
  String get productDetails => isArabic ? 'تفاصيل المنتج' : 'Product Details';
  String get description => isArabic ? 'الوصف' : 'Description';
  String get specifications => isArabic ? 'المواصفات' : 'Specifications';
  String get reviews => isArabic ? 'التقييمات' : 'Reviews';
  String get writeReview => isArabic ? 'اكتب تقييم' : 'Write a Review';
  
  String get myCart => isArabic ? 'سلتي' : 'My Cart';
  String get cartEmpty => isArabic ? 'السلة فارغة' : 'Cart is empty';
  String get cartEmptyDesc => isArabic ? 'لم تقم بإضافة أي منتجات بعد' : 'You haven\'t added any products yet';
  String get subtotal => isArabic ? 'المجموع الفرعي' : 'Subtotal';
  String get shipping => isArabic ? 'الشحن' : 'Shipping';
  String get total => isArabic ? 'الإجمالي' : 'Total';
  String get proceedToCheckout => isArabic ? 'متابعة للدفع' : 'Proceed to Checkout';
  
  String get checkout => isArabic ? 'الدفع' : 'Checkout';
  String get shippingAddress => isArabic ? 'عنوان الشحن' : 'Shipping Address';
  String get paymentMethod => isArabic ? 'طريقة الدفع' : 'Payment Method';
  String get orderSummary => isArabic ? 'ملخص الطلب' : 'Order Summary';
  String get placeOrder => isArabic ? 'تأكيد الطلب' : 'Place Order';
  
  String get creditCard => isArabic ? 'بطاقة ائتمان' : 'Credit Card';
  String get bankTransfer => isArabic ? 'تحويل بنكي' : 'Bank Transfer';
  String get cashOnDelivery => isArabic ? 'الدفع عند الاستلام' : 'Cash on Delivery';
  
  String get myOrders => isArabic ? 'طلباتي' : 'My Orders';
  String get orderHistory => isArabic ? 'سجل الطلبات' : 'Order History';
  String get orderDetails => isArabic ? 'تفاصيل الطلب' : 'Order Details';
  String get orderStatus => isArabic ? 'حالة الطلب' : 'Order Status';
  String get orderNumber => isArabic ? 'رقم الطلب' : 'Order Number';
  String get orderDate => isArabic ? 'تاريخ الطلب' : 'Order Date';
  
  String get pending => isArabic ? 'قيد الانتظار' : 'Pending';
  String get processing => isArabic ? 'جاري المعالجة' : 'Processing';
  String get shipped => isArabic ? 'تم الشحن' : 'Shipped';
  String get delivered => isArabic ? 'تم التوصيل' : 'Delivered';
  String get cancelled => isArabic ? 'ملغى' : 'Cancelled';
  
  String get signIn => isArabic ? 'تسجيل الدخول' : 'Sign In';
  String get signUp => isArabic ? 'إنشاء حساب' : 'Sign Up';
  String get signOut => isArabic ? 'تسجيل الخروج' : 'Sign Out';
  String get email => isArabic ? 'البريد الإلكتروني' : 'Email';
  String get password => isArabic ? 'كلمة المرور' : 'Password';
  String get confirmPassword => isArabic ? 'تأكيد كلمة المرور' : 'Confirm Password';
  String get fullName => isArabic ? 'الاسم الكامل' : 'Full Name';
  String get phone => isArabic ? 'رقم الهاتف' : 'Phone';
  String get address => isArabic ? 'العنوان' : 'Address';
  
  String get myProfile => isArabic ? 'ملفي الشخصي' : 'My Profile';
  String get editProfile => isArabic ? 'تعديل الملف' : 'Edit Profile';
  String get settings => isArabic ? 'الإعدادات' : 'Settings';
  String get language => isArabic ? 'اللغة' : 'Language';
  String get notifications => isArabic ? 'الإشعارات' : 'Notifications';
  String get about => isArabic ? 'حول' : 'About';
  String get contactUs => isArabic ? 'اتصل بنا' : 'Contact Us';
  String get termsAndConditions => isArabic ? 'الشروط والأحكام' : 'Terms & Conditions';
  String get privacyPolicy => isArabic ? 'سياسة الخصوصية' : 'Privacy Policy';
  
  String get filterBy => isArabic ? 'تصفية حسب' : 'Filter By';
  String get sortBy => isArabic ? 'ترتيب حسب' : 'Sort By';
  String get priceRange => isArabic ? 'نطاق السعر' : 'Price Range';
  String get rating => isArabic ? 'التقييم' : 'Rating';
  String get apply => isArabic ? 'تطبيق' : 'Apply';
  String get clear => isArabic ? 'مسح' : 'Clear';
  String get cancel => isArabic ? 'إلغاء' : 'Cancel';
  String get save => isArabic ? 'حفظ' : 'Save';
  String get done => isArabic ? 'تم' : 'Done';
  
  String get electronics => isArabic ? 'إلكترونيات' : 'Electronics';
  String get fashion => isArabic ? 'أزياء' : 'Fashion';
  String get homeAndKitchen => isArabic ? 'المنزل والمطبخ' : 'Home & Kitchen';
  String get beauty => isArabic ? 'تجميل' : 'Beauty';
  String get sports => isArabic ? 'رياضة' : 'Sports';
  String get books => isArabic ? 'كتب' : 'Books';
  String get toys => isArabic ? 'ألعاب' : 'Toys';
  String get automotive => isArabic ? 'سيارات' : 'Automotive';
  
  String get quantity => isArabic ? 'الكمية' : 'Quantity';
  String get price => isArabic ? 'السعر' : 'Price';
  String get discount => isArabic ? 'الخصم' : 'Discount';
  String get free => isArabic ? 'مجاني' : 'Free';
  
  String get relevance => isArabic ? 'الصلة' : 'Relevance';
  String get newest => isArabic ? 'الأحدث' : 'Newest';
  String get priceLowToHigh => isArabic ? 'السعر: من الأقل للأعلى' : 'Price: Low to High';
  String get priceHighToLow => isArabic ? 'السعر: من الأعلى للأقل' : 'Price: High to Low';
  String get popularity => isArabic ? 'الشعبية' : 'Popularity';
  
  String formatPrice(double price) {
    final formatter = NumberFormat.currency(
      symbol: isArabic ? 'د.ع' : 'IQD',
      decimalDigits: 0,
      locale: isArabic ? 'ar' : 'en',
    );
    return formatter.format(price);
  }
  
  String formatDate(DateTime date) {
    return DateFormat.yMMMd(isArabic ? 'ar' : 'en').format(date);
  }
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['ar', 'en'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
