/*String greet(String name, int age){
return 'Hi $name , age $age';

}*/

String greet/*นี้คือชื่อฟังก์ชั้น*/({
  required String name,
   int age = 18 //ต้องกำหนดค่าเริ่มต้น
}) =>/*=> เหมือนการ return */ 'Hi $name , age $age'; //การเขียนแบบปัจจุบัน

void main(){
  //print(greet('channarong', 21));
  //print(greet('Natcha', 20));
  greet(age: 21,name: 'channarong');
}


