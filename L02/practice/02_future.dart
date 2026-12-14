Future<List<String>> fetchNames() async {
await Future.delayed(const Duration(seconds: 2));


return ['Mouse','labtop','Keyboard'];

}

Future<String> safeFetch({required bool shouldFail}) async {
try{
  if(shouldFail){
    throw Exception('เครื่องขัดข้อง');
  }
  final item = await fetchNames();
  return 'โหลดสำเร็จ: ${item.length} รายการ';

}catch(e){
  return 'โหลดไม่สำเร็จ: $e';
}

}


void main() async {
  print('Loading...');
  final names = await fetchNames();
  print(names);
  print('Loaded...');

print(await safeFetch(shouldFail: false));
print(await safeFetch(shouldFail: true));
}