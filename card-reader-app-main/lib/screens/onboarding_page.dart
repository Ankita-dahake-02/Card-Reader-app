import 'package:card_application/registration/login_page.dart';
import 'package:card_application/resources/colors.dart';
import 'package:card_application/resources/images.dart';
import 'package:card_application/resources/strings.dart';
import 'package:flutter/material.dart';

class OnBoardingPage extends StatefulWidget {
  @override
  _OnBoardingPageState createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0;

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  Widget _buildPageContent(
    String image,
    double imageheight,
    String title,
    String subtitle,
  ) {
    return Column(
      children: [
        SizedBox(
          height: 20,
        ),
        Image.asset(
          image,
          height: imageheight,
        ),
        SizedBox(height: 12),
        Text(
          title,
          style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w600,
              color: CustomColors.primaryColor),
          textAlign: TextAlign.center,
        ),
        Text(
          subtitle,
          style: TextStyle(fontSize: 17, color: CustomColors.grey),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildIndicator(int index) {
    return InkWell(
      child: Icon(
        Icons.circle,
        size: 12,
        color: _currentPage == index
            ? CustomColors.primaryColor
            : CustomColors.grey,
      ),
      onTap: () {
        _pageController.animateToPage(
          index,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    print(height);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: height * 0.71,
              child: PageView(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                children: [
                  _buildPageContent(
                    Images.on_board_1,
                    height * 0.45,
                    Strings.onboard_title1,
                    Strings.onboard_subtitle1,
                  ),
                  _buildPageContent(
                    Images.on_board_2,
                    height * 0.45,
                    Strings.onboard_title2,
                    Strings.onboard_subtitle2,
                  ),
                  _buildPageContent(
                    Images.on_board_3,
                    height * 0.45,
                    Strings.onboard_title3,
                    Strings.onboard_subtitle3,
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildIndicator(0),
                SizedBox(
                  width: 5,
                ),
                _buildIndicator(1),
                SizedBox(
                  width: 5,
                ),
                _buildIndicator(2),
              ],
            ),
            SizedBox(
              height: 40,
            ),
            Expanded(
              child: InkWell(
                child: Text(
                  Strings.skip,
                  style:
                      TextStyle(fontSize: 17, color: CustomColors.primaryColor),
                ),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return LoginPage();
                  }));
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                    onPressed: () {
                      _pageController.previousPage(
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    icon: _currentPage == 0
                        ? Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          )
                        : Icon(
                            Icons.arrow_back,
                            size: 30,
                            color: CustomColors.primaryColor,
                          )),
                IconButton(
                    onPressed: () {
                      if (_currentPage < 2) {
                        _pageController.nextPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return LoginPage();
                        }));
                      }
                    },
                    icon: Icon(
                      Icons.arrow_forward,
                      size: 30,
                      color: CustomColors.primaryColor,
                    ))
              ],
            )
          ],
        ),
      ),
    );
  }
}
