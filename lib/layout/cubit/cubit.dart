import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/layout/cubit/states.dart';
import 'package:newsapp/modules/business/business_screen.dart';
import 'package:newsapp/modules/science/science_screen.dart';
import 'package:newsapp/modules/settings/setting_screen.dart';
import 'package:newsapp/modules/sports/sports_screen.dart';
import 'package:newsapp/shared/network/local/cash_helper.dart';

import '../../shared/network/remote/dio_helper.dart';

class NewsCubit extends Cubit<NewsStates> {
  NewsCubit() : super(NewsInitialState());

  static NewsCubit get(context) => BlocProvider.of(context);
  int currentndex = 0;
  bool isDark = false;
  bool textDark = false;
  TextTheme textMode = TextTheme(
    bodyMedium: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
  );
  ThemeMode appMode = ThemeMode.dark;

  List<BottomNavigationBarItem> bottomItems = [
    BottomNavigationBarItem(icon: Icon(Icons.business), label: 'Business'),
    BottomNavigationBarItem(icon: Icon(Icons.sports), label: 'Sports'),
    BottomNavigationBarItem(icon: Icon(Icons.science), label: 'Science'),
    /*
    BottomNavigationBarItem(
      icon: Icon(
        Icons.settings,
      ),
      label: 'settings',

    ),
*/
  ];
  List<Widget> screens = [BusinessScreen(), sportsScreen(), scienceScreen()];

  void ChangeBottomNavBar(int index) {
    currentndex = index;
    if (index == 1) getSports();
    if (index == 2) getScience();
    emit(NewsBottomNavState());
  }

  List<dynamic> business = [];
  //List<bool> BusinessSelectedItems = [];
  int selectedBusinessItem = 0 ;
  bool isDesktop = false ;

  void setDesktop(bool value) {
    isDesktop = value;
    emit(NewsSetDesktopState());
  }

  void getBusiness() {
    emit(NewsGetBusinessLoadingState());

    DioHelper.getData(
          url: 'v2/top-headlines',
          query: {
            'country': 'us',
            'category': 'business',
            'apiKey': '2561080b1c4742bdb88b3ba53fa35566',
          },
        )
        .then((value) {
          business = value!.data['articles'];
          /*business.forEach((element)
          {
            BusinessSelectedItems.add(false);
          });*/
          print(business[0]['title']);

          emit(NewsGetBusinessSuccessState());
        })
        .catchError((error) {
          print('Business error: $error');
          emit(NewsGetBusinessErrorState(error.toString()));
        });
  }

  void SelectedBuissinessItem(int index)
  {
    selectedBusinessItem = index ;
 /*   for(int i = 1 ; i < BusinessSelectedItems.length ; i++)
      {
        if(i == index)
          {
            BusinessSelectedItems[i] = true;
          }else
            {
              BusinessSelectedItems[i] = false;
            }
      }*/
    emit(NewsBusinessSelectedItemState());
  }

  List<dynamic> sports = [];

  void getSports() {
    emit(NewsGetSportsLoadingState());

    if (sports.length == 0) {
      DioHelper.getData(
            url: 'v2/top-headlines',
            query: {
              'country': 'us',
              'category': 'sports',
              'apiKey': '2561080b1c4742bdb88b3ba53fa35566',
            },
          )
          .then((value) {
            sports = value!.data['articles'];
            print(sports[0]['title']);

            emit(NewsGetSportsSuccessState());
          })
          .catchError((error) {
            print('Business error: $error');
            emit(NewsGetSportsErrorState(error.toString()));
          });
    } else {
      emit(NewsGetSportsSuccessState());
    }
  }

  List<dynamic> science = [];

  void getScience() {
    emit(NewsGetScienceLoadingState());

    if (science.length == 0) {
      DioHelper.getData(
            url: 'v2/top-headlines',
            query: {
              'country': 'us',
              'category': 'science',
              'apiKey': '2561080b1c4742bdb88b3ba53fa35566',
            },
          )
          .then((value) {
            science = value!.data['articles'];
            print(science[0]['title']);

            emit(NewsGetScienceSuccessState());
          })
          .catchError((error) {
            print('Business error: $error');
            emit(NewsGetScienceErrorState(error.toString()));
          });
    } else {
      emit(NewsGetScienceSuccessState());
    }
  }

  void changeAppMode({bool? fromShared}) {
    if (fromShared != null) {
      isDark = fromShared;
      emit(AppChangeModeState());
    } else {
      isDark = !isDark;
      CashHelper.putData(key: 'isDark', value: isDark).then((value) {
        emit(AppChangeModeState());
      });
    }
  }

  List<dynamic> search = [];

  void getsearch(String value) {
    emit(NewsGetScienceLoadingState());

    search = [];

    if (search.length == 0) {
      DioHelper.getData(
            url: 'v2/everything',
            query: {
              'q': '$value',
              'apiKey': '2561080b1c4742bdb88b3ba53fa35566',
            },
          )
          .then((value) {
            search = value!.data['articles'];
            print(search[0]['title']);

            emit(NewsGetSearchSuccessState());
          })
          .catchError((error) {
            print('search error: $error');
            emit(NewsGetSearchErrorState(error.toString()));
          });
    } else {
      emit(NewsGetSearchSuccessState());
    }
  }
}
