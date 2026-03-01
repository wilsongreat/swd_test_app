import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OtpInputWidget extends StatefulWidget {
  final int length;
  final Function(String) onCompleted;
  final double boxSize;
  final Color borderColor;
  final Color fillColor;
  final Color textColor;
  final double borderRadius;
  final double borderWidth;
  final bool showSeparator;
  final int? separatorPosition;

  const OtpInputWidget({
    Key? key,
    this.length = 6,
    required this.onCompleted,
    this.boxSize = 50,
    this.borderColor = const Color(0xFF4A4A4A),
    this.fillColor = const Color(0xFF1A1A1A),
    this.textColor = Colors.white,
    this.borderRadius = 12,
    this.borderWidth = 1.5,
    this.showSeparator = true,
    this.separatorPosition,
  }) : super(key: key);

  @override
  State<OtpInputWidget> createState() => _OtpInputWidgetState();
}

class _OtpInputWidgetState extends State<OtpInputWidget> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.length,
          (index) => TextEditingController(),
    );
    _focusNodes = List.generate(
      widget.length,
          (index) => FocusNode(),
    );
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _onChanged(String value, int index) {
    if (value.length == 1) {
      if (index < widget.length - 1) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
        _checkCompleted();
      }
    } else if (value.isEmpty) {
      if (index > 0) {
        _focusNodes[index - 1].requestFocus();
      }
    }
  }

  void _checkCompleted() {
    String otp = _controllers.map((controller) => controller.text).join();
    if (otp.length == widget.length) {
      widget.onCompleted(otp);
    }
  }

  @override
  Widget build(BuildContext context) {
    final separatorIndex = widget.separatorPosition ?? (widget.length ~/ 2);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        widget.length + (widget.showSeparator ? 1 : 0),
            (index) {
          if (widget.showSeparator && index == separatorIndex) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Text(
                '—',
                style: TextStyle(
                  fontSize: 24,
                  color: widget.borderColor,
                  fontWeight: FontWeight.w300,
                ),
              ),
            );
          }
          final fieldIndex = widget.showSeparator && index > separatorIndex
              ? index - 1
              : index;
          return Container(
            width: widget.boxSize,
            height: widget.boxSize,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: widget.fillColor,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.all(
                color: widget.borderColor,
                width: widget.borderWidth,
              ),
            ),
            child: TextField(
              controller: _controllers[fieldIndex],
              focusNode: _focusNodes[fieldIndex],
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              maxLength: 1,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: widget.textColor,
              ),
              decoration: const InputDecoration(
                counterText: '',
                border: InputBorder.none,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              onChanged: (value) => _onChanged(value, fieldIndex),
            ),
          );
        },
      ),
    );
  }
}