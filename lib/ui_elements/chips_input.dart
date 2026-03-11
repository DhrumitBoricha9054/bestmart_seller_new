import 'dart:async';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui' as ui show BoxHeightStyle, BoxWidthStyle;

typedef ChipsInputSuggestions<T> = Future<List<T>> Function(String query);
typedef ChipsBuilder<T extends Object> = Widget Function(BuildContext context, ChipsInputState<T> state, T data);
typedef SuggestionBuilder<T extends Object> = Widget Function(BuildContext context, List<T> suggestions);

class ChipsInput<T extends Object> extends StatefulWidget {
  const ChipsInput({
    Key? key,
    required this.chipBuilder,
    this.suggestionBuilder,
    required this.findSuggestions,
    this.optionsViewBuilder,
    this.maxChips, // Added maxChips here
    this.initialValue = const [],
    this.controller,
    this.maxLengthEnforcement,
    this.focusNode,
    this.decoration = const InputDecoration(),
    TextInputType? keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.style,
    this.strutStyle,
    this.textAlign = TextAlign.start,
    this.textAlignVertical,
    this.textDirection,
    this.readOnly = false,
    ToolbarOptions? toolbarOptions,
    this.showCursor,
    this.autofocus = false,
    this.obscuringCharacter = '•',
    this.obscureText = false,
    this.autocorrect = true,
    SmartDashesType? smartDashesType,
    SmartQuotesType? smartQuotesType,
    this.maxLines = 1,
    this.minLines,
    this.expands = false,
    this.maxLength,
    this.onChanged,
    this.onEditingComplete,
    this.onAppPrivateCommand,
    this.inputFormatters,
    this.enabled,
    this.cursorWidth = 2.0,
    this.cursorHeight,
    this.cursorRadius,
    this.cursorColor,
    this.selectionHeightStyle = ui.BoxHeightStyle.tight,
    this.selectionWidthStyle = ui.BoxWidthStyle.tight,
    this.keyboardAppearance,
    this.scrollPadding = const EdgeInsets.all(20.0),
    this.dragStartBehavior = DragStartBehavior.start,
    this.enableInteractiveSelection = true,
    this.selectionControls,
    this.onTap,
    this.mouseCursor,
    this.buildCounter,
    this.scrollController,
    this.scrollPhysics,
    this.restorationId,
  })  : assert(obscuringCharacter.length == 1),
        smartDashesType = smartDashesType ?? (obscureText ? SmartDashesType.disabled : SmartDashesType.enabled),
        smartQuotesType = smartQuotesType ?? (obscureText ? SmartQuotesType.disabled : SmartQuotesType.enabled),
        assert(maxLines == null || maxLines > 0),
        assert(minLines == null || minLines > 0),
        assert((suggestionBuilder != null) || (optionsViewBuilder != null), "suggestionBuilder or optionsViewBuilder must be provided"),
        assert(maxLines == null || minLines == null || maxLines >= minLines, "minLines can't be greater than maxLines"),
        assert(!expands || (maxLines == null && minLines == null), 'minLines and maxLines must be null when expands is true.'),
        assert(!obscureText || maxLines == 1, 'Obscured fields cannot be multiline.'),
        assert(maxLength == null || maxLength == ChipsInput.noMaxLength || maxLength > 0),
        keyboardType = keyboardType ?? (maxLines == 1 ? TextInputType.text : TextInputType.multiline),
        toolbarOptions = toolbarOptions ??
            (obscureText
                ? const ToolbarOptions(selectAll: true, paste: true)
                : const ToolbarOptions(copy: true, cut: true, selectAll: true, paste: true)),
        super(key: key);

  final ChipsInputSuggestions<T> findSuggestions;
  final ChipsBuilder<T> chipBuilder;
  final SuggestionBuilder<T>? suggestionBuilder;
  final List<T> initialValue;
  final Widget Function(BuildContext context)? optionsViewBuilder;
  final MaxLengthEnforcement? maxLengthEnforcement;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final InputDecoration decoration;
  final TextInputType keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final TextStyle? style;
  final StrutStyle? strutStyle;
  final TextAlign textAlign;
  final TextAlignVertical? textAlignVertical;
  final TextDirection? textDirection;
  final bool autofocus;
  final String obscuringCharacter;
  final bool obscureText;
  final bool autocorrect;
  final SmartDashesType smartDashesType;
  final SmartQuotesType smartQuotesType;
  final int maxLines;
  final int? minLines;
  final bool expands;
  final bool readOnly;
  final ToolbarOptions toolbarOptions;
  final bool? showCursor;
  final int? maxLength;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;
  final AppPrivateCommandCallback? onAppPrivateCommand;
  final List<TextInputFormatter>? inputFormatters;
  final bool? enabled;
  final double cursorWidth;
  final double? cursorHeight;
  final Radius? cursorRadius;
  final Color? cursorColor;
  final ui.BoxHeightStyle selectionHeightStyle;
  final ui.BoxWidthStyle selectionWidthStyle;
  final Brightness? keyboardAppearance;
  final EdgeInsets scrollPadding;
  final DragStartBehavior dragStartBehavior;
  final bool enableInteractiveSelection;
  final TextSelectionControls? selectionControls;
  final GestureTapCallback? onTap;
  final MouseCursor? mouseCursor;
  final InputCounterWidgetBuilder? buildCounter;
  final ScrollController? scrollController;
  final ScrollPhysics? scrollPhysics;
  final String? restorationId;

