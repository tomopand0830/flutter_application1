import 'package:flutter/material.dart';
import 'MainContent.dart';
class CouponListItem extends StatelessWidget {

  Function onPressed;
  final String title;
  final String id;
  final String password;
  CouponListItem(
    this.onPressed,
    this.title,
    this.id,
    this.password,
    );

  @override
  Widget build(BuildContext context) {

    return Container(
        margin: EdgeInsets.all(10),
        padding: EdgeInsets.all(10),

        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 3)]),

        child: Row(children: [
          Container(
            width: 100,
            height: 100,
            margin: EdgeInsets.only(right: 10),
            /*child: imageWidget(),*/
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(1),
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 1)]),
          ),
          Expanded(
              child: Container(
                  height: 100,
                  child: MainContent(onPressed, title, id, password)
              )
          )
        ]));
  }

  //  画像を表示
  /*Widget imageWidget(){
    return ClipRect(
        child: FittedBox(
          child: Image.asset('assets/images/c_img.jpg'),
          fit: BoxFit.cover,
        )
    );
  }*/
}
