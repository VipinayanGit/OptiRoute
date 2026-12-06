import 'package:flutter/material.dart';
import 'package:progress_indicator/progress_indicator.dart';

class battery extends StatelessWidget {
    final double percentage;
  final String text;
  const battery({super.key, required this.percentage, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
                        Container(
                          padding: EdgeInsets.all(0),
                         
                              width: 300,
                              height: 300,
                              child: CircularProgress(
                                percentage: percentage,
                                color: Colors.green,
                                backColor: Colors.green.shade200,
                                showPercentage: true,
                                 
                              ),
                            ),
                          
                            Text(text,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),)
      
        ],
    );
    
  }
}