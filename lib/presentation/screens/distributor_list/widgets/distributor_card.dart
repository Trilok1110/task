import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../../data/models/distributor.dart';
import '../../../../data/models/retailer.dart';

class DistributorCard extends StatelessWidget {
  final dynamic item;

  const DistributorCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final name = item is Distributor ? item.name : (item as Retailer).name;
    final businessName = item is Distributor ? item.businessName : (item as Retailer).businessName;
    final address = item is Distributor ? item.address : (item as Retailer).address;
    final mobile = item is Distributor ? item.mobile : (item as Retailer).mobile;
    final imageUrl = item is Distributor ? item.image : (item as Retailer).image;
    final status = item is Distributor ? item.isApproved : (item as Retailer).isApproved;
    final gstNo = item is Distributor ? item.gstNo : (item as Retailer).gstNo;
    final pincode = item is Distributor ? item.pincode : (item as Retailer).pincode;
    final state = item is Distributor ? item.state : (item as Retailer).state;
    final city = item is Distributor ? item.city : (item as Retailer).city;
    final brands = item is Distributor ? item.brands : (item as Retailer).brands;

    return AnimationConfiguration.staggeredList(
      position: 0,
      duration: const Duration(milliseconds: 375),
      child: SlideAnimation(
        verticalOffset: 50.0,
        child: FadeInAnimation(
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/add_distributor',
                  arguments: item,
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: CachedNetworkImage(
                        imageUrl: imageUrl.isNotEmpty ? imageUrl : 'https://via.placeholder.com/150',
                        height: screenWidth > 600 ? 150 : 100,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Image.asset('assets/default_avatar.webp', height: screenWidth > 600 ? 150 : 100, width: double.infinity),
                        errorWidget: (context, url, error) => Image.asset('assets/default_avatar.webp', height: screenWidth > 600 ? 150 : 100, width: double.infinity)
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
                              Text(businessName, style:  TextStyle(fontSize: 16, color: Colors.grey[700])),
                            ],
                          ),
                        ),
                        Icon(status == '0' ? Icons.cancel : Icons.check_circle, color: status == '0' ? Colors.orange : Colors.green, size: 20),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            '$address, $city, $state - $pincode',
                            style: const TextStyle(fontSize: 14, color: Colors.black87),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text('📞 $mobile', style: const TextStyle(fontSize: 14, color: Colors.black87)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('GST: $gstNo', style: const TextStyle(fontSize: 14, color: Colors.black54)),
                        Text('Brands: $brands', style: const TextStyle(fontSize: 14, color: Colors.black54)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}