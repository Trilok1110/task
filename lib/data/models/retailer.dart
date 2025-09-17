class Retailer {
  final int id;
  final String type;
  final String businessName;
  final String businessType;
  final String gstNo;
  final String address;
  final String pincode;
  final String name;
  final String mobile;
  final String state;
  final String city;
  final String regionId;
  final String areaId;
  final String appPk;
  final String image;
  final String bankAccountId;
  final String isApproved;
  final String openTime;
  final String closeTime;
  final String parentId;
  final String isAsync;
  final String brands;
  final String isDelete;

  Retailer({
    required this.id,
    required this.type,
    required this.businessName,
    required this.businessType,
    required this.gstNo,
    required this.address,
    required this.pincode,
    required this.name,
    required this.mobile,
    required this.state,
    required this.city,
    required this.regionId,
    required this.areaId,
    required this.appPk,
    required this.image,
    required this.bankAccountId,
    required this.isApproved,
    required this.openTime,
    required this.closeTime,
    required this.parentId,
    required this.isAsync,
    required this.brands,
    required this.isDelete,
  });

  factory Retailer.fromJson(Map<String, dynamic> json) {
    return Retailer(
      id: int.parse(json['id'].toString()),
      type: json['type'] ?? '',
      businessName: json['business_name'] ?? '',
      businessType: json['business_type'] ?? '',
      gstNo: json['gst_no'] ?? '',
      address: json['address'] ?? '',
      pincode: json['pincode'] ?? '',
      name: json['name'] ?? '',
      mobile: json['mobile'] ?? '',
      state: json['state'] ?? '',
      city: json['city'] ?? '',
      regionId: json['region_id'] ?? '',
      areaId: json['area_id'] ?? '',
      appPk: json['app_pk'] ?? '',
      image: json['image'] ?? '',
      bankAccountId: json['bank_account_id'] ?? '',
      isApproved: json['isApproved'] ?? json['is_approved'] ?? '0', // ✅ handle both
      openTime: json['open_time'] ?? '00:00',
      closeTime: json['close_time'] ?? '00:00',
      parentId: json['parent_id'] ?? '0',
      isAsync: json['is_async'] ?? '0',
      brands: json['brands'] ?? '',
      isDelete: json['is_delete'] ?? '0',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id.toString(),
      'type': type,
      'business_name': businessName,
      'business_type': businessType,
      'gst_no': gstNo,
      'address': address,
      'pincode': pincode,
      'name': name,
      'mobile': mobile,
      'state': state,
      'city': city,
      'region_id': regionId,
      'area_id': areaId,
      'app_pk': appPk,
      'image': image,
      'bank_account_id': bankAccountId,
      'is_approved': isApproved,
      'open_time': openTime,
      'close_time': closeTime,
      'parent_id': parentId,
      'is_async': isAsync,
      'brands': brands,
      'is_delete': isDelete,
    };
  }
}