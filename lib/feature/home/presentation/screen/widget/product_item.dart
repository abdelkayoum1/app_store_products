import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ProductItem extends StatelessWidget {
  final String image, title;
  final String price;
  final String description;

  const ProductItem({
    super.key,
    required this.description,
    required this.image,
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color.fromARGB(255, 233, 133, 191),

            offset: Offset(0, 4),
            blurRadius: 6,
            //spreadRadius: 2,
            blurStyle: BlurStyle.normal,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // 'https://www.amazon.nl/BaByliss-Smooth-Haardroger-Diffuser-Snelheidsinstellingen/dp/B07YMPM4T6/ref=asc_df_B07YMPM4T6?mcid=ad76256d955e35129e92f70dec9b023c&tag=nlshogostdde-21&linkCode=df0&hvadid=709990332877&hvpos=&hvnetw=g&hvrand=15443153791932557273&hvpone=&hvptwo=&hvqmt=&hvdev=c&hvdvcmdl=&hvlocint=&hvlocphy=9064730&hvtargid=pla-906155578459&gad_source=1&th=1
              CachedNetworkImage(
                fit: BoxFit.fill,
                width: double.infinity,
                height: 150,
                imageUrl: image,
                errorWidget: (context, url, error) {
                  return Icon(Icons.error);
                },
              ),

              SizedBox(height: 20),
              Text(
                title,
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: 'inter',
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              Text(
                description,
                // maxLines: 2,
                //  overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.grey,
                  fontFamily: 'inter',
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  price,
                  style: TextStyle(fontFamily: 'inter', color: Colors.red),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
