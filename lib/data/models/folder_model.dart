class FolderModel {
  int? id;
  final String name;
  final String color;

  FolderModel({this.id, required this.name, this.color = '4292927712'});

  factory FolderModel.fromMap(Map<String, dynamic> map) {
    return FolderModel(
      id: map['id'] as int?,
      name: map['name'] as String,
      color: map['color'] as String? ?? '4292927712',
    );
  }

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> map = {};
    if (id != null) {
      map['id'] = id;
    }
    map['name'] = name;
    map['color'] = color;
    return map;
  }
}
