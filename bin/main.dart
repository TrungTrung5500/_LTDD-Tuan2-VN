import 'dart:io';
import 'quan_ly.dart'; // Kết nối file quan_ly

void main() {
  QuanLy ql = QuanLy();
  while (true) {
    print('\n--- MENU QUẢN LÝ MÁY LẠNH ---');
    print('1. Nhập DS | 2. Xuất DS | 3. Tổng tiền | 4. Max SL');
    print('5. Sắp xếp | 6. Tìm kiếm | 0. Thoát');
    stdout.write('Chọn: ');
    String? c = stdin.readLineSync();
    switch (c) {
      case '1': ql.nhapDS(); break;
      case '2': ql.xuatDS(); break;
      case '3': ql.tongTien(); break;
      case '4': ql.timMaxSL(); break;
      case '5': ql.sapXep(); break;
      case '6': 
        stdout.write('Nhập mã cần tìm: ');
        ql.timKiem(stdin.readLineSync()!);
        break;
      case '0': exit(0);
    }
  }
}