class TaskModel {
  String? title;
  double? rate;
  String? time;
  String? description;
  String? imageurl;

  TaskModel({
    this.title,
    this.rate,
    this.time,
    this.description,
    this.imageurl,
  });

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      title: map['title'],
      rate: map['rate'] == null ? null : (map['rate'] as num).toDouble(),
      time: map['time'],
      description: map['description'],
      imageurl: map['imageurl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'rate': rate,
      'time': time,
      'description': description,
      'imageurl': imageurl,
    };
  }
}