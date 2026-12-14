/*String tag({
  required String name,
   String grade = 'B'}) {
    return '$name ($grade)';
}*/

String tag({  /*นี่คือ name พารามิเตอร์ String tag({  })  */ 
  required String name, String grade = 'b'
}) => '$name ($grade)'; /*=> เหมือนการ return แต่ได้ค่าเดียว */  

double area(double w,double h)=> w * h;
bool isPass(int score)=> score  >=50;


void main() {
  print(isPass(72));
  print(area(3, 4));
  print(tag(name: 'ploy'));
  print(tag(name: 'Mint',grade: 'A'));
  print(tag(grade: 'C+',name: 'Beam'));
  //print(tag(grade: 'A')); มันเป็น required  ต้องส่งค่าด้วย 

}