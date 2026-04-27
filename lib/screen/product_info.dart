import 'package:flutter/material.dart';
import 'package:flutter_01/screen/product_details.dart';

class ProductInfo extends StatelessWidget {

   ProductInfo({super.key,required this.product});

   final ProductDetails product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("Details"),
      ),
      
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(15),
          child: Column(
            //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image(image: AssetImage(product.image)),
              Text(product.brand),
              Text(product.des),
              Text(product.rating.toString()),
              Text(product.price.toString()),
              // Row(
              //   mainAxisAlignment:MainAxisAlignment.spaceBetween,
              //     children: [
              //       ElevatedButton(onPressed: (){}, child: Text("Add to cart")),
              //       ElevatedButton(onPressed: (){}, child: Text("Buy now"))
              //     ],
              // ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          //mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amberAccent,
                    foregroundColor: Colors.black
                ),
                onPressed: () {},
                child: Text("Add to cart"),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orangeAccent,
                    foregroundColor: Colors.black
                ),
                onPressed: () {},
                child: Text("Buy now"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
