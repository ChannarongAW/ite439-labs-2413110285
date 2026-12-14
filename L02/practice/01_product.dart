class Product {
// fields
final String id;
final String name;
final double price;
final int stock;

//constructor
Product({
  required this.id,
  required this.name,
  required this.price,
  this.stock = 0,
});

String stiopingLabel(){
  return price >= 1000 ? 'ส้งฟรี' : 'ค่าส่ง 50 บาท';
}

@override
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';
  
  //getter method
  bool get isInstock => stock > 0;

  String get priveWithVat => (price * 1.07).toStringAsFixed(2);

} //end of class Product

class Book extends Product {
final String author;

Book({
  required super.id,
  required super.name,
  required super.price,
  super.stock,
  required this.author,
});

@override
String tostring() => 'ส่งฟรีรทุกกรณี';
}//end of class book


void main() {
//กำหนด object เพื่อเรียกใช้ fields class Product
final mouse = Product(id: 'p1', name: 'Lenovo', price: 590);
final laptop = Product(id: 'p2', name: 'Asus', price: 32900, stock: 5);

// แสดงผลข้อมูลประจำ object
print(mouse.name);
print(laptop.price);
print(mouse.stock);

//เรียกใช้ method tostring()
print(mouse); //print(mouse.tostring())
print(laptop.stiopingLabel());

//เรียกใช้ getter method
print(mouse.isInstock);
print(laptop.priveWithVat);

//กำหนด object ของ class Book
final book = Book(id: 'b1', 
name: 'เรียน Flitter ง่ายนิดเดียว',
 price: 450, 
 stock: 3,
 author: 'Nat');

 print(book.isInstock);

 final cart = <Product>[mouse,laptop,book];
 for(final item in cart){
  print('${item.name} -> ${item.stiopingLabel()}');
 }

 
}// end of main() method
