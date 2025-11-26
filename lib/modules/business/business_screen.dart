import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/layout/cubit/cubit.dart';
import 'package:newsapp/layout/cubit/states.dart';
import 'package:newsapp/shared/components/components.dart';
import 'package:responsive_builder/responsive_builder.dart';

class BusinessScreen extends StatelessWidget {
  const BusinessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NewsCubit, NewsStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var list = NewsCubit.get(context).business;

        return ScreenTypeLayout.builder(
          mobile: (context) => Builder(
            builder: (context) {
              NewsCubit.get(context).setDesktop(false);
              return articleBuilder(list, context);
            }
          ),
          desktop: (context) => Builder(
            builder: (context) {
              NewsCubit.get(context).setDesktop(true);
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(

                      width: 500,
                      child: articleBuilder(list, context),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Container(
                        height: double.infinity,
                        color: Colors.grey[200],
                        child: (list.isNotEmpty &&
                                NewsCubit.get(context).selectedBusinessItem >= 0 &&
                                NewsCubit.get(context).selectedBusinessItem < list.length)
                            ? Text(
                                '${list[NewsCubit.get(context).selectedBusinessItem]['description']}',
                                style: TextStyle(fontSize: 20.0),
                              )
                            : Center(
                                child: Text(
                                  'No article selected or articles are loading.',
                                  style: TextStyle(fontSize: 20.0, color: Colors.grey),
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              );
            }
          ),
          breakpoints: ScreenBreakpoints(desktop: 900, tablet: 600, watch: 100),
        );
      },
    );
  }
}
