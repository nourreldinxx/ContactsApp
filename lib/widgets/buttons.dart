
import 'package:flutter/material.dart';
import 'package:flutter_contacts/utils/appColors.dart';
import 'package:flutter_contacts/utils/Fonts.dart';
class Button extends StatefulWidget
{
  const Button({required this.type, required this.text, required this.onPressed, super.key});
  final String type;
  final String text;
  final VoidCallback onPressed;

  @override
  State<Button> createState() => _ButtonState();
}

class _ButtonState extends State<Button> {
  @override
  Widget build(BuildContext context)
  {
    if (widget.type == "Enter")
    {
      return Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: FilledButton(
          onPressed: widget.onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.latte,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)
            )
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(widget.text, style: Fonts.onButton)
          )
        )
      );
    }
    else if (widget.type == "delete")
    {
      return Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.red,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)
            )
          ),
          onPressed: widget.onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.delete, color: AppColors.icedWhite, size: 20),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8),
                child: Text(widget.text, style: Fonts.onDeleteButton)
              )
            ]
          )
        )

      );
    }
    else{
      return Placeholder();
    }
  }
}

