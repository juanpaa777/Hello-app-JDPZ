import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SlideInfo{
  final String title;
  final String caption;
  final String imageUrl;

  SlideInfo({required this.title, required this.caption, required this.imageUrl}); 
}

final slides=<SlideInfo>[
  SlideInfo(title:'Busca la comida',caption:'Labore laborum fugiat mollit excepteur nisi laborum commodo aliquip id ullamco est veniam.',imageUrl:''),
  SlideInfo(title:'Entrega Rapida',caption:'Eiusmod ipsum elit commodo laborum exercitation esse esse proident ex qui duis amet ut.',imageUrl:''),
  SlideInfo(title:'Disfruta!',caption:'Deserunt elit dolore elit incididunt magna.',imageUrl:''),
];

class TutorialScreen extends StatefulWidget {
  static final String name='Tutorial';
  const TutorialScreen({super.key});

  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen> {

  final pageController=PageController();
  bool endReached=false;

@override
  void initState(){
    super.initState();
    pageController.addListener(() {
      final page=pageController.page ?? 0;
      if (!endReached && page >= (slides.length - 1.5)) {
        setState(() {
          endReached=true;
        });

        }});

      }
    
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Stack(
        children: [
          PageView(
            physics: BouncingScrollPhysics(),
            children: slides.map(
              (slideData) => _Slide(slide: slideData)
            ).toList(),
          ),

          Positioned(
            right: 20,
            top: 50,
            child: TextButton(onPressed:() => context.pop() , child:Text('Salir') ,),
          ),
          endReached ? Positioned(
            bottom: 30,
            right: 20,
            child: FadeInRight(
              from: 15,
              delay: Duration(milliseconds: 300),
              child: FilledButton(onPressed: () => context.pop(), child: Text('Comenzar!')),
            ),
          
          ) : SizedBox(),
      ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final SlideInfo slide;

  const _Slide({required this.slide});
  

  @override
  Widget build(BuildContext context) {
    final titleStyle=Theme.of(context).textTheme.displayMedium;
    final captionStyle=Theme.of(context).textTheme.bodySmall;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal:30),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FlutterLogo(size: 100,),
              
            Text(slide.title, style: titleStyle,),
              SizedBox(height: 30),
            Text(slide.caption, style: captionStyle),
          ],
        )
      ),
    );
  }
}