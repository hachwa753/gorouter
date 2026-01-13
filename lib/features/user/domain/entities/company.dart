class Company {
  final String name;
  final String description;
  final String bs;

  Company({required this.name, required this.description, required this.bs});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'catchPhrase': description,
      'bs': bs,
    };
  }

  factory Company.fromMap(Map<String, dynamic> map) {
    return Company(
      name: map['name'] as String,
      description: map['catchPhrase'] as String,
      bs: map['bs'] as String,
    );
  }
}
