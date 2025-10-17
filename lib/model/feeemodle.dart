class FeedModel {
  int? count;
  String? next;
  String? previous;
  List<Results>? results;

  FeedModel({this.count, this.next, this.previous, this.results});

  FeedModel.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    next = json['next'];
    previous = json['previous'];
    if (json['results'] != null) {
      results = <Results>[];
      json['results'].forEach((v) {
        results!.add(Results.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['count'] = count;
    data['next'] = next;
    data['previous'] = previous;
    if (results != null) {
      data['results'] = results!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Results {
  int? id;
  String? description;
  String? image;
  String? video;
  List<dynamic>? likes;
  List<dynamic>? dislikes;
  List<dynamic>? bookmarks;
  List<dynamic>? hide;
  String? createdAt;
  bool? follow;
  User? user;

  Results({
    this.id,
    this.description,
    this.image,
    this.video,
    this.likes,
    this.dislikes,
    this.bookmarks,
    this.hide,
    this.createdAt,
    this.follow,
    this.user,
  });

  Results.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    description = json['description'];
    image = json['image'];
    video = json['video'];
    likes = json['likes'] ?? [];
    dislikes = json['dislikes'] ?? [];
    bookmarks = json['bookmarks'] ?? [];
    hide = json['hide'] ?? [];
    createdAt = json['created_at'];
    follow = json['follow'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['description'] = description;
    data['image'] = image;
    data['video'] = video;
    data['likes'] = likes;
    data['dislikes'] = dislikes;
    data['bookmarks'] = bookmarks;
    data['hide'] = hide;
    data['created_at'] = createdAt;
    data['follow'] = follow;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? name;
  String? image;

  User({this.id, this.name, this.image});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['image'] = image;
    return data;
  }
}
