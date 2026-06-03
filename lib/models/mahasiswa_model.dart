class MahasiswaModel {
  final int? id;
  final String nim;
  final String nama;
  final String alamat;
  final String jurusan;
  final String noHp;
  final String email;

  MahasiswaModel({
    this.id,
    required this.nim,
    required this.nama,
    required this.alamat,
    required this.jurusan,
    required this.noHp,
    required this.email,
  });

  factory MahasiswaModel.fromJson(Map<String, dynamic> json) {
    return MahasiswaModel(
      id: json['id'],
      nim: json['nim']?.toString() ?? '',
      nama: json['nama']?.toString() ?? '',
      alamat: json['alamat']?.toString() ?? '',
      jurusan: json['jurusan']?.toString() ?? '',
      noHp: json['no_hp']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nim': nim,
      'nama': nama,
      'alamat': alamat,
      'jurusan': jurusan,
      'no_hp': noHp,
      'email': email,
    };
  }
}