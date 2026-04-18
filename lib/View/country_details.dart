import 'package:covid_tracker_app/View/world_state_screen.dart';
import 'package:flutter/material.dart';

class CountryDetails extends StatefulWidget {
  final String name, image;
  final int totalCases, totalDeaths, totalRecovered, active, critical, todayRecovered, todayDeaths;
  
  const CountryDetails({
    super.key, 
    required this.name, 
    required this.image,
    required this.totalCases, 
    required this.totalDeaths, 
    required this.totalRecovered,
    required this.active, 
    required this.critical, 
    required this.todayRecovered,
    required this.todayDeaths,
  });

  @override
  State<CountryDetails> createState() => _CountryDetailsState();
}

class _CountryDetailsState extends State<CountryDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * .02),
                Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * .067),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 5),
                          child: Column(
                            children: [
                              SizedBox(height: MediaQuery.of(context).size.height * .06,),
                              ReUseAbleRow(title: 'Cases', value: widget.totalCases.toString()),
                              ReUseAbleRow(title: 'Recovered', value: widget.totalRecovered.toString()),
                              ReUseAbleRow(title: 'Deaths', value: widget.totalDeaths.toString()),
                              ReUseAbleRow(title: 'Active', value: widget.active.toString()),
                              ReUseAbleRow(title: 'Critical', value: widget.critical.toString()),
                              ReUseAbleRow(title: 'Today Recovered', value: widget.todayRecovered.toString()),
                              ReUseAbleRow(title: 'Today Deaths', value: widget.todayDeaths.toString()),
                            ],
                          ),
                        ),
                      ),
                    ),
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage(widget.image),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
