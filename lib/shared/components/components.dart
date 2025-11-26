import 'package:animated_conditional_builder/animated_conditional_builder.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/layout/cubit/cubit.dart';
import 'package:newsapp/modules/webview/webview_screen.dart';

Widget buildArticleItem(article , context , index) => Container(
  color: NewsCubit.get(context).selectedBusinessItem == index && NewsCubit.get(context).isDesktop ? Colors.grey[200]: null,
  child: InkWell(
    onTap: ()
    {
     /* navigateTo(context, WebviewScreen(
        articleUrl: '${article['url']}',
      ));*/

      NewsCubit.get(context).SelectedBuissinessItem(index) ;

    },
    child: Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          Container(
            width: 120.0,
            height: 120.0,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.0),
                image: DecorationImage(
                  image: NetworkImage('${article['urlToImage']}'),
                  fit: BoxFit.cover,

                )
            ),
          ),
          SizedBox(
            width: 20.0,
          ),
          Expanded(
            child: Container(
              height: 120.0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children:
                [
                  Expanded(
                    child: Text(
                      '${article['title']} ',
                      style: Theme.of(context).textTheme.bodyMedium,
                      maxLines:3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    '${article['publishedAt']}',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    ),
  ),
);
Widget myDividor () =>  Padding(
padding: const EdgeInsetsDirectional.only(
start: 20.0,),
child: Container
(
width: double.infinity,
height: 1.0,
color: Colors.grey[300],
),
);
Widget articleBuilder(List , context , {isSearch = false}) => AnimatedConditionalBuilder(
  condition: List.length > 0,
  builder: (context) => ListView.separated(
    physics: BouncingScrollPhysics(),
    itemBuilder: (context , index) => buildArticleItem(List[index], context , index),
    separatorBuilder: (context , index) => myDividor(),
    itemCount: 10,
  ),
  fallback: (context) => isSearch? Container() : Center(child: CircularProgressIndicator()),
);

Widget defaultFormField({
  required TextEditingController controller,
  required TextInputType type,
  required FormFieldValidator<String> validate,
  required String label,
  required IconData prefix,
  bool readOnly = false,
  IconData? suffix,
  bool isPassword = false,
  VoidCallback? suffixPressed,
  ValueChanged<String>? onSubmitted, // Optional callback for onSubmitted
  ValueChanged<String>? onChanged,
  VoidCallback? onTap,// Optional callback for onChanged

}) =>
    TextFormField(
      controller: controller,
      keyboardType: type,
      onFieldSubmitted: onSubmitted, // Calls the function if provided
      onChanged: onChanged, // Calls the function if provided
      validator: validate,
      onTap: onTap,
      obscureText: isPassword,
      readOnly: readOnly,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(prefix),
        suffixIcon: suffix!= null? IconButton(
            onPressed: suffixPressed,
            icon: Icon(suffix)) : null,
        border: OutlineInputBorder(),
      ),
    );
void navigateTo(context , widget) => Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => widget

    ) ,
  );

