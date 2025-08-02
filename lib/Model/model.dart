class ModelClass {
   int? id;
  final String name;
  final int age;

  ModelClass({ this.id, required this.name, required this.age});
  factory ModelClass.fromMap(Map<String, dynamic> map) {
    return ModelClass(id: map['id'], age: map['age'], name: map['name']);
  }
  Map<String, Object?> toMap() {
    return {"id": id, "name": name, "age": age};
  }
}
