
var this_year = DateTime.now().year.toString();

bool isPackagesVisible = true;

class AppConfig {
  static String copyright_text = "@ Bestmart " + this_year; //this shows in the splash screen
  static String app_name = "Bestmart Seller"; //this shows in the splash screen
  static String purchase_code = "a743ae97-b602-45be-a359-e44b237e8562"; //enter your purchase code for the app from codecanyon
  //static String purchase_code = ""; //enter your purchase code for the app from codecanyon
  //configure t
  static const bool HTTPS = true;
  //configure this
   static const DOMAIN_PATH = "bestmart.in"; //localhost
  // static const DOMAIN_PATH = "192.168.1.143/active_ecommerce"; // directly inside the public folder
  // static const DOMAIN_PATH = "mydomain.com"; // directly inside the public folder
  //do not configure these below
  static const String API_ENDPATH = "api/v2";
  static const String PUBLIC_FOLDER = "public";
  static const String PROTOCOL = HTTPS ? "https://" : "http://";
  static const String SELLER_PREFIX = "seller";
  static const String RAW_BASE_URL = "${PROTOCOL}${DOMAIN_PATH}";
  static const String BASE_URL = "${RAW_BASE_URL}/${API_ENDPATH}";
  static const String BASE_URL_AUTH = "${RAW_BASE_URL}/${API_ENDPATH}${"/auth/"}";
  static const String BASE_URL_WITH_PREFIX = "${BASE_URL}/${SELLER_PREFIX}";
}
