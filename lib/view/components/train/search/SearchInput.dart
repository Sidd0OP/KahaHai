import 'package:app/view/AppTheme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smooth_corner/smooth_corner.dart';

class SearchInput extends StatefulWidget {

  final void Function(String trainData, DateTime date) onSearchSubmit;

  const SearchInput({super.key , required this.onSearchSubmit});

  @override
  State<SearchInput> createState() => _SearchInputState();
}

class _SearchInputState extends State<SearchInput>
{
  static const monthNamesShort = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  DateTime selectedDate = DateTime.now();
  String date = "Today";

  bool dateSelected =  false;

  Future<void> _selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2021),
      lastDate: DateTime.now(),

      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              onSurface: context.onSurface,
              primary: context.onSurface,
              surface: context.primary,
            ),

            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: context.onSurface, // button text color
              ),
            ),
          ),

          child: child!,
        );
      },


    );

    setState(() {
      if(pickedDate != null)
      {
        selectedDate = pickedDate;

        String day = selectedDate.day.toString().padLeft(2, '0');
        String month = selectedDate.month.toString().padLeft(2, '0');

        date = "$day/$month/${selectedDate.year}";
      }
    });
  }


  @override
  Widget build(BuildContext context)
  {

    return Container(
      height: 48,
      width: double.infinity,
      alignment: Alignment.center,

      padding: EdgeInsets.fromLTRB(20, 0, 6, 0),

      decoration: ShapeDecoration(
        color: context.primary,
        shadows: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 16,
            offset: Offset(0, 0),
          ),
        ],
        shape: SmoothRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          smoothness: 0.6,
        ),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: TextField(

              cursorColor: context.tertiary,

              decoration: InputDecoration(
                isDense: true,
                hintText: "Enter Train Name/No",
                hintStyle: context.titleMedium?.copyWith(
                  color: context.onSurface.withValues(alpha: 0.64),
                ),
                border: InputBorder.none,
              ),

              onSubmitted: (String trainData)
              {
                widget.onSearchSubmit(trainData, selectedDate);
              },
            ),
          ),

          //date selector
          InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: ()
            {
              _selectDate();
            },
            child: Container(
              width: 100,
              height: 36,
              alignment: Alignment.center,
              decoration: ShapeDecoration(
                color: context.secondary,
                shape: SmoothRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                  smoothness: 0.6,
                ),
              ),
              child: Text(date, style: context.titleMedium,),
            ),
          )
        ],
      ),
    );
  }

}

class SearchSubmitNotifier extends Notification {
  final String data;

  const SearchSubmitNotifier({required this.data});
}
