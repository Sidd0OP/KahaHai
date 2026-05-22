import 'package:flutter/cupertino.dart';

import 'SearchInput.dart';
import 'Option.dart';

class OptionContainer extends StatefulWidget{

  const OptionContainer({super.key});

  @override
  State<OptionContainer> createState() => _OptionContainerState();
}


class _OptionContainerState extends State<OptionContainer>{

  String currentTransportState = "Train";

  void changeTransportState(String transport)
  {

    setState(() {
      currentTransportState = transport;
    });

    print(currentTransportState);
  }

  @override
  Widget build(BuildContext context) {

    return  Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 6,
        children: [
          Expanded(child: Option(
              text: "Train",
              selected: currentTransportState == "Train",
              onTapCallback: () => changeTransportState("Train"))
          ),

          Expanded(child: Option(
            text: "Flight",
              selected: currentTransportState == "Flight",
            onTapCallback: () => changeTransportState("Flight"))
          ),

          Expanded(child: Option(
            text: "Bus",
              selected: currentTransportState == "Bus",
            onTapCallback: () => changeTransportState("Bus"))
          )
        ]
    );

  }

}