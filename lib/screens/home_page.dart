
import 'package:flutter/material.dart';
import 'package:untitled/models/post_model.dart';
import 'package:untitled/services/api_services.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<PostModel>? _posts;
  String? _errorMsg;
  bool _isLoad = false;

  @override
  void initState(){
    super.initState();
    _loadPost();
  }

  Future<void> _loadPost() async{
    setState(() {
      _isLoad=true;
      _errorMsg=null;
    });
    try {
      final List<PostModel> posts = await ApiServices().getPosts();
      setState(() {
        _posts=posts;
        _isLoad=false;
      });

    }catch(e){
      setState(() {
        _errorMsg=e.toString();
        _isLoad=false;
      });
    }
  }






  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dribble"),
        centerTitle: true,
      ),
      body: _buildBody(),

    );
  }

  Widget _buildBody(){
    if(_isLoad){
      return const Center(child: CircularProgressIndicator());
    }
    if(_errorMsg != null){
      return Center(child: Text(_errorMsg!));
    }
    if (_posts == null || _posts!.isEmpty) {
      return const Center(child: Text('No posts found.'));
    }

    return ListView.builder(
        itemCount: _posts!.length,
        itemBuilder: (context, index) {
          final post = _posts![index];
          return Container(
            margin: EdgeInsets.only(bottom: 15),
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10)
            ),

            child: ListTile(
              title: Text(post.title),
              subtitle: Text(post.body),
            ),
          );
        }
    )    ;
  }
}
