import 'dart:io';
import 'hoa_don.dart'; // Kết nối với file hoa_don

class QuanLy {
  List<HoaDon> ds = [];

  void nhapDS() {
    stdout.write('Nhập số lượng hóa đơn: ');
    int n = int.parse(stdin.readLineSync()!);
    for (int i = 0; i < n; i++) {
      print('\n1. Cá Nhân | 2. Đại Lý | 3. Công Ty');
      stdout.write('Chọn loại khách: ');
      String c = stdin.readLineSync()!;
      HoaDon? hd;
      if (c == '1') hd = KhachCaNhan();
      else if (c == '2') hd = DaiLyCap1();
      else if (c == '3') hd = KhachCongTy();
      
      if (hd != null) {
        hd.nhap();
        ds.add(hd);
      }
    }
  }

  void xuatDS() {
    print('\n=== DANH SÁCH HÓA ĐƠN ===');
    ds.forEach((hd) => hd.xuat());
  }

  void tongTien() {
    double tong = ds.fold(0, (sum, hd) => sum + hd.tinhThanhTien());
    double troGia = ds.fold(0, (sum, hd) => sum + hd.tinhTroGia());
    print('\n> Tổng thu: ${tong.toStringAsFixed(0)}');
    print('> Tổng đã trợ giá: ${troGia.toStringAsFixed(0)}');
  }

  void timMaxSL() {
    if (ds.isEmpty) return;
    int max = ds.map((e) => e.soLuong).reduce((a, b) => a > b ? a : b);
    print('\n> Khách mua nhiều nhất ($max):');
    ds.where((e) => e.soLuong == max).forEach((e) => print(' - ${e.tenKH}'));
  }

  void sapXep() {
    ds.sort((a, b) {
      int sl = a.soLuong.compareTo(b.soLuong);
      return sl != 0 ? sl : b.tinhThanhTien().compareTo(a.tinhThanhTien());
    });
    print('\n> Đã sắp xếp tăng dần SL (nếu bằng thì giảm dần Tiền).');
    xuatDS();
  }

  void timKiem(String ma) {
    var kq = ds.where((e) => e.maKH == ma).toList();
    if (kq.isEmpty) print('\nKhách hàng lạ');
    else kq.forEach((e) => e.xuat());
  }
}