import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading/bloc/button_bloc.dart';
import 'package:loading/bloc/button_event.dart';
import 'package:loading/bloc/button_state.dart';

class TestPage extends StatelessWidget {
  const TestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _createButton(context, ButtonId.id1),
        _createButton(context, ButtonId.id2),
        _createButton(context, ButtonId.id3),
        _createButton(context, ButtonId.id4),
      ],
    );
  }

  Widget _createButton(BuildContext context, ButtonId id) {
    return BlocSelector<ButtonBloc, ButtonState, ButtonStatus>(
      selector: (state) => state.status[id] ?? ButtonStatus.idle,
      builder: (context, status) {
        final isLoading = status == ButtonStatus.loading;
        final isError = status == ButtonStatus.error;
        final isSuccess = status == ButtonStatus.success;

        return ElevatedButton(
          onPressed: isLoading
              ? null
              : () {
                  context.read<ButtonBloc>().add(OnClicked(id: id));
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: isError
                ? Colors.red
                : isSuccess
                ? Colors.green
                : null,
          ),
          child: isLoading
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(
                  isError
                      ? "${id.name} (retry)"
                      : isSuccess
                      ? "${id.name} ✓"
                      : id.name,
                ),
        );
      },
    );
  }
}
