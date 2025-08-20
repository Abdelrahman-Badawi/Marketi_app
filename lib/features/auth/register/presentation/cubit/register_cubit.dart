import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketi_app/features/auth/register/presentation/cubit/register_state.dart';
import 'package:marketi_app/features/auth/register/data/models/register_response_model.dart';
import 'package:marketi_app/features/auth/register/data/repo/register_repo.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._registerRepo) : super(RegisterInitialState());
  final RegisterRepo _registerRepo;

  void register({
    required String name,
    required String phone,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    emit(RegisterLoadingState());
    final Either<String, RegisterResponseModel> res = await _registerRepo
        .register(
          name: name,
          phone: phone,
          email: email,
          password: password,
          confirmPassword: confirmPassword,
        );
    res.fold(
      (error) {
        emit(RegisterErrorState(error));
      },
      (right) {
        emit(RegisterSuccessState(right.message??'Register Successfully'));
      },
    );
  }
}