  final int? maxChips; // New member variable for maximum number of chips

  static const int noMaxLength = -1;

  @override
  ChipsInputState<T> createState() => ChipsInputState<T>();
}

class ChipsInputState<T extends Object> extends State<ChipsInput<T>> {
  late TextEditingController _textController;
  FocusNode? _focusNode;
  List<T> _chips = [];
  List<T> _suggestions = [];
  bool _isSearching = false;
  bool _searchingStarted = false;

  @override
  void initState() {
    super.initState();
    _chips = widget.initialValue;
    _textController = widget.controller ?? TextEditingController();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode!.addListener(_onFocusChanged);

    if (widget.initialValue.isNotEmpty) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        setState(() {});
      });
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode?.removeListener(_onFocusChanged);
    _focusNode?.dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    if (_focusNode!.hasFocus && !_searchingStarted) {
      setState(() {
        _isSearching = true;
        _searchingStarted = true;
      });
    } else if (!_focusNode!.hasFocus) {
      setState(() {
        _isSearching = false;
        _searchingStarted = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Wrap(
          spacing: 4.0,
          runSpacing: 0.0,
          children: _chips.map((data) {
            return widget.chipBuilder(context, this, data);
          }).toList(),
        ),
        TextFormField(
          controller: _textController,
          focusNode: _focusNode,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          textCapitalization: widget.textCapitalization,
          style: widget.style,
          strutStyle: widget.strutStyle,
          textAlign: widget.textAlign,
          textAlignVertical: widget.textAlignVertical,
          textDirection: widget.textDirection,
          readOnly: widget.readOnly,
          toolbarOptions: widget.toolbarOptions,
          showCursor: widget.showCursor,
          autofocus: widget.autofocus,
          obscuringCharacter: widget.obscuringCharacter,
          obscureText: widget.obscureText,
          autocorrect: widget.autocorrect,
          smartDashesType: widget.smartDashesType,
          smartQuotesType: widget.smartQuotesType,
          maxLines: widget.maxLines,
          minLines: widget.minLines,
          expands: widget.expands,
          maxLength: widget.maxLength,
          maxLengthEnforcement: widget.maxLengthEnforcement,
          onChanged: (value) {
            if (widget.onChanged != null) {
              widget.onChanged!(value);
            }
            setState(() {});
          },
          onEditingComplete: widget.onEditingComplete,
          onAppPrivateCommand: widget.onAppPrivateCommand,
          inputFormatters: widget.inputFormatters,
          enabled: widget.enabled,
          cursorWidth: widget.cursorWidth,
          cursorHeight: widget.cursorHeight,
          cursorRadius: widget.cursorRadius,
          cursorColor: widget.cursorColor,
          selectionHeightStyle: widget.selectionHeightStyle,
          selectionWidthStyle: widget.selectionWidthStyle,
          keyboardAppearance: widget.keyboardAppearance,
          scrollPadding: widget.scrollPadding,
          dragStartBehavior: widget.dragStartBehavior,
          enableInteractiveSelection: widget.enableInteractiveSelection,
          selectionControls: widget.selectionControls,
          onTap: widget.onTap,
          mouseCursor: widget.mouseCursor,
          buildCounter: widget.buildCounter,
          scrollController: widget.scrollController,
          scrollPhysics: widget.scrollPhysics,
          restorationId: widget.restorationId,
        ),
        if (_isSearching && widget.suggestionBuilder != null)
          widget.suggestionBuilder!(context, _suggestions),
      ],
    );
  }

  void clear() {
    setState(() {
      _chips.clear();
    });
  }

  void deleteChip(int index) {
    setState(() {
      _chips.removeAt(index);
    });
  }

  void addChip(T chip) {
    setState(() {
      if (widget.maxChips == null || _chips.length < widget.maxChips!) {
        _chips.add(chip);
      } else {
        // Optionally handle exceeding maxChips limit here (show message, etc.)
        print('Cannot add more than ${widget.maxChips} chips.');
      }
    });
  }

  Future<void> findSuggestions(String query) async {
    try {
      List<T> suggestions = await widget.findSuggestions(query);
      setState(() {
        _suggestions = suggestions;
      });
    } catch (e) {
      print('Error fetching suggestions: $e');
    }
  }
}
