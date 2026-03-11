import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr')
  ];

  /// No description provided for @address_screen_phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get address_screen_phone;

  /// No description provided for @bkash_screen_fetching_bkash_url.
  ///
  /// In en, this message translates to:
  /// **'Fetching bkash url ...'**
  String get bkash_screen_fetching_bkash_url;

  /// No description provided for @bkash_screen_pay_with_bkash.
  ///
  /// In en, this message translates to:
  /// **'Pay with Bkash'**
  String get bkash_screen_pay_with_bkash;

  /// No description provided for @common_close_in_all_capital.
  ///
  /// In en, this message translates to:
  /// **'CLOSE'**
  String get common_close_in_all_capital;

  /// No description provided for @common_no_data_available.
  ///
  /// In en, this message translates to:
  /// **'No data is available'**
  String get common_no_data_available;

  /// No description provided for @common_welcome_text.
  ///
  /// In en, this message translates to:
  /// **'hi, welcome to'**
  String get common_welcome_text;

  /// No description provided for @common_warning.
  ///
  /// In en, this message translates to:
  /// **'Warning!'**
  String get common_warning;

  /// No description provided for @common_delete_warning_text.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete it?'**
  String get common_delete_warning_text;

  /// No description provided for @common_loading.
  ///
  /// In en, this message translates to:
  /// **'Please wait...'**
  String get common_loading;

  /// No description provided for @common_rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get common_rating;

  /// No description provided for @common_total_orders.
  ///
  /// In en, this message translates to:
  /// **'Total Orders'**
  String get common_total_orders;

  /// No description provided for @common_total_sales.
  ///
  /// In en, this message translates to:
  /// **'Total Sales'**
  String get common_total_sales;

  /// No description provided for @common_edit.
  ///
  /// In en, this message translates to:
  /// **'EDIT'**
  String get common_edit;

  /// No description provided for @common_delete.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get common_delete;

  /// No description provided for @common_close_app.
  ///
  /// In en, this message translates to:
  /// **'Do you want close the app?'**
  String get common_close_app;

  /// No description provided for @common_yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get common_yes;

  /// No description provided for @common_no.
  ///
  /// In en, this message translates to:
  /// **'NO'**
  String get common_no;

  /// No description provided for @common_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get common_cancel;

  /// No description provided for @common_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get common_close;

  /// No description provided for @common_continue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get common_continue;

  /// No description provided for @common_date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get common_date;

  /// No description provided for @common_photo.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get common_photo;

  /// No description provided for @common_discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get common_discount;

  /// No description provided for @common_product.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get common_product;

  /// No description provided for @common_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get common_save;

  /// No description provided for @common_lat.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get common_lat;

  /// No description provided for @common_lng.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get common_lng;

  /// No description provided for @common_error_coupon_code.
  ///
  /// In en, this message translates to:
  /// **'Coupon Code Is Empty'**
  String get common_error_coupon_code;

  /// No description provided for @common_error_discount_amount.
  ///
  /// In en, this message translates to:
  /// **'Discount Amount Is Invalid'**
  String get common_error_discount_amount;

  /// No description provided for @common_error_products.
  ///
  /// In en, this message translates to:
  /// **'Please Select Minimum 1 Product'**
  String get common_error_products;

  /// No description provided for @common_error_minimum_shopping.
  ///
  /// In en, this message translates to:
  /// **'Invalid Minimum Shopping'**
  String get common_error_minimum_shopping;

  /// No description provided for @common_error_maximum_discount.
  ///
  /// In en, this message translates to:
  /// **'Invalid Maximum Discount'**
  String get common_error_maximum_discount;

  /// No description provided for @common_error_provide_number.
  ///
  /// In en, this message translates to:
  /// **'Provide Number'**
  String get common_error_provide_number;

  /// No description provided for @common_rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get common_rejected;

  /// No description provided for @common_reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get common_reject;

  /// No description provided for @common_approved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get common_approved;

  /// No description provided for @common_approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get common_approve;

  /// No description provided for @common_confirm_ucfirst.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get common_confirm_ucfirst;

  /// No description provided for @common_no_more_product.
  ///
  /// In en, this message translates to:
  /// **'No More Product'**
  String get common_no_more_product;

  /// No description provided for @common_no_more_Data.
  ///
  /// In en, this message translates to:
  /// **'Data Is Empty'**
  String get common_no_more_Data;

  /// No description provided for @common_no_more_refund_requests.
  ///
  /// In en, this message translates to:
  /// **'No More Refund Requests'**
  String get common_no_more_refund_requests;

  /// No description provided for @coupons_screen_add_new_coupon.
  ///
  /// In en, this message translates to:
  /// **'Add New Coupon'**
  String get coupons_screen_add_new_coupon;

  /// No description provided for @coupons_screen_minimum_shopping.
  ///
  /// In en, this message translates to:
  /// **'Minimum Shopping'**
  String get coupons_screen_minimum_shopping;

  /// No description provided for @coupons_screen_maximum_discount_amount.
  ///
  /// In en, this message translates to:
  /// **'Maximum Discount Amount'**
  String get coupons_screen_maximum_discount_amount;

  /// No description provided for @coupons_screen_coupon_information_adding.
  ///
  /// In en, this message translates to:
  /// **'Coupon information adding'**
  String get coupons_screen_coupon_information_adding;

  /// No description provided for @coupons_screen_add_your_products_base_coupon.
  ///
  /// In en, this message translates to:
  /// **'Add your Coupon Code'**
  String get coupons_screen_add_your_products_base_coupon;

  /// No description provided for @coupons_screen_add_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get coupons_screen_add_amount;

  /// No description provided for @coupons_screen_product.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get coupons_screen_product;

  /// No description provided for @coupons_screen_select_products.
  ///
  /// In en, this message translates to:
  /// **'Select Products'**
  String get coupons_screen_select_products;

  /// No description provided for @common_photo_permission.
  ///
  /// In en, this message translates to:
  /// **'Photo Permission'**
  String get common_photo_permission;

  /// No description provided for @common_app_needs_permission.
  ///
  /// In en, this message translates to:
  /// **'This app needs permission'**
  String get common_app_needs_permission;

  /// No description provided for @common_deny.
  ///
  /// In en, this message translates to:
  /// **'Deny'**
  String get common_deny;

  /// No description provided for @common_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get common_settings;

  /// No description provided for @common_give_photo_permission.
  ///
  /// In en, this message translates to:
  /// **'Go to your application settings and give photo permission'**
  String get common_give_photo_permission;

  /// No description provided for @common_no_file_chosen.
  ///
  /// In en, this message translates to:
  /// **'No file is chosen'**
  String get common_no_file_chosen;

  /// No description provided for @common_upload_file.
  ///
  /// In en, this message translates to:
  /// **'Upload File'**
  String get common_upload_file;

  /// No description provided for @common_search_address.
  ///
  /// In en, this message translates to:
  /// **'Search Your Address'**
  String get common_search_address;

  /// No description provided for @common_payment_cancelled.
  ///
  /// In en, this message translates to:
  /// **'Payment Cancelled'**
  String get common_payment_cancelled;

  /// No description provided for @common_selected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get common_selected;

  /// No description provided for @common_submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get common_submit;

  /// No description provided for @commission_history_screen_admin_commission.
  ///
  /// In en, this message translates to:
  /// **'Admin Commission'**
  String get commission_history_screen_admin_commission;

  /// No description provided for @chat_list_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Chat list'**
  String get chat_list_screen_title;

  /// No description provided for @create_ticket_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Create a ticket'**
  String get create_ticket_screen_title;

  /// No description provided for @create_ticket_screen_subject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get create_ticket_screen_subject;

  /// No description provided for @create_ticket_screen_provide_a_detailed_description.
  ///
  /// In en, this message translates to:
  /// **'Provide a detailed description'**
  String get create_ticket_screen_provide_a_detailed_description;

  /// No description provided for @create_ticket_screen_send_ticket.
  ///
  /// In en, this message translates to:
  /// **'Send ticket'**
  String get create_ticket_screen_send_ticket;

  /// No description provided for @drawer_dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get drawer_dashboard;

  /// No description provided for @drawer_products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get drawer_products;

  /// No description provided for @drawer_coupon.
  ///
  /// In en, this message translates to:
  /// **'Coupon'**
  String get drawer_coupon;

  /// No description provided for @drawer_orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get drawer_orders;

  /// No description provided for @drawer_product_reviews.
  ///
  /// In en, this message translates to:
  /// **'Product Reviews'**
  String get drawer_product_reviews;

  /// No description provided for @drawer_shop_Settings.
  ///
  /// In en, this message translates to:
  /// **'Shop Settings'**
  String get drawer_shop_Settings;

  /// No description provided for @drawer_payment_history.
  ///
  /// In en, this message translates to:
  /// **'Payment History'**
  String get drawer_payment_history;

  /// No description provided for @drawer_withdrawal.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get drawer_withdrawal;

  /// No description provided for @drawer_commission_history.
  ///
  /// In en, this message translates to:
  /// **'Commission History'**
  String get drawer_commission_history;

  /// No description provided for @drawer_conversation.
  ///
  /// In en, this message translates to:
  /// **'Conversation'**
  String get drawer_conversation;

  /// No description provided for @drawer_profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get drawer_profile;

  /// No description provided for @drawer_logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get drawer_logout;

  /// No description provided for @drawer_upload_file.
  ///
  /// In en, this message translates to:
  /// **'File Uploads'**
  String get drawer_upload_file;

  /// No description provided for @dashboard_low_stock_products.
  ///
  /// In en, this message translates to:
  /// **'Low Stock Products'**
  String get dashboard_low_stock_products;

  /// No description provided for @dashboard_sold_out_products.
  ///
  /// In en, this message translates to:
  /// **'Sold Out Products'**
  String get dashboard_sold_out_products;

  /// No description provided for @dashboard_messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get dashboard_messages;

  /// No description provided for @dashboard_times.
  ///
  /// In en, this message translates to:
  /// **'times'**
  String get dashboard_times;

  /// No description provided for @dashboard_refund_requests.
  ///
  /// In en, this message translates to:
  /// **'Refund Requests'**
  String get dashboard_refund_requests;

  /// No description provided for @dashboard_support_tickets.
  ///
  /// In en, this message translates to:
  /// **'Support Tickets'**
  String get dashboard_support_tickets;

  /// No description provided for @dashboard_coupons.
  ///
  /// In en, this message translates to:
  /// **'Coupons'**
  String get dashboard_coupons;

  /// No description provided for @dashboard_money_withdraw.
  ///
  /// In en, this message translates to:
  /// **'Money Withdraw '**
  String get dashboard_money_withdraw;

  /// No description provided for @dashboard_payment_history.
  ///
  /// In en, this message translates to:
  /// **'Payment History'**
  String get dashboard_payment_history;

  /// No description provided for @dashboard_shop_settings.
  ///
  /// In en, this message translates to:
  /// **'Shop Settings'**
  String get dashboard_shop_settings;

  /// No description provided for @dashboard_manage_organize_your_shop.
  ///
  /// In en, this message translates to:
  /// **'Manage & organize\nyour shop.'**
  String get dashboard_manage_organize_your_shop;

  /// No description provided for @dashboard_payment_settings.
  ///
  /// In en, this message translates to:
  /// **'Payment Settings'**
  String get dashboard_payment_settings;

  /// No description provided for @dashboard_configure_your_payment_method.
  ///
  /// In en, this message translates to:
  /// **'Configure your payment\nmethod.'**
  String get dashboard_configure_your_payment_method;

  /// No description provided for @dashboard_go_to_settings.
  ///
  /// In en, this message translates to:
  /// **'Go to settings'**
  String get dashboard_go_to_settings;

  /// No description provided for @dashboard_configure_now.
  ///
  /// In en, this message translates to:
  /// **'Configure Now'**
  String get dashboard_configure_now;

  /// No description provided for @dashboard_current_package.
  ///
  /// In en, this message translates to:
  /// **'Current Package'**
  String get dashboard_current_package;

  /// No description provided for @dashboard_product_upload_limit.
  ///
  /// In en, this message translates to:
  /// **'Product Upload Limit: '**
  String get dashboard_product_upload_limit;

  /// No description provided for @dashboard_package_expires_at.
  ///
  /// In en, this message translates to:
  /// **'Package Expires at: '**
  String get dashboard_package_expires_at;

  /// No description provided for @dashboard_upgrade_package.
  ///
  /// In en, this message translates to:
  /// **'Upgrade Package'**
  String get dashboard_upgrade_package;

  /// No description provided for @dashboard_sales_stat.
  ///
  /// In en, this message translates to:
  /// **'Sales Stat'**
  String get dashboard_sales_stat;

  /// No description provided for @dashboard_category_wise_product_count.
  ///
  /// In en, this message translates to:
  /// **'Category wise product count'**
  String get dashboard_category_wise_product_count;

  /// No description provided for @dashboard_category_wise.
  ///
  /// In en, this message translates to:
  /// **'Your Categories'**
  String get dashboard_category_wise;

  /// No description provided for @dashboard_top_products.
  ///
  /// In en, this message translates to:
  /// **'Top Products'**
  String get dashboard_top_products;

  /// No description provided for @dashboard_menu_products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get dashboard_menu_products;

  /// No description provided for @dashboard_menu_orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get dashboard_menu_orders;

  /// No description provided for @dashboard_menu_account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get dashboard_menu_account;

  /// No description provided for @dashboard_menu_dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard_menu_dashboard;

  /// No description provided for @edit_coupons_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Edit Coupon'**
  String get edit_coupons_screen_title;

  /// No description provided for @general_setting_screen_name_error.
  ///
  /// In en, this message translates to:
  /// **'Shop name is required'**
  String get general_setting_screen_name_error;

  /// No description provided for @general_setting_screen_logo_error.
  ///
  /// In en, this message translates to:
  /// **'Shop logo is required'**
  String get general_setting_screen_logo_error;

  /// No description provided for @general_setting_screen_phone_error.
  ///
  /// In en, this message translates to:
  /// **'Shop phone is required'**
  String get general_setting_screen_phone_error;

  /// No description provided for @general_setting_screen_address_error.
  ///
  /// In en, this message translates to:
  /// **'Shop address is required'**
  String get general_setting_screen_address_error;

  /// No description provided for @general_setting_screen_title_error.
  ///
  /// In en, this message translates to:
  /// **'Shop title is required'**
  String get general_setting_screen_title_error;

  /// No description provided for @general_setting_screen_description_error.
  ///
  /// In en, this message translates to:
  /// **'Shop description is required'**
  String get general_setting_screen_description_error;

  /// No description provided for @iyzico_screen_pay_with_iyzico.
  ///
  /// In en, this message translates to:
  /// **'Pay with Iyzico'**
  String get iyzico_screen_pay_with_iyzico;

  /// No description provided for @login_screen_login_text.
  ///
  /// In en, this message translates to:
  /// **'login to your account'**
  String get login_screen_login_text;

  /// No description provided for @login_screen_forget_password.
  ///
  /// In en, this message translates to:
  /// **'forgot password'**
  String get login_screen_forget_password;

  /// No description provided for @login_screen_login_alert.
  ///
  /// In en, this message translates to:
  /// **'In case of any difficulties, contact with admin.'**
  String get login_screen_login_alert;

  /// No description provided for @money_withdraw_screen_pending_balance.
  ///
  /// In en, this message translates to:
  /// **'Pending Balance'**
  String get money_withdraw_screen_pending_balance;

  /// No description provided for @money_withdraw_screen_send_withdraw_request.
  ///
  /// In en, this message translates to:
  /// **'Send Withdraw Request'**
  String get money_withdraw_screen_send_withdraw_request;

  /// No description provided for @money_withdraw_screen_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get money_withdraw_screen_amount;

  /// No description provided for @money_withdraw_screen_massage.
  ///
  /// In en, this message translates to:
  /// **'Massage'**
  String get money_withdraw_screen_massage;

  /// No description provided for @map_location_screen_your_delivery_location.
  ///
  /// In en, this message translates to:
  /// **'Your delivery location . . .'**
  String get map_location_screen_your_delivery_location;

  /// No description provided for @map_location_screen_calculating.
  ///
  /// In en, this message translates to:
  /// **'Calculating...'**
  String get map_location_screen_calculating;

  /// No description provided for @map_location_screen_update_location.
  ///
  /// In en, this message translates to:
  /// **'Update location'**
  String get map_location_screen_update_location;

  /// No description provided for @nagad_screen_fetching_nagad_url.
  ///
  /// In en, this message translates to:
  /// **'Fetching nagad url ...'**
  String get nagad_screen_fetching_nagad_url;

  /// No description provided for @nagad_screen_pay_with_nagad.
  ///
  /// In en, this message translates to:
  /// **'Pay with Nagad'**
  String get nagad_screen_pay_with_nagad;

  /// No description provided for @order_list_screen_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get order_list_screen_all;

  /// No description provided for @order_list_screen_paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get order_list_screen_paid;

  /// No description provided for @order_list_screen_unpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid'**
  String get order_list_screen_unpaid;

  /// No description provided for @order_list_screen_confirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get order_list_screen_confirmed;

  /// No description provided for @order_list_screen_pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get order_list_screen_pending;

  /// No description provided for @order_list_screen_picked_up.
  ///
  /// In en, this message translates to:
  /// **'Picked Up'**
  String get order_list_screen_picked_up;

  /// No description provided for @order_list_screen_on_the_way.
  ///
  /// In en, this message translates to:
  /// **'On The Way'**
  String get order_list_screen_on_the_way;

  /// No description provided for @order_list_screen_delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get order_list_screen_delivered;

  /// No description provided for @order_list_screen_cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get order_list_screen_cancelled;

  /// No description provided for @order_list_screen_no_more_orders.
  ///
  /// In en, this message translates to:
  /// **'No More Orders'**
  String get order_list_screen_no_more_orders;

  /// No description provided for @order_list_screen_loading_more_orders.
  ///
  /// In en, this message translates to:
  /// **'Loading More order ...'**
  String get order_list_screen_loading_more_orders;

  /// No description provided for @order_list_screen_purchase_history.
  ///
  /// In en, this message translates to:
  /// **'Purchase History'**
  String get order_list_screen_purchase_history;

  /// No description provided for @order_list_screen_payment_status.
  ///
  /// In en, this message translates to:
  /// **'Payment Status'**
  String get order_list_screen_payment_status;

  /// No description provided for @order_list_screen_delivery_status.
  ///
  /// In en, this message translates to:
  /// **'Delivery Status'**
  String get order_list_screen_delivery_status;

  /// No description provided for @order_details_screen_refund_product_name.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get order_details_screen_refund_product_name;

  /// No description provided for @order_details_screen_refund_order_code.
  ///
  /// In en, this message translates to:
  /// **'Order Code'**
  String get order_details_screen_refund_order_code;

  /// No description provided for @order_details_screen_refund_reason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get order_details_screen_refund_reason;

  /// No description provided for @order_details_screen_refund_reason_empty_warning.
  ///
  /// In en, this message translates to:
  /// **'Reason cannot be empty'**
  String get order_details_screen_refund_reason_empty_warning;

  /// No description provided for @order_details_screen_refund_enter_reason.
  ///
  /// In en, this message translates to:
  /// **'Enter Reason'**
  String get order_details_screen_refund_enter_reason;

  /// No description provided for @order_details_screen_refund_snackbar_show_request_list.
  ///
  /// In en, this message translates to:
  /// **'Show Request List'**
  String get order_details_screen_refund_snackbar_show_request_list;

  /// No description provided for @order_details_screen_ordered_product.
  ///
  /// In en, this message translates to:
  /// **'Ordered Product'**
  String get order_details_screen_ordered_product;

  /// No description provided for @order_details_screen_no_item_ordered.
  ///
  /// In en, this message translates to:
  /// **'No items are ordered'**
  String get order_details_screen_no_item_ordered;

  /// No description provided for @order_details_screen_sub_total.
  ///
  /// In en, this message translates to:
  /// **'SUB TOTAL'**
  String get order_details_screen_sub_total;

  /// No description provided for @order_details_screen_tax.
  ///
  /// In en, this message translates to:
  /// **'TAX'**
  String get order_details_screen_tax;

  /// No description provided for @order_details_screen_shipping_cost.
  ///
  /// In en, this message translates to:
  /// **'SHIPPING COST'**
  String get order_details_screen_shipping_cost;

  /// No description provided for @order_details_screen_discount.
  ///
  /// In en, this message translates to:
  /// **'DISCOUNT'**
  String get order_details_screen_discount;

  /// No description provided for @order_details_screen_grand_total.
  ///
  /// In en, this message translates to:
  /// **'GRAND TOTAL'**
  String get order_details_screen_grand_total;

  /// No description provided for @order_details_screen_timeline_tile_order_placed.
  ///
  /// In en, this message translates to:
  /// **'Order placed'**
  String get order_details_screen_timeline_tile_order_placed;

  /// No description provided for @order_details_screen_timeline_tile_confirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get order_details_screen_timeline_tile_confirmed;

  /// No description provided for @order_details_screen_timeline_tile_on_delivery.
  ///
  /// In en, this message translates to:
  /// **'On Delivery'**
  String get order_details_screen_timeline_tile_on_delivery;

  /// No description provided for @order_details_screen_timeline_tile_delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get order_details_screen_timeline_tile_delivered;

  /// No description provided for @order_details_screen_order_code.
  ///
  /// In en, this message translates to:
  /// **'Order Code'**
  String get order_details_screen_order_code;

  /// No description provided for @order_details_screen_shipping_method.
  ///
  /// In en, this message translates to:
  /// **'Shipping Method'**
  String get order_details_screen_shipping_method;

  /// No description provided for @order_details_screen_order_date.
  ///
  /// In en, this message translates to:
  /// **'Order Date'**
  String get order_details_screen_order_date;

  /// No description provided for @order_details_screen_payment_method.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get order_details_screen_payment_method;

  /// No description provided for @order_details_screen_payment_status.
  ///
  /// In en, this message translates to:
  /// **'Payment Status'**
  String get order_details_screen_payment_status;

  /// No description provided for @order_details_screen_delivery_status.
  ///
  /// In en, this message translates to:
  /// **'Delivery Status'**
  String get order_details_screen_delivery_status;

  /// No description provided for @order_details_screen_shipping_address.
  ///
  /// In en, this message translates to:
  /// **'Shipping Address'**
  String get order_details_screen_shipping_address;

  /// No description provided for @order_details_screen_total_amount.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get order_details_screen_total_amount;

  /// No description provided for @order_details_screen_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get order_details_screen_name;

  /// No description provided for @order_details_screen_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get order_details_screen_email;

  /// No description provided for @order_details_screen_address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get order_details_screen_address;

  /// No description provided for @order_details_screen_city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get order_details_screen_city;

  /// No description provided for @order_details_screen_state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get order_details_screen_state;

  /// No description provided for @order_details_screen_country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get order_details_screen_country;

  /// No description provided for @order_details_screen_phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get order_details_screen_phone;

  /// No description provided for @order_details_screen_postal_code.
  ///
  /// In en, this message translates to:
  /// **'Postal code'**
  String get order_details_screen_postal_code;

  /// No description provided for @order_details_screen_item.
  ///
  /// In en, this message translates to:
  /// **'item'**
  String get order_details_screen_item;

  /// No description provided for @order_details_screen_ask_for_refund.
  ///
  /// In en, this message translates to:
  /// **'Ask For Refund'**
  String get order_details_screen_ask_for_refund;

  /// No description provided for @order_details_screen_refund_status.
  ///
  /// In en, this message translates to:
  /// **'Refund Status'**
  String get order_details_screen_refund_status;

  /// No description provided for @order_details_screen_order_details.
  ///
  /// In en, this message translates to:
  /// **'Order Details'**
  String get order_details_screen_order_details;

  /// No description provided for @order_details_screen_make_offline_payment.
  ///
  /// In en, this message translates to:
  /// **'Make Offline Payment'**
  String get order_details_screen_make_offline_payment;

  /// No description provided for @offline_screen_amount_name_trxid_warning.
  ///
  /// In en, this message translates to:
  /// **'Amount,Name and Transaction Id are necessary'**
  String get offline_screen_amount_name_trxid_warning;

  /// No description provided for @offline_screen_photo_warning.
  ///
  /// In en, this message translates to:
  /// **'Photo proof is necessary'**
  String get offline_screen_photo_warning;

  /// No description provided for @offline_screen_offline_payment.
  ///
  /// In en, this message translates to:
  /// **'Offline Payment'**
  String get offline_screen_offline_payment;

  /// No description provided for @offline_screen_fields_mandatory.
  ///
  /// In en, this message translates to:
  /// **'All * marked fields are mandatory'**
  String get offline_screen_fields_mandatory;

  /// No description provided for @offline_screen_fill_up_necessary_info.
  ///
  /// In en, this message translates to:
  /// **'Correctly fill-up the necessary information. Later you cannot edit or re-submit the form'**
  String get offline_screen_fill_up_necessary_info;

  /// No description provided for @offline_screen_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get offline_screen_amount;

  /// No description provided for @offline_screen_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get offline_screen_name;

  /// No description provided for @offline_screen_transaction_id.
  ///
  /// In en, this message translates to:
  /// **'Transaction Id'**
  String get offline_screen_transaction_id;

  /// No description provided for @offline_screen_photo_proof.
  ///
  /// In en, this message translates to:
  /// **'Photo Proof'**
  String get offline_screen_photo_proof;

  /// No description provided for @offline_screen_only_image_file_allowed.
  ///
  /// In en, this message translates to:
  /// **'only image file allowed'**
  String get offline_screen_only_image_file_allowed;

  /// No description provided for @package_upgrade_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Premium Package for Seller'**
  String get package_upgrade_screen_title;

  /// No description provided for @package_upgrade_screen_product_upload_limit.
  ///
  /// In en, this message translates to:
  /// **'Product Upload Limit'**
  String get package_upgrade_screen_product_upload_limit;

  /// No description provided for @package_upgrade_screen_days.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get package_upgrade_screen_days;

  /// No description provided for @package_upgrade_screen_payment_type.
  ///
  /// In en, this message translates to:
  /// **'Select Payment Type'**
  String get package_upgrade_screen_payment_type;

  /// No description provided for @package_upgrade_screen_payment_option.
  ///
  /// In en, this message translates to:
  /// **'Select Payment Option'**
  String get package_upgrade_screen_payment_option;

  /// No description provided for @password_forget_screen_email_warning.
  ///
  /// In en, this message translates to:
  /// **'Enter email'**
  String get password_forget_screen_email_warning;

  /// No description provided for @password_forget_screen_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get password_forget_screen_email;

  /// No description provided for @password_otp_screen_code_warning.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get password_otp_screen_code_warning;

  /// No description provided for @password_otp_screen_password_warning.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get password_otp_screen_password_warning;

  /// No description provided for @password_otp_screen_password_confirm_warning.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get password_otp_screen_password_confirm_warning;

  /// No description provided for @password_otp_screen_password_match_warning.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get password_otp_screen_password_match_warning;

  /// No description provided for @password_otp_screen_enter_the_code_sent.
  ///
  /// In en, this message translates to:
  /// **'Enter the code sent'**
  String get password_otp_screen_enter_the_code_sent;

  /// No description provided for @password_otp_screen_enter_verification_code_to_email.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code that sent to your email recently.'**
  String get password_otp_screen_enter_verification_code_to_email;

  /// No description provided for @password_otp_screen_enter_verification_code_to_phone.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code that sent to your phone recently.'**
  String get password_otp_screen_enter_verification_code_to_phone;

  /// No description provided for @password_otp_screen_password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password_otp_screen_password;

  /// No description provided for @password_otp_screen_password_length_warning.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least 6 characters'**
  String get password_otp_screen_password_length_warning;

  /// No description provided for @password_otp_screen_password_length_recommendation.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least 6 characters'**
  String get password_otp_screen_password_length_recommendation;

  /// No description provided for @password_otp_screen_retype_password.
  ///
  /// In en, this message translates to:
  /// **'Retype Password'**
  String get password_otp_screen_retype_password;

  /// No description provided for @password_otp_screen_reset_password.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get password_otp_screen_reset_password;

  /// No description provided for @password_otp_screen_resend_code.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get password_otp_screen_resend_code;

  /// No description provided for @password_forget_screen_info.
  ///
  /// In en, this message translates to:
  /// **'We will send you a OTP code if the mail id is correct.'**
  String get password_forget_screen_info;

  /// No description provided for @payment_setting_screen_bank_payment.
  ///
  /// In en, this message translates to:
  /// **'Bank payment'**
  String get payment_setting_screen_bank_payment;

  /// No description provided for @payment_setting_screen_cash_payment.
  ///
  /// In en, this message translates to:
  /// **'Cash payment'**
  String get payment_setting_screen_cash_payment;

  /// No description provided for @payment_setting_screen_bank_name.
  ///
  /// In en, this message translates to:
  /// **'Bank Name'**
  String get payment_setting_screen_bank_name;

  /// No description provided for @payment_setting_screen_bank_account_name.
  ///
  /// In en, this message translates to:
  /// **'Bank account name'**
  String get payment_setting_screen_bank_account_name;

  /// No description provided for @payment_setting_screen_bank_account_number.
  ///
  /// In en, this message translates to:
  /// **'Bank account number'**
  String get payment_setting_screen_bank_account_number;

  /// No description provided for @payment_setting_screen_bank_routing_number.
  ///
  /// In en, this message translates to:
  /// **'Bank Routing Number'**
  String get payment_setting_screen_bank_routing_number;

  /// No description provided for @paypal_screen_fetching_paypal_url.
  ///
  /// In en, this message translates to:
  /// **'Fetching paypal url ...'**
  String get paypal_screen_fetching_paypal_url;

  /// No description provided for @paypal_screen_pay_with_paypal.
  ///
  /// In en, this message translates to:
  /// **'Pay with Paypal'**
  String get paypal_screen_pay_with_paypal;

  /// No description provided for @paystack_screen_pay_with_paystack.
  ///
  /// In en, this message translates to:
  /// **'Pay with Paystack'**
  String get paystack_screen_pay_with_paystack;

  /// No description provided for @paytm_screen_pay_with_paytm.
  ///
  /// In en, this message translates to:
  /// **'Pay with Paytm'**
  String get paytm_screen_pay_with_paytm;

  /// No description provided for @product_screen_all_products.
  ///
  /// In en, this message translates to:
  /// **'All Products'**
  String get product_screen_all_products;

  /// No description provided for @product_screen_products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get product_screen_products;

  /// No description provided for @product_screen_sellers.
  ///
  /// In en, this message translates to:
  /// **'Sellers'**
  String get product_screen_sellers;

  /// No description provided for @product_screen_upgrade_package.
  ///
  /// In en, this message translates to:
  /// **'Upgrade Package'**
  String get product_screen_upgrade_package;

  /// No description provided for @product_screen_brands.
  ///
  /// In en, this message translates to:
  /// **'Brands'**
  String get product_screen_brands;

  /// No description provided for @product_screen_categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get product_screen_categories;

  /// No description provided for @product_screen_remaining_uploads.
  ///
  /// In en, this message translates to:
  /// **'Remaining Uploads'**
  String get product_screen_remaining_uploads;

  /// No description provided for @product_screen_add_new_product.
  ///
  /// In en, this message translates to:
  /// **'Add New Product'**
  String get product_screen_add_new_product;

  /// No description provided for @product_screen_reviews.
  ///
  /// In en, this message translates to:
  /// **'All Review'**
  String get product_screen_reviews;

  /// No description provided for @profile_edit_screen_name_warning.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get profile_edit_screen_name_warning;

  /// No description provided for @profile_edit_screen_email_warning.
  ///
  /// In en, this message translates to:
  /// **'Enter email'**
  String get profile_edit_screen_email_warning;

  /// No description provided for @profile_edit_screen_phone_warning.
  ///
  /// In en, this message translates to:
  /// **'Enter phone number'**
  String get profile_edit_screen_phone_warning;

  /// No description provided for @profile_edit_screen_password_warning.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get profile_edit_screen_password_warning;

  /// No description provided for @profile_edit_screen_password_confirm_warning.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get profile_edit_screen_password_confirm_warning;

  /// No description provided for @profile_edit_screen_password_length_warning.
  ///
  /// In en, this message translates to:
  /// **'Password must contain atleast 6 characters'**
  String get profile_edit_screen_password_length_warning;

  /// No description provided for @profile_edit_screen_password_match_warning.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get profile_edit_screen_password_match_warning;

  /// No description provided for @profile_edit_screen_password_length_recommendation.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least 6 characters'**
  String get profile_edit_screen_password_length_recommendation;

  /// No description provided for @profile_edit_screen_login_warning.
  ///
  /// In en, this message translates to:
  /// **'Please log in to see the profile'**
  String get profile_edit_screen_login_warning;

  /// No description provided for @profile_edit_screen_basic_information.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get profile_edit_screen_basic_information;

  /// No description provided for @profile_edit_screen_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profile_edit_screen_name;

  /// No description provided for @profile_edit_screen_password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get profile_edit_screen_password;

  /// No description provided for @profile_edit_screen_retype_password.
  ///
  /// In en, this message translates to:
  /// **'Retype Password'**
  String get profile_edit_screen_retype_password;

  /// No description provided for @profile_edit_screen_btn_update_profile.
  ///
  /// In en, this message translates to:
  /// **'Update Profile'**
  String get profile_edit_screen_btn_update_profile;

  /// No description provided for @profile_edit_screen_edit_profile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get profile_edit_screen_edit_profile;

  /// No description provided for @razorpay_screen_pay_with_razorpay.
  ///
  /// In en, this message translates to:
  /// **'Pay with Razorpay'**
  String get razorpay_screen_pay_with_razorpay;

  /// No description provided for @sslcommerz_screen_fetching_sslcommerz_url.
  ///
  /// In en, this message translates to:
  /// **'Fetching sslcommerz url ...'**
  String get sslcommerz_screen_fetching_sslcommerz_url;

  /// No description provided for @sslcommerz_screen_pay_with_sslcommerz.
  ///
  /// In en, this message translates to:
  /// **'Pay with Sslcommerz'**
  String get sslcommerz_screen_pay_with_sslcommerz;

  /// No description provided for @shop_setting_screen_general_setting.
  ///
  /// In en, this message translates to:
  /// **'General Setting'**
  String get shop_setting_screen_general_setting;

  /// No description provided for @shop_setting_screen_delivery_boy_pickup_point.
  ///
  /// In en, this message translates to:
  /// **'Delivery boy pickup point'**
  String get shop_setting_screen_delivery_boy_pickup_point;

  /// No description provided for @shop_setting_screen_banner_settings.
  ///
  /// In en, this message translates to:
  /// **'Banner settings'**
  String get shop_setting_screen_banner_settings;

  /// No description provided for @shop_setting_screen_social_media_link.
  ///
  /// In en, this message translates to:
  /// **'Social media link'**
  String get shop_setting_screen_social_media_link;

  /// No description provided for @shop_social_media_setting_screen_facebook.
  ///
  /// In en, this message translates to:
  /// **'Facebook'**
  String get shop_social_media_setting_screen_facebook;

  /// No description provided for @shop_social_media_setting_screen_instagram.
  ///
  /// In en, this message translates to:
  /// **'Instagram'**
  String get shop_social_media_setting_screen_instagram;

  /// No description provided for @shop_social_media_setting_screen_twitter.
  ///
  /// In en, this message translates to:
  /// **'Twitter'**
  String get shop_social_media_setting_screen_twitter;

  /// No description provided for @shop_social_media_setting_screen_google.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get shop_social_media_setting_screen_google;

  /// No description provided for @shop_social_media_setting_screen_youtube.
  ///
  /// In en, this message translates to:
  /// **'Youtube'**
  String get shop_social_media_setting_screen_youtube;

  /// No description provided for @shop_general_setting_screen_shop_name.
  ///
  /// In en, this message translates to:
  /// **'Shop Name'**
  String get shop_general_setting_screen_shop_name;

  /// No description provided for @shop_general_setting_screen_shop_logo.
  ///
  /// In en, this message translates to:
  /// **'Shop logo'**
  String get shop_general_setting_screen_shop_logo;

  /// No description provided for @shop_general_setting_screen_shop_address.
  ///
  /// In en, this message translates to:
  /// **'Shop address'**
  String get shop_general_setting_screen_shop_address;

  /// No description provided for @shop_general_setting_screen_shop_phone.
  ///
  /// In en, this message translates to:
  /// **'Shop phone'**
  String get shop_general_setting_screen_shop_phone;

  /// No description provided for @shop_general_setting_screen_shop_title.
  ///
  /// In en, this message translates to:
  /// **'Shop title'**
  String get shop_general_setting_screen_shop_title;

  /// No description provided for @shop_general_setting_screen_shop_description.
  ///
  /// In en, this message translates to:
  /// **'Shop description'**
  String get shop_general_setting_screen_shop_description;

  /// No description provided for @shop_banner_setting_screen_banner.
  ///
  /// In en, this message translates to:
  /// **'Banner (1500 x 450)'**
  String get shop_banner_setting_screen_banner;

  /// No description provided for @shop_banner_setting_screen_error.
  ///
  /// In en, this message translates to:
  /// **'Shop banner image is required.'**
  String get shop_banner_setting_screen_error;

  /// No description provided for @shop_banner_setting_screen_banner_file_des.
  ///
  /// In en, this message translates to:
  /// **'BWe had to limit height to maintain consistency. In some device both side of the banner might be cropped for height limitation.'**
  String get shop_banner_setting_screen_banner_file_des;

  /// No description provided for @support_ticket_screen_create_a_Ticket.
  ///
  /// In en, this message translates to:
  /// **'Create a Ticket'**
  String get support_ticket_screen_create_a_Ticket;

  /// No description provided for @support_ticket_screen_damaged_product.
  ///
  /// In en, this message translates to:
  /// **'Damaged Product'**
  String get support_ticket_screen_damaged_product;

  /// No description provided for @support_ticket_screen_options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get support_ticket_screen_options;

  /// No description provided for @support_ticket_screen_view_details.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get support_ticket_screen_view_details;

  /// No description provided for @map_location_screen_pick_here.
  ///
  /// In en, this message translates to:
  /// **'Pick Here'**
  String get map_location_screen_pick_here;

  /// No description provided for @stripe_screen_pay_with_stripe.
  ///
  /// In en, this message translates to:
  /// **'Pay with Stripe'**
  String get stripe_screen_pay_with_stripe;

  /// No description provided for @upload_file_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Upload File'**
  String get upload_file_screen_title;

  /// No description provided for @withdraw_req_screen_message_error.
  ///
  /// In en, this message translates to:
  /// **'Message is invalid'**
  String get withdraw_req_screen_message_error;

  /// No description provided for @withdraw_req_screen_amount_error.
  ///
  /// In en, this message translates to:
  /// **'Amount is invalid'**
  String get withdraw_req_screen_amount_error;

  /// No description provided for @inquiries.
  ///
  /// In en, this message translates to:
  /// **'Inquiries'**
  String get inquiries;

  /// No description provided for @inquiryFor.
  ///
  /// In en, this message translates to:
  /// **'Inquiry for'**
  String get inquiryFor;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @noInquiriesFound.
  ///
  /// In en, this message translates to:
  /// **'No Inquiries found'**
  String get noInquiriesFound;

  /// No description provided for @phoneNumberNotFound.
  ///
  /// In en, this message translates to:
  /// **'Phone number not found'**
  String get phoneNumberNotFound;

  /// No description provided for @product_add_screen_save_n_unpublished.
  ///
  /// In en, this message translates to:
  /// **'Save & Unpublish'**
  String get product_add_screen_save_n_unpublished;

  /// No description provided for @product_add_screen_save_n_publish.
  ///
  /// In en, this message translates to:
  /// **'Save & Publish'**
  String get product_add_screen_save_n_publish;

  /// No description provided for @product_add_screen_general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get product_add_screen_general;

  /// No description provided for @product_add_screen_media.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get product_add_screen_media;

  /// No description provided for @product_add_screen_price_n_Stock.
  ///
  /// In en, this message translates to:
  /// **'Price & Stock'**
  String get product_add_screen_price_n_Stock;

  /// No description provided for @product_add_screen_seo.
  ///
  /// In en, this message translates to:
  /// **'SEO'**
  String get product_add_screen_seo;

  /// No description provided for @product_add_screen_shipping.
  ///
  /// In en, this message translates to:
  /// **'Shipping'**
  String get product_add_screen_shipping;

  /// No description provided for @product_add_screen_marketing.
  ///
  /// In en, this message translates to:
  /// **'Marketing'**
  String get product_add_screen_marketing;

  /// No description provided for @product_add_screen_product_information.
  ///
  /// In en, this message translates to:
  /// **'Product Information'**
  String get product_add_screen_product_information;

  /// No description provided for @product_add_screen_product_name.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get product_add_screen_product_name;

  /// No description provided for @product_add_screen_product_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get product_add_screen_product_name_hint;

  /// No description provided for @product_add_screen_category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get product_add_screen_category;

  /// No description provided for @product_add_screen_brand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get product_add_screen_brand;

  /// No description provided for @product_add_screen_unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get product_add_screen_unit;

  /// No description provided for @product_add_screen_unit_hint.
  ///
  /// In en, this message translates to:
  /// **'Unit (e.g. KG, Pc etc)'**
  String get product_add_screen_unit_hint;

  /// No description provided for @product_add_screen_weight.
  ///
  /// In en, this message translates to:
  /// **'Weight (In Kg)'**
  String get product_add_screen_weight;

  /// No description provided for @product_add_screen_weight_hint.
  ///
  /// In en, this message translates to:
  /// **'0.0'**
  String get product_add_screen_weight_hint;

  /// No description provided for @product_add_screen_minimum_purchase_quantity.
  ///
  /// In en, this message translates to:
  /// **'Minimum Purchase Quantity'**
  String get product_add_screen_minimum_purchase_quantity;

  /// No description provided for @product_add_screen_minimum_purchase_quantity_hint.
  ///
  /// In en, this message translates to:
  /// **'1'**
  String get product_add_screen_minimum_purchase_quantity_hint;

  /// No description provided for @product_add_screen_tags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get product_add_screen_tags;

  /// No description provided for @product_add_screen_tags_hint.
  ///
  /// In en, this message translates to:
  /// **'Type and hit enter to add a tag'**
  String get product_add_screen_tags_hint;

  /// No description provided for @product_add_screen_barcode.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get product_add_screen_barcode;

  /// No description provided for @product_add_screen_refundable.
  ///
  /// In en, this message translates to:
  /// **'Refundable'**
  String get product_add_screen_refundable;

  /// No description provided for @product_add_screen_product_description.
  ///
  /// In en, this message translates to:
  /// **'Product Description'**
  String get product_add_screen_product_description;

  /// No description provided for @product_add_screen_description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get product_add_screen_description;

  /// No description provided for @product_add_screen_cash_on_delivery.
  ///
  /// In en, this message translates to:
  /// **'Cash on Delivery'**
  String get product_add_screen_cash_on_delivery;

  /// No description provided for @product_add_screen_status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get product_add_screen_status;

  /// No description provided for @product_add_screen_vat_n_tax.
  ///
  /// In en, this message translates to:
  /// **'Vat & Tax'**
  String get product_add_screen_vat_n_tax;

  /// No description provided for @product_add_screen_tax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get product_add_screen_tax;

  /// No description provided for @product_add_screen_vat.
  ///
  /// In en, this message translates to:
  /// **'Vat'**
  String get product_add_screen_vat;

  /// No description provided for @product_add_screen_product_Images.
  ///
  /// In en, this message translates to:
  /// **'Product Images'**
  String get product_add_screen_product_Images;

  /// No description provided for @product_add_screen_gallery_images.
  ///
  /// In en, this message translates to:
  /// **'Gallery Images (600x600)'**
  String get product_add_screen_gallery_images;

  /// No description provided for @product_add_screen_gallery_image_message.
  ///
  /// In en, this message translates to:
  /// **'These images are visible in product details page gallery. Use 600x600 sizes images.'**
  String get product_add_screen_gallery_image_message;

  /// No description provided for @product_add_screen_thumbnail_image.
  ///
  /// In en, this message translates to:
  /// **'Thumbnail Image (300x300)'**
  String get product_add_screen_thumbnail_image;

  /// No description provided for @product_add_screen_thumbnail_image_message.
  ///
  /// In en, this message translates to:
  /// **'These images are visible in all products box. Use 300x300 size image. Keep some blank space around main object of your image as we had to crop some edge in different devices to make it responsive. '**
  String get product_add_screen_thumbnail_image_message;

  /// No description provided for @product_add_screen_product_videos.
  ///
  /// In en, this message translates to:
  /// **'Product Videos'**
  String get product_add_screen_product_videos;

  /// No description provided for @product_add_screen_video_provider.
  ///
  /// In en, this message translates to:
  /// **'Video Provider'**
  String get product_add_screen_video_provider;

  /// No description provided for @product_add_screen_video_link.
  ///
  /// In en, this message translates to:
  /// **'Video Link'**
  String get product_add_screen_video_link;

  /// No description provided for @product_add_screen_video_link_hint.
  ///
  /// In en, this message translates to:
  /// **'Video Link'**
  String get product_add_screen_video_link_hint;

  /// No description provided for @product_add_screen_video_link_message.
  ///
  /// In en, this message translates to:
  /// **'Use proper link without extra parameter. Don\'t use short share link/embedded iframe code.'**
  String get product_add_screen_video_link_message;

  /// No description provided for @product_add_screen_pdf_description.
  ///
  /// In en, this message translates to:
  /// **'PDF Description'**
  String get product_add_screen_pdf_description;

  /// No description provided for @product_add_screen_pdf_specification.
  ///
  /// In en, this message translates to:
  /// **'PDF Specification'**
  String get product_add_screen_pdf_specification;

  /// No description provided for @product_add_screen_product_variation.
  ///
  /// In en, this message translates to:
  /// **'Product Variation'**
  String get product_add_screen_product_variation;

  /// No description provided for @product_add_screen_colors.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get product_add_screen_colors;

  /// No description provided for @product_add_screen_attributes_message.
  ///
  /// In en, this message translates to:
  /// **'Choose the attributes of this product and then input values of each attribute'**
  String get product_add_screen_attributes_message;

  /// No description provided for @product_add_screen_product_price_stock.
  ///
  /// In en, this message translates to:
  /// **'Product Price + Stock'**
  String get product_add_screen_product_price_stock;

  /// No description provided for @product_add_screen_unit_price.
  ///
  /// In en, this message translates to:
  /// **'Unit Price'**
  String get product_add_screen_unit_price;

  /// No description provided for @product_add_screen_discount_date_range.
  ///
  /// In en, this message translates to:
  /// **'Discount Date Range'**
  String get product_add_screen_discount_date_range;

  /// No description provided for @product_add_screen_set_point.
  ///
  /// In en, this message translates to:
  /// **'Set Point'**
  String get product_add_screen_set_point;

  /// No description provided for @product_add_screen_quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get product_add_screen_quantity;

  /// No description provided for @product_add_screen_sku.
  ///
  /// In en, this message translates to:
  /// **'SKU'**
  String get product_add_screen_sku;

  /// No description provided for @product_add_screen_external_link.
  ///
  /// In en, this message translates to:
  /// **'External Link'**
  String get product_add_screen_external_link;

  /// No description provided for @product_add_screen_external_link_message.
  ///
  /// In en, this message translates to:
  /// **'Leave it blank if you do not use external site link'**
  String get product_add_screen_external_link_message;

  /// No description provided for @product_add_screen_external_link_button_text.
  ///
  /// In en, this message translates to:
  /// **'External Link Button Text'**
  String get product_add_screen_external_link_button_text;

  /// No description provided for @product_add_screen_external_link_button_text_message.
  ///
  /// In en, this message translates to:
  /// **'Leave it blank if you do not use external site link'**
  String get product_add_screen_external_link_button_text_message;

  /// No description provided for @product_add_screen_low_stock_quantity_warning.
  ///
  /// In en, this message translates to:
  /// **'Low Stock Quantity Warning'**
  String get product_add_screen_low_stock_quantity_warning;

  /// No description provided for @product_add_screen_stock_visibility_state.
  ///
  /// In en, this message translates to:
  /// **'Stock Visibility State'**
  String get product_add_screen_stock_visibility_state;

  /// No description provided for @product_add_screen_show_stock_quantity.
  ///
  /// In en, this message translates to:
  /// **'Show Stock Quantity'**
  String get product_add_screen_show_stock_quantity;

  /// No description provided for @product_add_screen_show_stock_with_text_only.
  ///
  /// In en, this message translates to:
  /// **'Show Stock With Text Only'**
  String get product_add_screen_show_stock_with_text_only;

  /// No description provided for @product_add_screen_hide_stock.
  ///
  /// In en, this message translates to:
  /// **'Hide Stock'**
  String get product_add_screen_hide_stock;

  /// No description provided for @product_add_screen_seo_meta_tags.
  ///
  /// In en, this message translates to:
  /// **'SEO Meta Tags'**
  String get product_add_screen_seo_meta_tags;

  /// No description provided for @product_add_screen_meta_title.
  ///
  /// In en, this message translates to:
  /// **'Meta Title'**
  String get product_add_screen_meta_title;

  /// No description provided for @product_add_screen_meta_image.
  ///
  /// In en, this message translates to:
  /// **'Meta Image'**
  String get product_add_screen_meta_image;

  /// No description provided for @product_add_screen_slug.
  ///
  /// In en, this message translates to:
  /// **'Slug'**
  String get product_add_screen_slug;

  /// No description provided for @product_add_screen_shipping_configuration.
  ///
  /// In en, this message translates to:
  /// **'Shipping Configuration'**
  String get product_add_screen_shipping_configuration;

  /// No description provided for @product_add_screen_free_shipping.
  ///
  /// In en, this message translates to:
  /// **'Free Shipping'**
  String get product_add_screen_free_shipping;

  /// No description provided for @product_add_screen_flat_rate.
  ///
  /// In en, this message translates to:
  /// **'Flat Rate'**
  String get product_add_screen_flat_rate;

  /// No description provided for @product_add_screen_is_product_quantity_multiply.
  ///
  /// In en, this message translates to:
  /// **'Is Product Quantity Multiply'**
  String get product_add_screen_is_product_quantity_multiply;

  /// No description provided for @product_add_screen_estimate_shipping_time.
  ///
  /// In en, this message translates to:
  /// **'Estimate Shipping Time'**
  String get product_add_screen_estimate_shipping_time;

  /// No description provided for @product_add_screen_shipping_days.
  ///
  /// In en, this message translates to:
  /// **'Shipping Days'**
  String get product_add_screen_shipping_days;

  /// No description provided for @product_add_screen_featured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get product_add_screen_featured;

  /// No description provided for @product_add_screen_todays_deal.
  ///
  /// In en, this message translates to:
  /// **'Todays Deal'**
  String get product_add_screen_todays_deal;

  /// No description provided for @product_add_screen_flash_deal.
  ///
  /// In en, this message translates to:
  /// **'Flash Deal'**
  String get product_add_screen_flash_deal;

  /// No description provided for @product_add_screen_add_to_flash.
  ///
  /// In en, this message translates to:
  /// **'Add To Flash'**
  String get product_add_screen_add_to_flash;

  /// No description provided for @product_add_screen_discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get product_add_screen_discount;

  /// No description provided for @product_add_screen_discount_type.
  ///
  /// In en, this message translates to:
  /// **'Discount Type'**
  String get product_add_screen_discount_type;

  /// No description provided for @product_add_screen_select_date.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get product_add_screen_select_date;

  /// No description provided for @product_add_screen_variant_price.
  ///
  /// In en, this message translates to:
  /// **'Variant Price'**
  String get product_add_screen_variant_price;

  /// No description provided for @product_add_screen_attributes.
  ///
  /// In en, this message translates to:
  /// **'Attributes'**
  String get product_add_screen_attributes;

  /// No description provided for @product_add_screen_shipping_cost.
  ///
  /// In en, this message translates to:
  /// **'Shipping cost'**
  String get product_add_screen_shipping_cost;

  /// No description provided for @product_add_screen_youtube.
  ///
  /// In en, this message translates to:
  /// **'Youtube'**
  String get product_add_screen_youtube;

  /// No description provided for @product_add_screen_dailymotion.
  ///
  /// In en, this message translates to:
  /// **'Dailymotion'**
  String get product_add_screen_dailymotion;

  /// No description provided for @product_add_screen_vimeo.
  ///
  /// In en, this message translates to:
  /// **'Vimeo'**
  String get product_add_screen_vimeo;

  /// No description provided for @product_add_screen_.
  ///
  /// In en, this message translates to:
  /// **''**
  String get product_add_screen_;

  /// No description provided for @product_update_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Update Product'**
  String get product_update_screen_title;

  /// No description provided for @product_update_screen_.
  ///
  /// In en, this message translates to:
  /// **''**
  String get product_update_screen_;

  /// No description provided for @common_update_now.
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get common_update_now;

  /// No description provided for @profile_phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get profile_phone;

  /// No description provided for @please_enter_phone.
  ///
  /// In en, this message translates to:
  /// **'Please enter phone'**
  String get please_enter_phone;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
