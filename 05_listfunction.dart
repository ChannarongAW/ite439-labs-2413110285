void main(){
  final scores = [82,91,75,68];
  final price = [120,45,300];
  final nums = [3,8,12,5];


  final passed = scores.where((s) => s >= 80).toList(); //จะเป็นตัวแปลอะไรก็ได้ ตัว s
  print(passed); 

  final sale = price.map((p)=> p * 0.9).toList();
  print(sale);

  final total = nums.reduce((a , b) => a + b );
  print(total);


  //หาค่ามากสุดของตัวแปล nums(list)  โดยใช้ฟังก์ชั่น  reduce
  final maxV = nums.reduce((a,b) => a > b ? a : b);
  print(maxV);

  //กำหนดตัวแปลชื่อ total_score ให้หาผลรวมของคะแนนทั้งหมด
  final total_score = scores.reduce((a , b) => a + b);
  print(total_score);

  //หาค่าเฉลี่ยของคะแนนทั้งหมด ใช้ .length
  print((total_score / scores.length).toStringAsFixed(2));

}