class ProductDetails {
  String image;
  double price;
  double rating;
  String brand;
  String des;
  bool isFav;

  ProductDetails({
    required this.image,
    required this.price,
    required this.rating,
    required this.brand,
    required this.des,
    required this.isFav,
  });
}

List<ProductDetails>products=[
  ProductDetails(image: "assests/images/iPhone.png", price: 69000.00, rating: 4.5, brand: "Apple", des: "iPhone 12 pro Max", isFav: false),
  ProductDetails(image: "assests/images/tv.png", price: 25000.00, rating: 4.7, brand: "Samsung", des: "Samsung google TV", isFav: false),
  ProductDetails(image: "assests/images/earbud.png", price: 2500.00, rating: 3.3, brand: "Boat", des: "Boat earbud", isFav: false),
  ProductDetails(image: "assests/images/phone.png", price: 125000.00, rating: 3.9, brand: "LG", des: "LG Wing", isFav: false),
  ProductDetails(image: "assests/images/esp32_devkit_v1.png", price: 505.00, rating: 4.9, brand: "ESP", des: "esp32 devkit v1", isFav: false),
  ProductDetails(image: "assests/images/casio.png", price: 1665.00, rating: 3.8, brand: "Casio", des: "GMW_B5000", isFav: false),
];