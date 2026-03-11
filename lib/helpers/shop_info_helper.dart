
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_seller_app/repositories/shop_repository.dart';

class ShopInfoHelper {
  Future<void> setShopInfo() async {
    var _shopInfo = await ShopRepository().getShopInfo();

    shop_name.$ = _shopInfo.shopInfo?.name ?? '';
    await shop_name.save();

    shop_logo.$ = _shopInfo.shopInfo?.logo ?? '';
    await shop_logo.save();

    seller_email.$ = _shopInfo.shopInfo?.email ?? '';
    await seller_email.save();

    shop_rating.$ = _shopInfo.shopInfo?.rating.toString() ?? '';
    await shop_rating.save();

    shop_verify.$ = _shopInfo.shopInfo?.verified ?? false;
    shop_verify.save();

    shop_lat.$ = _shopInfo.shopInfo?.lattitude ?? 0.0;
    await shop_lat.save();

    shop_long.$ = _shopInfo.shopInfo?.longitude ?? 0.0;
    await shop_long.save();

    sellerPackageId.$ = _shopInfo.shopInfo?.sellerPackageId ?? "";
    await sellerPackageId.save();
  }

  static loadShopInfo() {
    shop_name.load();

    shop_logo.load();

    seller_email.load();

    shop_rating.load();

    shop_verify.load();
  }
}
