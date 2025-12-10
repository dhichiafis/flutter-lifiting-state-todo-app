import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const appTitle = 'prop / state lifting';

    return MaterialApp(
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(title: const Text(appTitle)),
        body: const MyCustom(),
      ),
    );
  }
}


class MyCustom extends StatefulWidget{
  const MyCustom({super.key});

  @override
  State<MyCustom> createState() {
    return MyCustomState();
  }
}
class MyCustomState extends State<MyCustom>{
  List myTodos=[];  
  final titleController=TextEditingController();
  final descriptionController=TextEditingController();
  void deleteItems(){
    setState(() {
      myTodos.clear();
    });
  }

  void addItem(){
    final text=titleController.text.trim();
    final description=descriptionController.text.trim();
    setState(() {
      final id=myTodos.length+1;
      myTodos.add(Todo(id,text,description));
      titleController.clear();
      descriptionController.clear();

    });
  }
  void deleteItem(int index){
    setState(() {
      myTodos.removeAt(index);
    });
  }
  @override
  void dispose(){
    titleController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context){
    return Padding(padding: EdgeInsets.all(14),
    child:Column(
      children: [
        Text('we are going to build a simple todo application okay'),
        Container(
          
          child: Column(
            children: [
               Column(
            children: [
              MyInput(
                controller: titleController,
              ) ,
              MyInput(
                controller: descriptionController,
              ) ,
              MyButton(text:'new todo',onPress:addItem)
            ],
          ),
          Row(children: [
            MyButton(text:'delet items',onPress:deleteItems)
          ],),
            ],
          ),
        ),
        Expanded(child: ListView.builder(
          itemCount: myTodos.length,
          itemBuilder: (context,index){
          return MyTodo(onPress:()=>deleteItem(index),todo: myTodos[index]);
        }))
      ],
    ));
  }
}

class DetailScreen extends StatelessWidget{
  const DetailScreen({super.key,required this.todo});
  final Todo todo;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            TextButton(onPressed: (){
              Navigator.pop(context);
            }, child: Text('this is the back button')),
            Text(todo.title),
            Expanded(child: Text(todo.description))
          ],
        ),
      ),
    );
  }
}

class MyTodo extends StatelessWidget{
  const MyTodo({super.key,required this.onPress,required this.todo});
  final Todo todo;
  final void Function() onPress;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.push(context,
        MaterialPageRoute(builder: (context)=>DetailScreen(todo: todo)));
      },
      child: Container(
      child:Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
        Column(
          children: [
            Text('${todo.id}'),
        Text('${todo.title}'),
        Text('${todo.description}')
          ],
        ),
        MyButton(text: 'delete', onPress: onPress)
      ],),
    ),
    );
  }
}

class MyInput extends StatelessWidget{
  const MyInput({super.key,this.controller});
  final TextEditingController? controller;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder()
      ),
    );
  }
}

class MyButton extends StatelessWidget{
  final void Function() onPress;
  String text;
  MyButton({super.key,required this.text ,required this.onPress});


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: TextButton(
      onPressed: onPress, 
      child: Text('$text',
      style: TextStyle(
        color: Colors.black),
        )
        ),
    );
  }
}
class Todo {
  String title;
  int id; 
  String description;

  Todo(this.id ,this.title,this.description);

  @override
  String toString(){
    return '${this.id} of  ${this.title} and ${this.description}';
  }
  
}