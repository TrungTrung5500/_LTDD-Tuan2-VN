import 'dart:io';

// --- LỚP TRỪU TƯỢNG: HÓA ĐƠN ---
abstract class HoaDon {
  String _maKH = "";
  String _tenKH = "";
  int _soLuong = 0;
  double _donGia = 0.0;

  HoaDon();

  // Getter & Setter Validation
  String get maKH => _maKH;
  set maKH(String val) {
    RegExp regex = RegExp(r'^KH\d{4}$'); // Bắt buộc KHxxxx
    if (regex.hasMatch(val)) {
      _maKH = val;
    } else {
      throw Exception("Lỗi: Mã KH phải có định dạng KHxxxx (VD: KH0002)");
    }
  }

  String get tenKH => _tenKH;
  set tenKH(String val) {
    if (val.trim().isNotEmpty) _tenKH = val;
    else throw Exception("Lỗi: Tên không được để trống");
  }

  int get soLuong => _soLuong;
  set soLuong(int val) {
    if (val > 0) _soLuong = val;
    else throw Exception("Lỗi: Số lượng > 0");
  }

  double get donGia => _donGia;
  set donGia(double val) {
    if (val > 0) _donGia = val;
    else throw Exception("Lỗi: Giá bán > 0");
  }

  // Phương thức trừu tượng
  double tinhChietKhau();
  double tinhTroGia();

  // Tính thành tiền: (SL * Giá) - Chiết Khấu + 10% VAT
  double tinhThanhTien() {
    double tong = _soLuong * _donGia;
    return tong - tinhChietKhau() + (0.1 * tong);
  }

  void nhap() {
    while (true) {
      try {
        stdout.write('Nhập Mã KH (KHxxxx): '); maKH = stdin.readLineSync() ?? "";
        stdout.write('Nhập Tên KH: '); tenKH = stdin.readLineSync() ?? "";
        stdout.write('Nhập Số lượng: '); soLuong = int.parse(stdin.readLineSync()!);
        stdout.write('Nhập Đơn giá: '); donGia = double.parse(stdin.readLineSync()!);
        break;
      } catch (e) {
        print(e.toString().replaceAll("Exception: ", ""));
      }
    }
  }

  void xuat() {
    print('------------------------------------');
    print('KH: $_tenKH ($_maKH) | SL: $_soLuong | Giá: ${_format(_donGia)}');
    print('Chiết khấu: ${_format(tinhChietKhau())} | Trợ giá: ${_format(tinhTroGia())}');
    print('=> THÀNH TIỀN: ${_format(tinhThanhTien())}');
  }

  String _format(double n) => n.toStringAsFixed(0);
}

// --- KHÁCH HÀNG CÁ NHÂN ---
class KhachCaNhan extends HoaDon {
  double kc = 0; // Khoảng cách
  @override
  void nhap() {
    print('\n--- KHÁCH CÁ NHÂN ---');
    super.nhap();
    stdout.write('Khoảng cách (km): '); kc = double.parse(stdin.readLineSync()!);
  }
  @override
  double tinhChietKhau() {
    double ck = (soLuong < 3) ? 0 : (0.05 * donGia * soLuong);
    if (kc < 10) ck += (50000 * soLuong);
    return ck;
  }
  @override
  double tinhTroGia() {
    double tg = 0.02 * donGia * soLuong; // 2% giá bán
    if (soLuong > 2) tg += 100000;
    return tg;
  }
}

// --- ĐẠI LÝ CẤP 1 ---
class DaiLyCap1 extends HoaDon {
  int namHopTac = 0;
  @override
  void nhap() {
    print('\n--- ĐẠI LÝ CẤP 1 ---');
    super.nhap();
    stdout.write('Số năm hợp tác: '); namHopTac = int.parse(stdin.readLineSync()!);
  }
  @override
  double tinhChietKhau() {
    double phanTram = 0.30 + (namHopTac > 5 ? (namHopTac - 5) * 0.01 : 0);
    if (phanTram > 0.35) phanTram = 0.35;
    return phanTram * donGia * soLuong;
  }
  @override double tinhTroGia() => 0;
}

// --- KHÁCH CÔNG TY ---
class KhachCongTy extends HoaDon {
  int soNV = 0;
  @override
  void nhap() {
    print('\n--- KHÁCH CÔNG TY ---');
    super.nhap();
    stdout.write('Số nhân viên: '); soNV = int.parse(stdin.readLineSync()!);
  }
  @override
  double tinhChietKhau() {
    double phanTram = (soNV > 5000) ? 0.07 : (soNV > 1000 ? 0.05 : 0);
    return phanTram * donGia * soLuong;
  }
  @override double tinhTroGia() => 120000.0 * soLuong;
}