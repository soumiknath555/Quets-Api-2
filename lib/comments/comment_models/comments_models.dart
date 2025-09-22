import 'dart:convert';

class CommentsDataModels {
  List<CommentsModels>? comments;
  int? limit;
  int? skip;
  int? total;

  CommentsDataModels({
    required this.comments,
    required this.limit,
    required this.skip,
    required this.total,
  });

  factory CommentsDataModels.fromJson(Map<String, dynamic> json) {

    List<CommentsModels> mComments = [];

    for(Map<String , dynamic> eachComments in json["comments"]) {
     var eachModel  = CommentsModels.fromJson(eachComments);
     mComments.add(eachModel);
    }

    return CommentsDataModels(
      comments: mComments ,
      limit: json["limit"],
      skip: json["skip"],
      total: json["total"],
    );
  }
}

class CommentsModels {
  String? body;
  int? id;
  int? likes;
  int? postId;
  UserModels? user;

  CommentsModels({
    required this.body,
    required this.id,
    required this.likes,
    required this.postId,
    required this.user,
  });


  factory CommentsModels.fromJson(Map<String, dynamic> json) {
    return CommentsModels(
      body: json["body"],
      id: json["id"],
      likes: json["likes"],
      postId: json["postId"],
      user: UserModels.fromJson(json["user"]),  // etar poriborte ono kichu kora jai ki sohoj vabe ?
    );
  }
}

class UserModels {
  int? id;
  String? fullName;
  String? username;

  UserModels({
    required this.id,
    required this.fullName,
    required this.username,
  });

  factory UserModels.fromJson(Map<String, dynamic> json) {
    return UserModels(
      id: json["id"],
      fullName: json["fullName"],
      username: json["username"],
    );
  }
}
