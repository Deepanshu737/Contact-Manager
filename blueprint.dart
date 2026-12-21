
class Blueprint {
  final int? id;
  final String name;
  final String number;

  const Blueprint({this.id, required this.name, required this.number});

  Map<String, Object?> toMap() => {
        'id': id,
        'name': name,
        'number': number,
      };

  factory Blueprint.fromMap(Map<String, Object?> m) => Blueprint(
        id: m['id'] as int?,
        name: m['name'] as String,
        number: m['number'] as String,
      );
}
