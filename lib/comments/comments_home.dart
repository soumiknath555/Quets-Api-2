import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:quets_api_2/comments/comment_models/comments_models.dart';

class CommentsHome extends StatefulWidget {
  const CommentsHome({super.key});

  @override
  State<CommentsHome> createState() => _CommentsHomeState();
}

class _CommentsHomeState extends State<CommentsHome> {
  List<CommentsModels> allComments = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getAllComments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Comments", style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: allComments.isNotEmpty
          ? ListView.builder(itemCount: allComments.length, itemBuilder: (_ , index) {
            return Padding(
              padding: const EdgeInsets.all(10.0),
              child: Card(child:Column(
                children: [
                  Row(
                    children: [
                      Text(allComments[index].user!.fullName!,
                        style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,),),
                      SizedBox(width: 5,),
                      Text("~",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,),),
                      SizedBox(width: 5,),
                      Expanded(
                        child: Column(
                          children: [
                            Text(allComments[index].body!, style: TextStyle(fontSize: 15),maxLines: 3,),
                            Container(
                              child: allComments[index].likes! > 0 ? Row(
                                children: [
                                  Icon( Icons.thumb_up,color: Colors.green,),
                                  SizedBox(width: 5,),
                                  Text(allComments[index].likes!.toString()),
                                ],
                              ) : Container(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              ) ),
            );
      })
          : Center(child: Text("No Comments Yest!!")),
    );
  }

  void getAllComments() async {
    String url = "https://dummyjson.com/comments";
    http.Response res = await http.get(Uri.parse(url));

    if (res.statusCode == 200) {
      dynamic mData = jsonDecode(res.body);
      allComments = CommentsDataModels.fromJson(mData).comments!;
      setState(() {});
    }
  }
}
