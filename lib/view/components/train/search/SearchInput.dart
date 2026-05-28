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

  String searchQuery = "";

  Future<void> _selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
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
      if (pickedDate != null) {

        selectedDate = pickedDate;
        widget.onSearchSubmit(searchQuery, selectedDate);

        final now = DateTime.now();
        final isToday =
            selectedDate.day == now.day &&
                selectedDate.month == now.month &&
                selectedDate.year == now.year;

        if (isToday) {
          date = "Today";
        } else {
          String day = selectedDate.day.toString();
          date = "$day ${monthNamesShort[selectedDate.month - 1]}";
        }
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
                hintText: "Enter Train Name or No",
                hintStyle: context.titleMedium?.copyWith(
                  color: context.onSurface.withValues(alpha: 0.40),
                ),
                border: InputBorder.none,
              ),

              onChanged: (String text)
              {
                searchQuery = text;
                widget.onSearchSubmit(searchQuery, selectedDate);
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
              width: 120,
              height: 36,
              alignment: Alignment.center,
              decoration: ShapeDecoration(
                color: context.secondary,
                shape: SmoothRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                  smoothness: 0.6,
                ),
              ),
              child: Text(date, style: context.labelMedium?.copyWith(fontWeight: FontWeight.w800),),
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
