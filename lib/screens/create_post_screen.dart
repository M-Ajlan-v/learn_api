import 'package:flutter/material.dart';
import '../models/post_model.dart';
import 'package:untitled/services/api_services.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {

  final ApiServices _apiServices = ApiServices();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();
  final TextEditingController _userIdController = TextEditingController();

  bool _isLoad = false;
  String? _errorMsg;
  PostModel? _createdPost;


  @override
  void dispose(){
    _titleController.dispose();
    _bodyController.dispose();
    _userIdController.dispose();
    super.dispose();
  }
  Future<void> _submitPost() async{
    final String title = _titleController.text;
    final String body = _bodyController.text;
    final String userId = _userIdController.text;

    if(title.isEmpty || body.isEmpty || userId.isEmpty){
      setState(() {
        _errorMsg='please fill all fields.';
      });
      return;
    }
    setState(() {
      _isLoad=true;
      _errorMsg=null;
      _createdPost=null;
    });
    try{
      final PostModel postToSend = PostModel(
          userId: int.parse(userId),
          title: title,
          body: body
      );
      final PostModel result = await _apiServices.createPost(postToSend);
      setState(() {
        _createdPost=result;
        _isLoad=false;
      });
    }catch(e){
      setState(() {
        _errorMsg='something went wrong: $e';
        _isLoad=false;
      });
    }

  }



  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Create Post'),
      ),
      body: Column(
        children: [
          TextField(controller: _userIdController, decoration: InputDecoration(labelText: 'User ID'),),
          TextField(controller: _titleController,decoration: InputDecoration(labelText: 'Title'),),
          TextField(controller: _bodyController, decoration: InputDecoration(labelText: 'Body'),),

          ElevatedButton(
            onPressed: _submitPost,
            child: Text('Submit'),
          ),

          if(_isLoad) const Text("loading..."),
          if(_errorMsg != null) Text(_errorMsg!),
          if(_createdPost != null) Text(_createdPost!.title),

        ]
      )
    );
  }
}
