class NoteModel {
  int? id;
  final String content;
  final String title;
  final DateTime date;
  final bool isFavorite;
  final int? folderId;

  NoteModel({
    this.id,
    required this.title,
    required this.content,
    required this.date,
    this.isFavorite = false,
    this.folderId,
  });

  factory NoteModel.fromMap(Map<String, dynamic> map) {
    return NoteModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      content: map['content'] as String,
      date: DateTime.fromMillisecondsSinceEpoch(map['date'] as int).toLocal(),
      isFavorite: map['isFavorite'] == 1 as int,
      folderId: map['folderId'] as int?,
    );
  }

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> map = {};

    if (id != null) {
      map['id'] = id;
    }
    map['title'] = title;
    map['content'] = content;
    map['date'] = date.toUtc().millisecondsSinceEpoch;
    map['isFavorite'] = isFavorite ? 1 : 0;
    map['folderId'] = folderId;

    return map;
  }
}
