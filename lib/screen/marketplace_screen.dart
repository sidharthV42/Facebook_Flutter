import 'package:flutter/material.dart';
import 'package:flutter_01/screen/product_details.dart';
import 'package:flutter_01/screen/product_info.dart';

class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});

  @override
  State<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.blue,
        leading: Row(
          mainAxisSize: MainAxisSize.min, // keeps row compact
          children: [
            SizedBox(width: 15),
            IconButton(onPressed: (){},
              icon: Icon(Icons.menu_outlined),
            ),
          ],
        ),
        title: Text("facebook"),
        actions: [
          //Icon(Icons.person_outline,),
          IconButton(onPressed: (){},
              icon: Icon(Icons.person_outline)
          ),
          SizedBox(width:15,),
          //Icon(Icons.search_outlined),
          IconButton(onPressed: (){},
              icon: Icon(Icons.search_outlined)
          ),
          SizedBox(width:15,),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Today's picks",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined,color: Colors.white,),
                      Text("Calicut",style: TextStyle(color: Colors.white,fontSize: 18,),
                      ),
                    ],
                  )
                ],
              ),
              GridView.builder(
                  itemCount: products.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 5,
                      crossAxisSpacing: 5,
                      mainAxisExtent: 400
                  ),
                  itemBuilder: (context, index){
                    final product = products[index];
                    return InkWell(
                      onTap: (){
                        Navigator.push(context,MaterialPageRoute(builder: (context)=>ProductInfo(product: products[index])));
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: Stack(
                                children: [
                                  Image(image: AssetImage(product.image), height: 200, fit: BoxFit.cover,),
                                  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        product.isFav = !product.isFav;   // toggle only this product
                                      });
                                    },
                                    icon: product.isFav
                                        ? Icon(Icons.favorite_outlined, color: Colors.pink)
                                        : Icon(Icons.favorite_outline, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                            Text(product.brand,
                              style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 10),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            // Text(product.des),
                            Text("Rs.${product.price}",
                              style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold,),
                            ),

                            Text("⭐${product.rating}",
                              style: TextStyle(color: Colors.orange,),
                            ),

                            SizedBox(
                              width: double.infinity, // forces full width
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.amberAccent,
                                    foregroundColor: Colors.black
                                ),
                                onPressed: () {},
                                child: Text("Add to cart",),
                              ),
                            ),

                            SizedBox(
                              width: double.infinity, // forces full width
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.orangeAccent,
                                    foregroundColor: Colors.black
                                ),
                                onPressed: () {},
                                child: Text("Buy now",),
                              ),
                            ),

                          ],
                        ),
                      ),
                    );
                  })
            ],
          ),
        ),
      ),
    );
  }
}
