// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'freezed.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LoginObject {
  TextEditingController get emailController =>
      throw _privateConstructorUsedError;
  TextEditingController get passwordController =>
      throw _privateConstructorUsedError;
  bool get showPassword => throw _privateConstructorUsedError;
  bool get rememberMe => throw _privateConstructorUsedError;

  /// Create a copy of LoginObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoginObjectCopyWith<LoginObject> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginObjectCopyWith<$Res> {
  factory $LoginObjectCopyWith(
          LoginObject value, $Res Function(LoginObject) then) =
      _$LoginObjectCopyWithImpl<$Res, LoginObject>;
  @useResult
  $Res call(
      {TextEditingController emailController,
      TextEditingController passwordController,
      bool showPassword,
      bool rememberMe});
}

/// @nodoc
class _$LoginObjectCopyWithImpl<$Res, $Val extends LoginObject>
    implements $LoginObjectCopyWith<$Res> {
  _$LoginObjectCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoginObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? emailController = null,
    Object? passwordController = null,
    Object? showPassword = null,
    Object? rememberMe = null,
  }) {
    return _then(_value.copyWith(
      emailController: null == emailController
          ? _value.emailController
          : emailController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      passwordController: null == passwordController
          ? _value.passwordController
          : passwordController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      showPassword: null == showPassword
          ? _value.showPassword
          : showPassword // ignore: cast_nullable_to_non_nullable
              as bool,
      rememberMe: null == rememberMe
          ? _value.rememberMe
          : rememberMe // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginObjectImplCopyWith<$Res>
    implements $LoginObjectCopyWith<$Res> {
  factory _$$LoginObjectImplCopyWith(
          _$LoginObjectImpl value, $Res Function(_$LoginObjectImpl) then) =
      __$$LoginObjectImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {TextEditingController emailController,
      TextEditingController passwordController,
      bool showPassword,
      bool rememberMe});
}

/// @nodoc
class __$$LoginObjectImplCopyWithImpl<$Res>
    extends _$LoginObjectCopyWithImpl<$Res, _$LoginObjectImpl>
    implements _$$LoginObjectImplCopyWith<$Res> {
  __$$LoginObjectImplCopyWithImpl(
      _$LoginObjectImpl _value, $Res Function(_$LoginObjectImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoginObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? emailController = null,
    Object? passwordController = null,
    Object? showPassword = null,
    Object? rememberMe = null,
  }) {
    return _then(_$LoginObjectImpl(
      null == emailController
          ? _value.emailController
          : emailController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == passwordController
          ? _value.passwordController
          : passwordController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == showPassword
          ? _value.showPassword
          : showPassword // ignore: cast_nullable_to_non_nullable
              as bool,
      null == rememberMe
          ? _value.rememberMe
          : rememberMe // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$LoginObjectImpl implements _LoginObject {
  _$LoginObjectImpl(this.emailController, this.passwordController,
      this.showPassword, this.rememberMe);

  @override
  final TextEditingController emailController;
  @override
  final TextEditingController passwordController;
  @override
  final bool showPassword;
  @override
  final bool rememberMe;

  @override
  String toString() {
    return 'LoginObject(emailController: $emailController, passwordController: $passwordController, showPassword: $showPassword, rememberMe: $rememberMe)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginObjectImpl &&
            (identical(other.emailController, emailController) ||
                other.emailController == emailController) &&
            (identical(other.passwordController, passwordController) ||
                other.passwordController == passwordController) &&
            (identical(other.showPassword, showPassword) ||
                other.showPassword == showPassword) &&
            (identical(other.rememberMe, rememberMe) ||
                other.rememberMe == rememberMe));
  }

  @override
  int get hashCode => Object.hash(runtimeType, emailController,
      passwordController, showPassword, rememberMe);

  /// Create a copy of LoginObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginObjectImplCopyWith<_$LoginObjectImpl> get copyWith =>
      __$$LoginObjectImplCopyWithImpl<_$LoginObjectImpl>(this, _$identity);
}

abstract class _LoginObject implements LoginObject {
  factory _LoginObject(
      final TextEditingController emailController,
      final TextEditingController passwordController,
      final bool showPassword,
      final bool rememberMe) = _$LoginObjectImpl;

  @override
  TextEditingController get emailController;
  @override
  TextEditingController get passwordController;
  @override
  bool get showPassword;
  @override
  bool get rememberMe;

  /// Create a copy of LoginObject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoginObjectImplCopyWith<_$LoginObjectImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$RegisterObject {
  TextEditingController get nameController =>
      throw _privateConstructorUsedError;
  TextEditingController get emailController =>
      throw _privateConstructorUsedError;
  TextEditingController get phoneController =>
      throw _privateConstructorUsedError;
  TextEditingController get passwordController =>
      throw _privateConstructorUsedError;
  TextEditingController get confirmPasswordController =>
      throw _privateConstructorUsedError;
  bool get acceptTerms => throw _privateConstructorUsedError;
  bool get showPassword => throw _privateConstructorUsedError;
  bool get showRePassword => throw _privateConstructorUsedError;

  /// Create a copy of RegisterObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RegisterObjectCopyWith<RegisterObject> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RegisterObjectCopyWith<$Res> {
  factory $RegisterObjectCopyWith(
          RegisterObject value, $Res Function(RegisterObject) then) =
      _$RegisterObjectCopyWithImpl<$Res, RegisterObject>;
  @useResult
  $Res call(
      {TextEditingController nameController,
      TextEditingController emailController,
      TextEditingController phoneController,
      TextEditingController passwordController,
      TextEditingController confirmPasswordController,
      bool acceptTerms,
      bool showPassword,
      bool showRePassword});
}

/// @nodoc
class _$RegisterObjectCopyWithImpl<$Res, $Val extends RegisterObject>
    implements $RegisterObjectCopyWith<$Res> {
  _$RegisterObjectCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RegisterObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nameController = null,
    Object? emailController = null,
    Object? phoneController = null,
    Object? passwordController = null,
    Object? confirmPasswordController = null,
    Object? acceptTerms = null,
    Object? showPassword = null,
    Object? showRePassword = null,
  }) {
    return _then(_value.copyWith(
      nameController: null == nameController
          ? _value.nameController
          : nameController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      emailController: null == emailController
          ? _value.emailController
          : emailController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      phoneController: null == phoneController
          ? _value.phoneController
          : phoneController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      passwordController: null == passwordController
          ? _value.passwordController
          : passwordController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      confirmPasswordController: null == confirmPasswordController
          ? _value.confirmPasswordController
          : confirmPasswordController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      acceptTerms: null == acceptTerms
          ? _value.acceptTerms
          : acceptTerms // ignore: cast_nullable_to_non_nullable
              as bool,
      showPassword: null == showPassword
          ? _value.showPassword
          : showPassword // ignore: cast_nullable_to_non_nullable
              as bool,
      showRePassword: null == showRePassword
          ? _value.showRePassword
          : showRePassword // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RegisterObjectImplCopyWith<$Res>
    implements $RegisterObjectCopyWith<$Res> {
  factory _$$RegisterObjectImplCopyWith(_$RegisterObjectImpl value,
          $Res Function(_$RegisterObjectImpl) then) =
      __$$RegisterObjectImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {TextEditingController nameController,
      TextEditingController emailController,
      TextEditingController phoneController,
      TextEditingController passwordController,
      TextEditingController confirmPasswordController,
      bool acceptTerms,
      bool showPassword,
      bool showRePassword});
}

/// @nodoc
class __$$RegisterObjectImplCopyWithImpl<$Res>
    extends _$RegisterObjectCopyWithImpl<$Res, _$RegisterObjectImpl>
    implements _$$RegisterObjectImplCopyWith<$Res> {
  __$$RegisterObjectImplCopyWithImpl(
      _$RegisterObjectImpl _value, $Res Function(_$RegisterObjectImpl) _then)
      : super(_value, _then);

  /// Create a copy of RegisterObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nameController = null,
    Object? emailController = null,
    Object? phoneController = null,
    Object? passwordController = null,
    Object? confirmPasswordController = null,
    Object? acceptTerms = null,
    Object? showPassword = null,
    Object? showRePassword = null,
  }) {
    return _then(_$RegisterObjectImpl(
      null == nameController
          ? _value.nameController
          : nameController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == emailController
          ? _value.emailController
          : emailController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == phoneController
          ? _value.phoneController
          : phoneController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == passwordController
          ? _value.passwordController
          : passwordController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == confirmPasswordController
          ? _value.confirmPasswordController
          : confirmPasswordController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == acceptTerms
          ? _value.acceptTerms
          : acceptTerms // ignore: cast_nullable_to_non_nullable
              as bool,
      null == showPassword
          ? _value.showPassword
          : showPassword // ignore: cast_nullable_to_non_nullable
              as bool,
      null == showRePassword
          ? _value.showRePassword
          : showRePassword // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$RegisterObjectImpl implements _RegisterObject {
  _$RegisterObjectImpl(
      this.nameController,
      this.emailController,
      this.phoneController,
      this.passwordController,
      this.confirmPasswordController,
      this.acceptTerms,
      this.showPassword,
      this.showRePassword);

  @override
  final TextEditingController nameController;
  @override
  final TextEditingController emailController;
  @override
  final TextEditingController phoneController;
  @override
  final TextEditingController passwordController;
  @override
  final TextEditingController confirmPasswordController;
  @override
  final bool acceptTerms;
  @override
  final bool showPassword;
  @override
  final bool showRePassword;

  @override
  String toString() {
    return 'RegisterObject(nameController: $nameController, emailController: $emailController, phoneController: $phoneController, passwordController: $passwordController, confirmPasswordController: $confirmPasswordController, acceptTerms: $acceptTerms, showPassword: $showPassword, showRePassword: $showRePassword)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RegisterObjectImpl &&
            (identical(other.nameController, nameController) ||
                other.nameController == nameController) &&
            (identical(other.emailController, emailController) ||
                other.emailController == emailController) &&
            (identical(other.phoneController, phoneController) ||
                other.phoneController == phoneController) &&
            (identical(other.passwordController, passwordController) ||
                other.passwordController == passwordController) &&
            (identical(other.confirmPasswordController,
                    confirmPasswordController) ||
                other.confirmPasswordController == confirmPasswordController) &&
            (identical(other.acceptTerms, acceptTerms) ||
                other.acceptTerms == acceptTerms) &&
            (identical(other.showPassword, showPassword) ||
                other.showPassword == showPassword) &&
            (identical(other.showRePassword, showRePassword) ||
                other.showRePassword == showRePassword));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      nameController,
      emailController,
      phoneController,
      passwordController,
      confirmPasswordController,
      acceptTerms,
      showPassword,
      showRePassword);

  /// Create a copy of RegisterObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RegisterObjectImplCopyWith<_$RegisterObjectImpl> get copyWith =>
      __$$RegisterObjectImplCopyWithImpl<_$RegisterObjectImpl>(
          this, _$identity);
}

abstract class _RegisterObject implements RegisterObject {
  factory _RegisterObject(
      final TextEditingController nameController,
      final TextEditingController emailController,
      final TextEditingController phoneController,
      final TextEditingController passwordController,
      final TextEditingController confirmPasswordController,
      final bool acceptTerms,
      final bool showPassword,
      final bool showRePassword) = _$RegisterObjectImpl;

  @override
  TextEditingController get nameController;
  @override
  TextEditingController get emailController;
  @override
  TextEditingController get phoneController;
  @override
  TextEditingController get passwordController;
  @override
  TextEditingController get confirmPasswordController;
  @override
  bool get acceptTerms;
  @override
  bool get showPassword;
  @override
  bool get showRePassword;

  /// Create a copy of RegisterObject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RegisterObjectImplCopyWith<_$RegisterObjectImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ForgetPasswordObject {
  TextEditingController get emailController =>
      throw _privateConstructorUsedError;
  TextEditingController get passwordController =>
      throw _privateConstructorUsedError;
  TextEditingController get confirmPasswordController =>
      throw _privateConstructorUsedError;
  String get otp => throw _privateConstructorUsedError;
  bool get showPassword => throw _privateConstructorUsedError;
  bool get showConfirmPassword => throw _privateConstructorUsedError;

  /// Create a copy of ForgetPasswordObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ForgetPasswordObjectCopyWith<ForgetPasswordObject> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ForgetPasswordObjectCopyWith<$Res> {
  factory $ForgetPasswordObjectCopyWith(ForgetPasswordObject value,
          $Res Function(ForgetPasswordObject) then) =
      _$ForgetPasswordObjectCopyWithImpl<$Res, ForgetPasswordObject>;
  @useResult
  $Res call(
      {TextEditingController emailController,
      TextEditingController passwordController,
      TextEditingController confirmPasswordController,
      String otp,
      bool showPassword,
      bool showConfirmPassword});
}

/// @nodoc
class _$ForgetPasswordObjectCopyWithImpl<$Res,
        $Val extends ForgetPasswordObject>
    implements $ForgetPasswordObjectCopyWith<$Res> {
  _$ForgetPasswordObjectCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ForgetPasswordObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? emailController = null,
    Object? passwordController = null,
    Object? confirmPasswordController = null,
    Object? otp = null,
    Object? showPassword = null,
    Object? showConfirmPassword = null,
  }) {
    return _then(_value.copyWith(
      emailController: null == emailController
          ? _value.emailController
          : emailController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      passwordController: null == passwordController
          ? _value.passwordController
          : passwordController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      confirmPasswordController: null == confirmPasswordController
          ? _value.confirmPasswordController
          : confirmPasswordController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      otp: null == otp
          ? _value.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
      showPassword: null == showPassword
          ? _value.showPassword
          : showPassword // ignore: cast_nullable_to_non_nullable
              as bool,
      showConfirmPassword: null == showConfirmPassword
          ? _value.showConfirmPassword
          : showConfirmPassword // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ForgetPasswordObjectImplCopyWith<$Res>
    implements $ForgetPasswordObjectCopyWith<$Res> {
  factory _$$ForgetPasswordObjectImplCopyWith(_$ForgetPasswordObjectImpl value,
          $Res Function(_$ForgetPasswordObjectImpl) then) =
      __$$ForgetPasswordObjectImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {TextEditingController emailController,
      TextEditingController passwordController,
      TextEditingController confirmPasswordController,
      String otp,
      bool showPassword,
      bool showConfirmPassword});
}

/// @nodoc
class __$$ForgetPasswordObjectImplCopyWithImpl<$Res>
    extends _$ForgetPasswordObjectCopyWithImpl<$Res, _$ForgetPasswordObjectImpl>
    implements _$$ForgetPasswordObjectImplCopyWith<$Res> {
  __$$ForgetPasswordObjectImplCopyWithImpl(_$ForgetPasswordObjectImpl _value,
      $Res Function(_$ForgetPasswordObjectImpl) _then)
      : super(_value, _then);

  /// Create a copy of ForgetPasswordObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? emailController = null,
    Object? passwordController = null,
    Object? confirmPasswordController = null,
    Object? otp = null,
    Object? showPassword = null,
    Object? showConfirmPassword = null,
  }) {
    return _then(_$ForgetPasswordObjectImpl(
      null == emailController
          ? _value.emailController
          : emailController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == passwordController
          ? _value.passwordController
          : passwordController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == confirmPasswordController
          ? _value.confirmPasswordController
          : confirmPasswordController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == otp
          ? _value.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
      null == showPassword
          ? _value.showPassword
          : showPassword // ignore: cast_nullable_to_non_nullable
              as bool,
      null == showConfirmPassword
          ? _value.showConfirmPassword
          : showConfirmPassword // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ForgetPasswordObjectImpl implements _ForgetPasswordObject {
  _$ForgetPasswordObjectImpl(
      this.emailController,
      this.passwordController,
      this.confirmPasswordController,
      this.otp,
      this.showPassword,
      this.showConfirmPassword);

  @override
  final TextEditingController emailController;
  @override
  final TextEditingController passwordController;
  @override
  final TextEditingController confirmPasswordController;
  @override
  final String otp;
  @override
  final bool showPassword;
  @override
  final bool showConfirmPassword;

  @override
  String toString() {
    return 'ForgetPasswordObject(emailController: $emailController, passwordController: $passwordController, confirmPasswordController: $confirmPasswordController, otp: $otp, showPassword: $showPassword, showConfirmPassword: $showConfirmPassword)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ForgetPasswordObjectImpl &&
            (identical(other.emailController, emailController) ||
                other.emailController == emailController) &&
            (identical(other.passwordController, passwordController) ||
                other.passwordController == passwordController) &&
            (identical(other.confirmPasswordController,
                    confirmPasswordController) ||
                other.confirmPasswordController == confirmPasswordController) &&
            (identical(other.otp, otp) || other.otp == otp) &&
            (identical(other.showPassword, showPassword) ||
                other.showPassword == showPassword) &&
            (identical(other.showConfirmPassword, showConfirmPassword) ||
                other.showConfirmPassword == showConfirmPassword));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      emailController,
      passwordController,
      confirmPasswordController,
      otp,
      showPassword,
      showConfirmPassword);

  /// Create a copy of ForgetPasswordObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ForgetPasswordObjectImplCopyWith<_$ForgetPasswordObjectImpl>
      get copyWith =>
          __$$ForgetPasswordObjectImplCopyWithImpl<_$ForgetPasswordObjectImpl>(
              this, _$identity);
}

abstract class _ForgetPasswordObject implements ForgetPasswordObject {
  factory _ForgetPasswordObject(
      final TextEditingController emailController,
      final TextEditingController passwordController,
      final TextEditingController confirmPasswordController,
      final String otp,
      final bool showPassword,
      final bool showConfirmPassword) = _$ForgetPasswordObjectImpl;

  @override
  TextEditingController get emailController;
  @override
  TextEditingController get passwordController;
  @override
  TextEditingController get confirmPasswordController;
  @override
  String get otp;
  @override
  bool get showPassword;
  @override
  bool get showConfirmPassword;

  /// Create a copy of ForgetPasswordObject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ForgetPasswordObjectImplCopyWith<_$ForgetPasswordObjectImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ServiceObject {
  TextEditingController get arName => throw _privateConstructorUsedError;
  TextEditingController get enName => throw _privateConstructorUsedError;
  TextEditingController get price => throw _privateConstructorUsedError;
  TextEditingController get servicePeriod => throw _privateConstructorUsedError;
  TextEditingController get rootoshNumber => throw _privateConstructorUsedError;
  TextEditingController get expiresAt => throw _privateConstructorUsedError;
  int get rootoshs => throw _privateConstructorUsedError;
  int get monthsToExpire => throw _privateConstructorUsedError;
  Duration? get servicePeriodDuration => throw _privateConstructorUsedError;
  File? get icon => throw _privateConstructorUsedError;

  /// Create a copy of ServiceObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ServiceObjectCopyWith<ServiceObject> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceObjectCopyWith<$Res> {
  factory $ServiceObjectCopyWith(
          ServiceObject value, $Res Function(ServiceObject) then) =
      _$ServiceObjectCopyWithImpl<$Res, ServiceObject>;
  @useResult
  $Res call(
      {TextEditingController arName,
      TextEditingController enName,
      TextEditingController price,
      TextEditingController servicePeriod,
      TextEditingController rootoshNumber,
      TextEditingController expiresAt,
      int rootoshs,
      int monthsToExpire,
      Duration? servicePeriodDuration,
      File? icon});
}

/// @nodoc
class _$ServiceObjectCopyWithImpl<$Res, $Val extends ServiceObject>
    implements $ServiceObjectCopyWith<$Res> {
  _$ServiceObjectCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ServiceObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? arName = null,
    Object? enName = null,
    Object? price = null,
    Object? servicePeriod = null,
    Object? rootoshNumber = null,
    Object? expiresAt = null,
    Object? rootoshs = null,
    Object? monthsToExpire = null,
    Object? servicePeriodDuration = freezed,
    Object? icon = freezed,
  }) {
    return _then(_value.copyWith(
      arName: null == arName
          ? _value.arName
          : arName // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      enName: null == enName
          ? _value.enName
          : enName // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      servicePeriod: null == servicePeriod
          ? _value.servicePeriod
          : servicePeriod // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      rootoshNumber: null == rootoshNumber
          ? _value.rootoshNumber
          : rootoshNumber // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      rootoshs: null == rootoshs
          ? _value.rootoshs
          : rootoshs // ignore: cast_nullable_to_non_nullable
              as int,
      monthsToExpire: null == monthsToExpire
          ? _value.monthsToExpire
          : monthsToExpire // ignore: cast_nullable_to_non_nullable
              as int,
      servicePeriodDuration: freezed == servicePeriodDuration
          ? _value.servicePeriodDuration
          : servicePeriodDuration // ignore: cast_nullable_to_non_nullable
              as Duration?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as File?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ServiceObjectImplCopyWith<$Res>
    implements $ServiceObjectCopyWith<$Res> {
  factory _$$ServiceObjectImplCopyWith(
          _$ServiceObjectImpl value, $Res Function(_$ServiceObjectImpl) then) =
      __$$ServiceObjectImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {TextEditingController arName,
      TextEditingController enName,
      TextEditingController price,
      TextEditingController servicePeriod,
      TextEditingController rootoshNumber,
      TextEditingController expiresAt,
      int rootoshs,
      int monthsToExpire,
      Duration? servicePeriodDuration,
      File? icon});
}

/// @nodoc
class __$$ServiceObjectImplCopyWithImpl<$Res>
    extends _$ServiceObjectCopyWithImpl<$Res, _$ServiceObjectImpl>
    implements _$$ServiceObjectImplCopyWith<$Res> {
  __$$ServiceObjectImplCopyWithImpl(
      _$ServiceObjectImpl _value, $Res Function(_$ServiceObjectImpl) _then)
      : super(_value, _then);

  /// Create a copy of ServiceObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? arName = null,
    Object? enName = null,
    Object? price = null,
    Object? servicePeriod = null,
    Object? rootoshNumber = null,
    Object? expiresAt = null,
    Object? rootoshs = null,
    Object? monthsToExpire = null,
    Object? servicePeriodDuration = freezed,
    Object? icon = freezed,
  }) {
    return _then(_$ServiceObjectImpl(
      null == arName
          ? _value.arName
          : arName // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == enName
          ? _value.enName
          : enName // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == servicePeriod
          ? _value.servicePeriod
          : servicePeriod // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == rootoshNumber
          ? _value.rootoshNumber
          : rootoshNumber // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == rootoshs
          ? _value.rootoshs
          : rootoshs // ignore: cast_nullable_to_non_nullable
              as int,
      null == monthsToExpire
          ? _value.monthsToExpire
          : monthsToExpire // ignore: cast_nullable_to_non_nullable
              as int,
      freezed == servicePeriodDuration
          ? _value.servicePeriodDuration
          : servicePeriodDuration // ignore: cast_nullable_to_non_nullable
              as Duration?,
      freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as File?,
    ));
  }
}

/// @nodoc

class _$ServiceObjectImpl implements _ServiceObject {
  _$ServiceObjectImpl(
      this.arName,
      this.enName,
      this.price,
      this.servicePeriod,
      this.rootoshNumber,
      this.expiresAt,
      this.rootoshs,
      this.monthsToExpire,
      this.servicePeriodDuration,
      this.icon);

  @override
  final TextEditingController arName;
  @override
  final TextEditingController enName;
  @override
  final TextEditingController price;
  @override
  final TextEditingController servicePeriod;
  @override
  final TextEditingController rootoshNumber;
  @override
  final TextEditingController expiresAt;
  @override
  final int rootoshs;
  @override
  final int monthsToExpire;
  @override
  final Duration? servicePeriodDuration;
  @override
  final File? icon;

  @override
  String toString() {
    return 'ServiceObject(arName: $arName, enName: $enName, price: $price, servicePeriod: $servicePeriod, rootoshNumber: $rootoshNumber, expiresAt: $expiresAt, rootoshs: $rootoshs, monthsToExpire: $monthsToExpire, servicePeriodDuration: $servicePeriodDuration, icon: $icon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServiceObjectImpl &&
            (identical(other.arName, arName) || other.arName == arName) &&
            (identical(other.enName, enName) || other.enName == enName) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.servicePeriod, servicePeriod) ||
                other.servicePeriod == servicePeriod) &&
            (identical(other.rootoshNumber, rootoshNumber) ||
                other.rootoshNumber == rootoshNumber) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.rootoshs, rootoshs) ||
                other.rootoshs == rootoshs) &&
            (identical(other.monthsToExpire, monthsToExpire) ||
                other.monthsToExpire == monthsToExpire) &&
            (identical(other.servicePeriodDuration, servicePeriodDuration) ||
                other.servicePeriodDuration == servicePeriodDuration) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      arName,
      enName,
      price,
      servicePeriod,
      rootoshNumber,
      expiresAt,
      rootoshs,
      monthsToExpire,
      servicePeriodDuration,
      icon);

  /// Create a copy of ServiceObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServiceObjectImplCopyWith<_$ServiceObjectImpl> get copyWith =>
      __$$ServiceObjectImplCopyWithImpl<_$ServiceObjectImpl>(this, _$identity);
}

abstract class _ServiceObject implements ServiceObject {
  factory _ServiceObject(
      final TextEditingController arName,
      final TextEditingController enName,
      final TextEditingController price,
      final TextEditingController servicePeriod,
      final TextEditingController rootoshNumber,
      final TextEditingController expiresAt,
      final int rootoshs,
      final int monthsToExpire,
      final Duration? servicePeriodDuration,
      final File? icon) = _$ServiceObjectImpl;

  @override
  TextEditingController get arName;
  @override
  TextEditingController get enName;
  @override
  TextEditingController get price;
  @override
  TextEditingController get servicePeriod;
  @override
  TextEditingController get rootoshNumber;
  @override
  TextEditingController get expiresAt;
  @override
  int get rootoshs;
  @override
  int get monthsToExpire;
  @override
  Duration? get servicePeriodDuration;
  @override
  File? get icon;

  /// Create a copy of ServiceObject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServiceObjectImplCopyWith<_$ServiceObjectImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$OfferObject {
  TextEditingController get arNameController =>
      throw _privateConstructorUsedError;
  TextEditingController get enNameController =>
      throw _privateConstructorUsedError;
  TextEditingController get startsDateController =>
      throw _privateConstructorUsedError;
  TextEditingController get expiresDateController =>
      throw _privateConstructorUsedError;
  TextEditingController get startsTimeController =>
      throw _privateConstructorUsedError;
  TextEditingController get expiresTimeController =>
      throw _privateConstructorUsedError;
  TextEditingController get percentageController =>
      throw _privateConstructorUsedError;
  double get percentage => throw _privateConstructorUsedError;
  double get totalValue => throw _privateConstructorUsedError;
  double get totalAfterDiscount => throw _privateConstructorUsedError;
  DateTime? get startsDate => throw _privateConstructorUsedError;
  DateTime? get expiresDate => throw _privateConstructorUsedError;
  DateTime? get startsTime => throw _privateConstructorUsedError;
  DateTime? get expiresTime => throw _privateConstructorUsedError;
  List<SystemService> get services => throw _privateConstructorUsedError;
  List<Branch> get branches => throw _privateConstructorUsedError;

  /// Create a copy of OfferObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OfferObjectCopyWith<OfferObject> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OfferObjectCopyWith<$Res> {
  factory $OfferObjectCopyWith(
          OfferObject value, $Res Function(OfferObject) then) =
      _$OfferObjectCopyWithImpl<$Res, OfferObject>;
  @useResult
  $Res call(
      {TextEditingController arNameController,
      TextEditingController enNameController,
      TextEditingController startsDateController,
      TextEditingController expiresDateController,
      TextEditingController startsTimeController,
      TextEditingController expiresTimeController,
      TextEditingController percentageController,
      double percentage,
      double totalValue,
      double totalAfterDiscount,
      DateTime? startsDate,
      DateTime? expiresDate,
      DateTime? startsTime,
      DateTime? expiresTime,
      List<SystemService> services,
      List<Branch> branches});
}

/// @nodoc
class _$OfferObjectCopyWithImpl<$Res, $Val extends OfferObject>
    implements $OfferObjectCopyWith<$Res> {
  _$OfferObjectCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OfferObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? arNameController = null,
    Object? enNameController = null,
    Object? startsDateController = null,
    Object? expiresDateController = null,
    Object? startsTimeController = null,
    Object? expiresTimeController = null,
    Object? percentageController = null,
    Object? percentage = null,
    Object? totalValue = null,
    Object? totalAfterDiscount = null,
    Object? startsDate = freezed,
    Object? expiresDate = freezed,
    Object? startsTime = freezed,
    Object? expiresTime = freezed,
    Object? services = null,
    Object? branches = null,
  }) {
    return _then(_value.copyWith(
      arNameController: null == arNameController
          ? _value.arNameController
          : arNameController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      enNameController: null == enNameController
          ? _value.enNameController
          : enNameController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      startsDateController: null == startsDateController
          ? _value.startsDateController
          : startsDateController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      expiresDateController: null == expiresDateController
          ? _value.expiresDateController
          : expiresDateController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      startsTimeController: null == startsTimeController
          ? _value.startsTimeController
          : startsTimeController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      expiresTimeController: null == expiresTimeController
          ? _value.expiresTimeController
          : expiresTimeController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      percentageController: null == percentageController
          ? _value.percentageController
          : percentageController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      percentage: null == percentage
          ? _value.percentage
          : percentage // ignore: cast_nullable_to_non_nullable
              as double,
      totalValue: null == totalValue
          ? _value.totalValue
          : totalValue // ignore: cast_nullable_to_non_nullable
              as double,
      totalAfterDiscount: null == totalAfterDiscount
          ? _value.totalAfterDiscount
          : totalAfterDiscount // ignore: cast_nullable_to_non_nullable
              as double,
      startsDate: freezed == startsDate
          ? _value.startsDate
          : startsDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      expiresDate: freezed == expiresDate
          ? _value.expiresDate
          : expiresDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      startsTime: freezed == startsTime
          ? _value.startsTime
          : startsTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      expiresTime: freezed == expiresTime
          ? _value.expiresTime
          : expiresTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      services: null == services
          ? _value.services
          : services // ignore: cast_nullable_to_non_nullable
              as List<SystemService>,
      branches: null == branches
          ? _value.branches
          : branches // ignore: cast_nullable_to_non_nullable
              as List<Branch>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OfferObjectImplCopyWith<$Res>
    implements $OfferObjectCopyWith<$Res> {
  factory _$$OfferObjectImplCopyWith(
          _$OfferObjectImpl value, $Res Function(_$OfferObjectImpl) then) =
      __$$OfferObjectImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {TextEditingController arNameController,
      TextEditingController enNameController,
      TextEditingController startsDateController,
      TextEditingController expiresDateController,
      TextEditingController startsTimeController,
      TextEditingController expiresTimeController,
      TextEditingController percentageController,
      double percentage,
      double totalValue,
      double totalAfterDiscount,
      DateTime? startsDate,
      DateTime? expiresDate,
      DateTime? startsTime,
      DateTime? expiresTime,
      List<SystemService> services,
      List<Branch> branches});
}

/// @nodoc
class __$$OfferObjectImplCopyWithImpl<$Res>
    extends _$OfferObjectCopyWithImpl<$Res, _$OfferObjectImpl>
    implements _$$OfferObjectImplCopyWith<$Res> {
  __$$OfferObjectImplCopyWithImpl(
      _$OfferObjectImpl _value, $Res Function(_$OfferObjectImpl) _then)
      : super(_value, _then);

  /// Create a copy of OfferObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? arNameController = null,
    Object? enNameController = null,
    Object? startsDateController = null,
    Object? expiresDateController = null,
    Object? startsTimeController = null,
    Object? expiresTimeController = null,
    Object? percentageController = null,
    Object? percentage = null,
    Object? totalValue = null,
    Object? totalAfterDiscount = null,
    Object? startsDate = freezed,
    Object? expiresDate = freezed,
    Object? startsTime = freezed,
    Object? expiresTime = freezed,
    Object? services = null,
    Object? branches = null,
  }) {
    return _then(_$OfferObjectImpl(
      null == arNameController
          ? _value.arNameController
          : arNameController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == enNameController
          ? _value.enNameController
          : enNameController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == startsDateController
          ? _value.startsDateController
          : startsDateController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == expiresDateController
          ? _value.expiresDateController
          : expiresDateController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == startsTimeController
          ? _value.startsTimeController
          : startsTimeController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == expiresTimeController
          ? _value.expiresTimeController
          : expiresTimeController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == percentageController
          ? _value.percentageController
          : percentageController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == percentage
          ? _value.percentage
          : percentage // ignore: cast_nullable_to_non_nullable
              as double,
      null == totalValue
          ? _value.totalValue
          : totalValue // ignore: cast_nullable_to_non_nullable
              as double,
      null == totalAfterDiscount
          ? _value.totalAfterDiscount
          : totalAfterDiscount // ignore: cast_nullable_to_non_nullable
              as double,
      freezed == startsDate
          ? _value.startsDate
          : startsDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      freezed == expiresDate
          ? _value.expiresDate
          : expiresDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      freezed == startsTime
          ? _value.startsTime
          : startsTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      freezed == expiresTime
          ? _value.expiresTime
          : expiresTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      null == services
          ? _value._services
          : services // ignore: cast_nullable_to_non_nullable
              as List<SystemService>,
      null == branches
          ? _value._branches
          : branches // ignore: cast_nullable_to_non_nullable
              as List<Branch>,
    ));
  }
}

/// @nodoc

class _$OfferObjectImpl implements _OfferObject {
  _$OfferObjectImpl(
      this.arNameController,
      this.enNameController,
      this.startsDateController,
      this.expiresDateController,
      this.startsTimeController,
      this.expiresTimeController,
      this.percentageController,
      this.percentage,
      this.totalValue,
      this.totalAfterDiscount,
      this.startsDate,
      this.expiresDate,
      this.startsTime,
      this.expiresTime,
      final List<SystemService> services,
      final List<Branch> branches)
      : _services = services,
        _branches = branches;

  @override
  final TextEditingController arNameController;
  @override
  final TextEditingController enNameController;
  @override
  final TextEditingController startsDateController;
  @override
  final TextEditingController expiresDateController;
  @override
  final TextEditingController startsTimeController;
  @override
  final TextEditingController expiresTimeController;
  @override
  final TextEditingController percentageController;
  @override
  final double percentage;
  @override
  final double totalValue;
  @override
  final double totalAfterDiscount;
  @override
  final DateTime? startsDate;
  @override
  final DateTime? expiresDate;
  @override
  final DateTime? startsTime;
  @override
  final DateTime? expiresTime;
  final List<SystemService> _services;
  @override
  List<SystemService> get services {
    if (_services is EqualUnmodifiableListView) return _services;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_services);
  }

  final List<Branch> _branches;
  @override
  List<Branch> get branches {
    if (_branches is EqualUnmodifiableListView) return _branches;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_branches);
  }

  @override
  String toString() {
    return 'OfferObject(arNameController: $arNameController, enNameController: $enNameController, startsDateController: $startsDateController, expiresDateController: $expiresDateController, startsTimeController: $startsTimeController, expiresTimeController: $expiresTimeController, percentageController: $percentageController, percentage: $percentage, totalValue: $totalValue, totalAfterDiscount: $totalAfterDiscount, startsDate: $startsDate, expiresDate: $expiresDate, startsTime: $startsTime, expiresTime: $expiresTime, services: $services, branches: $branches)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OfferObjectImpl &&
            (identical(other.arNameController, arNameController) ||
                other.arNameController == arNameController) &&
            (identical(other.enNameController, enNameController) ||
                other.enNameController == enNameController) &&
            (identical(other.startsDateController, startsDateController) ||
                other.startsDateController == startsDateController) &&
            (identical(other.expiresDateController, expiresDateController) ||
                other.expiresDateController == expiresDateController) &&
            (identical(other.startsTimeController, startsTimeController) ||
                other.startsTimeController == startsTimeController) &&
            (identical(other.expiresTimeController, expiresTimeController) ||
                other.expiresTimeController == expiresTimeController) &&
            (identical(other.percentageController, percentageController) ||
                other.percentageController == percentageController) &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage) &&
            (identical(other.totalValue, totalValue) ||
                other.totalValue == totalValue) &&
            (identical(other.totalAfterDiscount, totalAfterDiscount) ||
                other.totalAfterDiscount == totalAfterDiscount) &&
            (identical(other.startsDate, startsDate) ||
                other.startsDate == startsDate) &&
            (identical(other.expiresDate, expiresDate) ||
                other.expiresDate == expiresDate) &&
            (identical(other.startsTime, startsTime) ||
                other.startsTime == startsTime) &&
            (identical(other.expiresTime, expiresTime) ||
                other.expiresTime == expiresTime) &&
            const DeepCollectionEquality().equals(other._services, _services) &&
            const DeepCollectionEquality().equals(other._branches, _branches));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      arNameController,
      enNameController,
      startsDateController,
      expiresDateController,
      startsTimeController,
      expiresTimeController,
      percentageController,
      percentage,
      totalValue,
      totalAfterDiscount,
      startsDate,
      expiresDate,
      startsTime,
      expiresTime,
      const DeepCollectionEquality().hash(_services),
      const DeepCollectionEquality().hash(_branches));

  /// Create a copy of OfferObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OfferObjectImplCopyWith<_$OfferObjectImpl> get copyWith =>
      __$$OfferObjectImplCopyWithImpl<_$OfferObjectImpl>(this, _$identity);
}

abstract class _OfferObject implements OfferObject {
  factory _OfferObject(
      final TextEditingController arNameController,
      final TextEditingController enNameController,
      final TextEditingController startsDateController,
      final TextEditingController expiresDateController,
      final TextEditingController startsTimeController,
      final TextEditingController expiresTimeController,
      final TextEditingController percentageController,
      final double percentage,
      final double totalValue,
      final double totalAfterDiscount,
      final DateTime? startsDate,
      final DateTime? expiresDate,
      final DateTime? startsTime,
      final DateTime? expiresTime,
      final List<SystemService> services,
      final List<Branch> branches) = _$OfferObjectImpl;

  @override
  TextEditingController get arNameController;
  @override
  TextEditingController get enNameController;
  @override
  TextEditingController get startsDateController;
  @override
  TextEditingController get expiresDateController;
  @override
  TextEditingController get startsTimeController;
  @override
  TextEditingController get expiresTimeController;
  @override
  TextEditingController get percentageController;
  @override
  double get percentage;
  @override
  double get totalValue;
  @override
  double get totalAfterDiscount;
  @override
  DateTime? get startsDate;
  @override
  DateTime? get expiresDate;
  @override
  DateTime? get startsTime;
  @override
  DateTime? get expiresTime;
  @override
  List<SystemService> get services;
  @override
  List<Branch> get branches;

  /// Create a copy of OfferObject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OfferObjectImplCopyWith<_$OfferObjectImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PaginationObject {
  int get limit => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  bool get reachedMaxPages => throw _privateConstructorUsedError;
  String get sortBy => throw _privateConstructorUsedError;
  SortType get order => throw _privateConstructorUsedError;
  List<OrderStatus>? get orderStatus => throw _privateConstructorUsedError;
  List<OrderPaymentStatus>? get paymentStatus =>
      throw _privateConstructorUsedError;
  String? get serviceId => throw _privateConstructorUsedError;
  String? get filterText => throw _privateConstructorUsedError;

  /// Create a copy of PaginationObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaginationObjectCopyWith<PaginationObject> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaginationObjectCopyWith<$Res> {
  factory $PaginationObjectCopyWith(
          PaginationObject value, $Res Function(PaginationObject) then) =
      _$PaginationObjectCopyWithImpl<$Res, PaginationObject>;
  @useResult
  $Res call(
      {int limit,
      int currentPage,
      bool reachedMaxPages,
      String sortBy,
      SortType order,
      List<OrderStatus>? orderStatus,
      List<OrderPaymentStatus>? paymentStatus,
      String? serviceId,
      String? filterText});
}

/// @nodoc
class _$PaginationObjectCopyWithImpl<$Res, $Val extends PaginationObject>
    implements $PaginationObjectCopyWith<$Res> {
  _$PaginationObjectCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaginationObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = null,
    Object? currentPage = null,
    Object? reachedMaxPages = null,
    Object? sortBy = null,
    Object? order = null,
    Object? orderStatus = freezed,
    Object? paymentStatus = freezed,
    Object? serviceId = freezed,
    Object? filterText = freezed,
  }) {
    return _then(_value.copyWith(
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      reachedMaxPages: null == reachedMaxPages
          ? _value.reachedMaxPages
          : reachedMaxPages // ignore: cast_nullable_to_non_nullable
              as bool,
      sortBy: null == sortBy
          ? _value.sortBy
          : sortBy // ignore: cast_nullable_to_non_nullable
              as String,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as SortType,
      orderStatus: freezed == orderStatus
          ? _value.orderStatus
          : orderStatus // ignore: cast_nullable_to_non_nullable
              as List<OrderStatus>?,
      paymentStatus: freezed == paymentStatus
          ? _value.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as List<OrderPaymentStatus>?,
      serviceId: freezed == serviceId
          ? _value.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      filterText: freezed == filterText
          ? _value.filterText
          : filterText // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaginationObjectImplCopyWith<$Res>
    implements $PaginationObjectCopyWith<$Res> {
  factory _$$PaginationObjectImplCopyWith(_$PaginationObjectImpl value,
          $Res Function(_$PaginationObjectImpl) then) =
      __$$PaginationObjectImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int limit,
      int currentPage,
      bool reachedMaxPages,
      String sortBy,
      SortType order,
      List<OrderStatus>? orderStatus,
      List<OrderPaymentStatus>? paymentStatus,
      String? serviceId,
      String? filterText});
}

/// @nodoc
class __$$PaginationObjectImplCopyWithImpl<$Res>
    extends _$PaginationObjectCopyWithImpl<$Res, _$PaginationObjectImpl>
    implements _$$PaginationObjectImplCopyWith<$Res> {
  __$$PaginationObjectImplCopyWithImpl(_$PaginationObjectImpl _value,
      $Res Function(_$PaginationObjectImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaginationObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = null,
    Object? currentPage = null,
    Object? reachedMaxPages = null,
    Object? sortBy = null,
    Object? order = null,
    Object? orderStatus = freezed,
    Object? paymentStatus = freezed,
    Object? serviceId = freezed,
    Object? filterText = freezed,
  }) {
    return _then(_$PaginationObjectImpl(
      null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
      null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      null == reachedMaxPages
          ? _value.reachedMaxPages
          : reachedMaxPages // ignore: cast_nullable_to_non_nullable
              as bool,
      null == sortBy
          ? _value.sortBy
          : sortBy // ignore: cast_nullable_to_non_nullable
              as String,
      null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as SortType,
      freezed == orderStatus
          ? _value._orderStatus
          : orderStatus // ignore: cast_nullable_to_non_nullable
              as List<OrderStatus>?,
      freezed == paymentStatus
          ? _value._paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as List<OrderPaymentStatus>?,
      freezed == serviceId
          ? _value.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      freezed == filterText
          ? _value.filterText
          : filterText // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$PaginationObjectImpl implements _PaginationObject {
  _$PaginationObjectImpl(
      this.limit,
      this.currentPage,
      this.reachedMaxPages,
      this.sortBy,
      this.order,
      final List<OrderStatus>? orderStatus,
      final List<OrderPaymentStatus>? paymentStatus,
      this.serviceId,
      this.filterText)
      : _orderStatus = orderStatus,
        _paymentStatus = paymentStatus;

  @override
  final int limit;
  @override
  final int currentPage;
  @override
  final bool reachedMaxPages;
  @override
  final String sortBy;
  @override
  final SortType order;
  final List<OrderStatus>? _orderStatus;
  @override
  List<OrderStatus>? get orderStatus {
    final value = _orderStatus;
    if (value == null) return null;
    if (_orderStatus is EqualUnmodifiableListView) return _orderStatus;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<OrderPaymentStatus>? _paymentStatus;
  @override
  List<OrderPaymentStatus>? get paymentStatus {
    final value = _paymentStatus;
    if (value == null) return null;
    if (_paymentStatus is EqualUnmodifiableListView) return _paymentStatus;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? serviceId;
  @override
  final String? filterText;

  @override
  String toString() {
    return 'PaginationObject(limit: $limit, currentPage: $currentPage, reachedMaxPages: $reachedMaxPages, sortBy: $sortBy, order: $order, orderStatus: $orderStatus, paymentStatus: $paymentStatus, serviceId: $serviceId, filterText: $filterText)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaginationObjectImpl &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.reachedMaxPages, reachedMaxPages) ||
                other.reachedMaxPages == reachedMaxPages) &&
            (identical(other.sortBy, sortBy) || other.sortBy == sortBy) &&
            (identical(other.order, order) || other.order == order) &&
            const DeepCollectionEquality()
                .equals(other._orderStatus, _orderStatus) &&
            const DeepCollectionEquality()
                .equals(other._paymentStatus, _paymentStatus) &&
            (identical(other.serviceId, serviceId) ||
                other.serviceId == serviceId) &&
            (identical(other.filterText, filterText) ||
                other.filterText == filterText));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      limit,
      currentPage,
      reachedMaxPages,
      sortBy,
      order,
      const DeepCollectionEquality().hash(_orderStatus),
      const DeepCollectionEquality().hash(_paymentStatus),
      serviceId,
      filterText);

  /// Create a copy of PaginationObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaginationObjectImplCopyWith<_$PaginationObjectImpl> get copyWith =>
      __$$PaginationObjectImplCopyWithImpl<_$PaginationObjectImpl>(
          this, _$identity);
}

abstract class _PaginationObject implements PaginationObject {
  factory _PaginationObject(
      final int limit,
      final int currentPage,
      final bool reachedMaxPages,
      final String sortBy,
      final SortType order,
      final List<OrderStatus>? orderStatus,
      final List<OrderPaymentStatus>? paymentStatus,
      final String? serviceId,
      final String? filterText) = _$PaginationObjectImpl;

  @override
  int get limit;
  @override
  int get currentPage;
  @override
  bool get reachedMaxPages;
  @override
  String get sortBy;
  @override
  SortType get order;
  @override
  List<OrderStatus>? get orderStatus;
  @override
  List<OrderPaymentStatus>? get paymentStatus;
  @override
  String? get serviceId;
  @override
  String? get filterText;

  /// Create a copy of PaginationObject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaginationObjectImplCopyWith<_$PaginationObjectImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$EmployeeObject {
  TextEditingController get arNameController =>
      throw _privateConstructorUsedError;
  TextEditingController get enNameController =>
      throw _privateConstructorUsedError;
  TextEditingController get emailController =>
      throw _privateConstructorUsedError;
  TextEditingController get phoneController =>
      throw _privateConstructorUsedError;
  TextEditingController get passwordController =>
      throw _privateConstructorUsedError;
  TextEditingController get workingHoursController =>
      throw _privateConstructorUsedError;
  TextEditingController get branchController =>
      throw _privateConstructorUsedError;
  TextEditingController get typeController =>
      throw _privateConstructorUsedError;
  TextEditingController get positionController =>
      throw _privateConstructorUsedError;
  String get countryCode => throw _privateConstructorUsedError;
  int get workingHours => throw _privateConstructorUsedError;
  Branch? get branch => throw _privateConstructorUsedError;
  EmployeeType? get type => throw _privateConstructorUsedError;
  EmployeePosition? get position => throw _privateConstructorUsedError;
  File? get image => throw _privateConstructorUsedError;

  /// Create a copy of EmployeeObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmployeeObjectCopyWith<EmployeeObject> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeeObjectCopyWith<$Res> {
  factory $EmployeeObjectCopyWith(
          EmployeeObject value, $Res Function(EmployeeObject) then) =
      _$EmployeeObjectCopyWithImpl<$Res, EmployeeObject>;
  @useResult
  $Res call(
      {TextEditingController arNameController,
      TextEditingController enNameController,
      TextEditingController emailController,
      TextEditingController phoneController,
      TextEditingController passwordController,
      TextEditingController workingHoursController,
      TextEditingController branchController,
      TextEditingController typeController,
      TextEditingController positionController,
      String countryCode,
      int workingHours,
      Branch? branch,
      EmployeeType? type,
      EmployeePosition? position,
      File? image});
}

/// @nodoc
class _$EmployeeObjectCopyWithImpl<$Res, $Val extends EmployeeObject>
    implements $EmployeeObjectCopyWith<$Res> {
  _$EmployeeObjectCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmployeeObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? arNameController = null,
    Object? enNameController = null,
    Object? emailController = null,
    Object? phoneController = null,
    Object? passwordController = null,
    Object? workingHoursController = null,
    Object? branchController = null,
    Object? typeController = null,
    Object? positionController = null,
    Object? countryCode = null,
    Object? workingHours = null,
    Object? branch = freezed,
    Object? type = freezed,
    Object? position = freezed,
    Object? image = freezed,
  }) {
    return _then(_value.copyWith(
      arNameController: null == arNameController
          ? _value.arNameController
          : arNameController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      enNameController: null == enNameController
          ? _value.enNameController
          : enNameController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      emailController: null == emailController
          ? _value.emailController
          : emailController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      phoneController: null == phoneController
          ? _value.phoneController
          : phoneController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      passwordController: null == passwordController
          ? _value.passwordController
          : passwordController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      workingHoursController: null == workingHoursController
          ? _value.workingHoursController
          : workingHoursController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      branchController: null == branchController
          ? _value.branchController
          : branchController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      typeController: null == typeController
          ? _value.typeController
          : typeController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      positionController: null == positionController
          ? _value.positionController
          : positionController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      workingHours: null == workingHours
          ? _value.workingHours
          : workingHours // ignore: cast_nullable_to_non_nullable
              as int,
      branch: freezed == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as Branch?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as EmployeeType?,
      position: freezed == position
          ? _value.position
          : position // ignore: cast_nullable_to_non_nullable
              as EmployeePosition?,
      image: freezed == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as File?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EmployeeObjectImplCopyWith<$Res>
    implements $EmployeeObjectCopyWith<$Res> {
  factory _$$EmployeeObjectImplCopyWith(_$EmployeeObjectImpl value,
          $Res Function(_$EmployeeObjectImpl) then) =
      __$$EmployeeObjectImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {TextEditingController arNameController,
      TextEditingController enNameController,
      TextEditingController emailController,
      TextEditingController phoneController,
      TextEditingController passwordController,
      TextEditingController workingHoursController,
      TextEditingController branchController,
      TextEditingController typeController,
      TextEditingController positionController,
      String countryCode,
      int workingHours,
      Branch? branch,
      EmployeeType? type,
      EmployeePosition? position,
      File? image});
}

/// @nodoc
class __$$EmployeeObjectImplCopyWithImpl<$Res>
    extends _$EmployeeObjectCopyWithImpl<$Res, _$EmployeeObjectImpl>
    implements _$$EmployeeObjectImplCopyWith<$Res> {
  __$$EmployeeObjectImplCopyWithImpl(
      _$EmployeeObjectImpl _value, $Res Function(_$EmployeeObjectImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmployeeObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? arNameController = null,
    Object? enNameController = null,
    Object? emailController = null,
    Object? phoneController = null,
    Object? passwordController = null,
    Object? workingHoursController = null,
    Object? branchController = null,
    Object? typeController = null,
    Object? positionController = null,
    Object? countryCode = null,
    Object? workingHours = null,
    Object? branch = freezed,
    Object? type = freezed,
    Object? position = freezed,
    Object? image = freezed,
  }) {
    return _then(_$EmployeeObjectImpl(
      null == arNameController
          ? _value.arNameController
          : arNameController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == enNameController
          ? _value.enNameController
          : enNameController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == emailController
          ? _value.emailController
          : emailController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == phoneController
          ? _value.phoneController
          : phoneController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == passwordController
          ? _value.passwordController
          : passwordController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == workingHoursController
          ? _value.workingHoursController
          : workingHoursController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == branchController
          ? _value.branchController
          : branchController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == typeController
          ? _value.typeController
          : typeController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == positionController
          ? _value.positionController
          : positionController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      null == workingHours
          ? _value.workingHours
          : workingHours // ignore: cast_nullable_to_non_nullable
              as int,
      freezed == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as Branch?,
      freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as EmployeeType?,
      freezed == position
          ? _value.position
          : position // ignore: cast_nullable_to_non_nullable
              as EmployeePosition?,
      freezed == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as File?,
    ));
  }
}

/// @nodoc

class _$EmployeeObjectImpl implements _EmployeeObject {
  _$EmployeeObjectImpl(
      this.arNameController,
      this.enNameController,
      this.emailController,
      this.phoneController,
      this.passwordController,
      this.workingHoursController,
      this.branchController,
      this.typeController,
      this.positionController,
      this.countryCode,
      this.workingHours,
      this.branch,
      this.type,
      this.position,
      this.image);

  @override
  final TextEditingController arNameController;
  @override
  final TextEditingController enNameController;
  @override
  final TextEditingController emailController;
  @override
  final TextEditingController phoneController;
  @override
  final TextEditingController passwordController;
  @override
  final TextEditingController workingHoursController;
  @override
  final TextEditingController branchController;
  @override
  final TextEditingController typeController;
  @override
  final TextEditingController positionController;
  @override
  final String countryCode;
  @override
  final int workingHours;
  @override
  final Branch? branch;
  @override
  final EmployeeType? type;
  @override
  final EmployeePosition? position;
  @override
  final File? image;

  @override
  String toString() {
    return 'EmployeeObject(arNameController: $arNameController, enNameController: $enNameController, emailController: $emailController, phoneController: $phoneController, passwordController: $passwordController, workingHoursController: $workingHoursController, branchController: $branchController, typeController: $typeController, positionController: $positionController, countryCode: $countryCode, workingHours: $workingHours, branch: $branch, type: $type, position: $position, image: $image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeeObjectImpl &&
            (identical(other.arNameController, arNameController) ||
                other.arNameController == arNameController) &&
            (identical(other.enNameController, enNameController) ||
                other.enNameController == enNameController) &&
            (identical(other.emailController, emailController) ||
                other.emailController == emailController) &&
            (identical(other.phoneController, phoneController) ||
                other.phoneController == phoneController) &&
            (identical(other.passwordController, passwordController) ||
                other.passwordController == passwordController) &&
            (identical(other.workingHoursController, workingHoursController) ||
                other.workingHoursController == workingHoursController) &&
            (identical(other.branchController, branchController) ||
                other.branchController == branchController) &&
            (identical(other.typeController, typeController) ||
                other.typeController == typeController) &&
            (identical(other.positionController, positionController) ||
                other.positionController == positionController) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.workingHours, workingHours) ||
                other.workingHours == workingHours) &&
            (identical(other.branch, branch) || other.branch == branch) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.image, image) || other.image == image));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      arNameController,
      enNameController,
      emailController,
      phoneController,
      passwordController,
      workingHoursController,
      branchController,
      typeController,
      positionController,
      countryCode,
      workingHours,
      branch,
      type,
      position,
      image);

  /// Create a copy of EmployeeObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeeObjectImplCopyWith<_$EmployeeObjectImpl> get copyWith =>
      __$$EmployeeObjectImplCopyWithImpl<_$EmployeeObjectImpl>(
          this, _$identity);
}

abstract class _EmployeeObject implements EmployeeObject {
  factory _EmployeeObject(
      final TextEditingController arNameController,
      final TextEditingController enNameController,
      final TextEditingController emailController,
      final TextEditingController phoneController,
      final TextEditingController passwordController,
      final TextEditingController workingHoursController,
      final TextEditingController branchController,
      final TextEditingController typeController,
      final TextEditingController positionController,
      final String countryCode,
      final int workingHours,
      final Branch? branch,
      final EmployeeType? type,
      final EmployeePosition? position,
      final File? image) = _$EmployeeObjectImpl;

  @override
  TextEditingController get arNameController;
  @override
  TextEditingController get enNameController;
  @override
  TextEditingController get emailController;
  @override
  TextEditingController get phoneController;
  @override
  TextEditingController get passwordController;
  @override
  TextEditingController get workingHoursController;
  @override
  TextEditingController get branchController;
  @override
  TextEditingController get typeController;
  @override
  TextEditingController get positionController;
  @override
  String get countryCode;
  @override
  int get workingHours;
  @override
  Branch? get branch;
  @override
  EmployeeType? get type;
  @override
  EmployeePosition? get position;
  @override
  File? get image;

  /// Create a copy of EmployeeObject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmployeeObjectImplCopyWith<_$EmployeeObjectImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ReservationObject {
  String get countryCode => throw _privateConstructorUsedError;
  double get totalCost => throw _privateConstructorUsedError;
  Duration get totalDuration => throw _privateConstructorUsedError;
  DateTime? get clientBirthdate => throw _privateConstructorUsedError;
  DateTime? get date => throw _privateConstructorUsedError;
  DateTime? get time => throw _privateConstructorUsedError;
  File? get deposit => throw _privateConstructorUsedError;
  Branch? get branch => throw _privateConstructorUsedError;
  Offer? get offer => throw _privateConstructorUsedError;
  PaymentMethod? get paymentMethod => throw _privateConstructorUsedError;
  List<SystemService> get services => throw _privateConstructorUsedError;
  TextEditingController get clientNameController =>
      throw _privateConstructorUsedError;
  TextEditingController get phoneController =>
      throw _privateConstructorUsedError;
  TextEditingController get notesController =>
      throw _privateConstructorUsedError;

  /// Create a copy of ReservationObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReservationObjectCopyWith<ReservationObject> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReservationObjectCopyWith<$Res> {
  factory $ReservationObjectCopyWith(
          ReservationObject value, $Res Function(ReservationObject) then) =
      _$ReservationObjectCopyWithImpl<$Res, ReservationObject>;
  @useResult
  $Res call(
      {String countryCode,
      double totalCost,
      Duration totalDuration,
      DateTime? clientBirthdate,
      DateTime? date,
      DateTime? time,
      File? deposit,
      Branch? branch,
      Offer? offer,
      PaymentMethod? paymentMethod,
      List<SystemService> services,
      TextEditingController clientNameController,
      TextEditingController phoneController,
      TextEditingController notesController});
}

/// @nodoc
class _$ReservationObjectCopyWithImpl<$Res, $Val extends ReservationObject>
    implements $ReservationObjectCopyWith<$Res> {
  _$ReservationObjectCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReservationObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? countryCode = null,
    Object? totalCost = null,
    Object? totalDuration = null,
    Object? clientBirthdate = freezed,
    Object? date = freezed,
    Object? time = freezed,
    Object? deposit = freezed,
    Object? branch = freezed,
    Object? offer = freezed,
    Object? paymentMethod = freezed,
    Object? services = null,
    Object? clientNameController = null,
    Object? phoneController = null,
    Object? notesController = null,
  }) {
    return _then(_value.copyWith(
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      totalCost: null == totalCost
          ? _value.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
      totalDuration: null == totalDuration
          ? _value.totalDuration
          : totalDuration // ignore: cast_nullable_to_non_nullable
              as Duration,
      clientBirthdate: freezed == clientBirthdate
          ? _value.clientBirthdate
          : clientBirthdate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      time: freezed == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deposit: freezed == deposit
          ? _value.deposit
          : deposit // ignore: cast_nullable_to_non_nullable
              as File?,
      branch: freezed == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as Branch?,
      offer: freezed == offer
          ? _value.offer
          : offer // ignore: cast_nullable_to_non_nullable
              as Offer?,
      paymentMethod: freezed == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as PaymentMethod?,
      services: null == services
          ? _value.services
          : services // ignore: cast_nullable_to_non_nullable
              as List<SystemService>,
      clientNameController: null == clientNameController
          ? _value.clientNameController
          : clientNameController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      phoneController: null == phoneController
          ? _value.phoneController
          : phoneController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      notesController: null == notesController
          ? _value.notesController
          : notesController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReservationObjectImplCopyWith<$Res>
    implements $ReservationObjectCopyWith<$Res> {
  factory _$$ReservationObjectImplCopyWith(_$ReservationObjectImpl value,
          $Res Function(_$ReservationObjectImpl) then) =
      __$$ReservationObjectImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String countryCode,
      double totalCost,
      Duration totalDuration,
      DateTime? clientBirthdate,
      DateTime? date,
      DateTime? time,
      File? deposit,
      Branch? branch,
      Offer? offer,
      PaymentMethod? paymentMethod,
      List<SystemService> services,
      TextEditingController clientNameController,
      TextEditingController phoneController,
      TextEditingController notesController});
}

/// @nodoc
class __$$ReservationObjectImplCopyWithImpl<$Res>
    extends _$ReservationObjectCopyWithImpl<$Res, _$ReservationObjectImpl>
    implements _$$ReservationObjectImplCopyWith<$Res> {
  __$$ReservationObjectImplCopyWithImpl(_$ReservationObjectImpl _value,
      $Res Function(_$ReservationObjectImpl) _then)
      : super(_value, _then);

  /// Create a copy of ReservationObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? countryCode = null,
    Object? totalCost = null,
    Object? totalDuration = null,
    Object? clientBirthdate = freezed,
    Object? date = freezed,
    Object? time = freezed,
    Object? deposit = freezed,
    Object? branch = freezed,
    Object? offer = freezed,
    Object? paymentMethod = freezed,
    Object? services = null,
    Object? clientNameController = null,
    Object? phoneController = null,
    Object? notesController = null,
  }) {
    return _then(_$ReservationObjectImpl(
      null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      null == totalCost
          ? _value.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
      null == totalDuration
          ? _value.totalDuration
          : totalDuration // ignore: cast_nullable_to_non_nullable
              as Duration,
      freezed == clientBirthdate
          ? _value.clientBirthdate
          : clientBirthdate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      freezed == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      freezed == deposit
          ? _value.deposit
          : deposit // ignore: cast_nullable_to_non_nullable
              as File?,
      freezed == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as Branch?,
      freezed == offer
          ? _value.offer
          : offer // ignore: cast_nullable_to_non_nullable
              as Offer?,
      freezed == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as PaymentMethod?,
      null == services
          ? _value._services
          : services // ignore: cast_nullable_to_non_nullable
              as List<SystemService>,
      null == clientNameController
          ? _value.clientNameController
          : clientNameController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == phoneController
          ? _value.phoneController
          : phoneController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
      null == notesController
          ? _value.notesController
          : notesController // ignore: cast_nullable_to_non_nullable
              as TextEditingController,
    ));
  }
}

/// @nodoc

class _$ReservationObjectImpl implements _ReservationObject {
  _$ReservationObjectImpl(
      this.countryCode,
      this.totalCost,
      this.totalDuration,
      this.clientBirthdate,
      this.date,
      this.time,
      this.deposit,
      this.branch,
      this.offer,
      this.paymentMethod,
      final List<SystemService> services,
      this.clientNameController,
      this.phoneController,
      this.notesController)
      : _services = services;

  @override
  final String countryCode;
  @override
  final double totalCost;
  @override
  final Duration totalDuration;
  @override
  final DateTime? clientBirthdate;
  @override
  final DateTime? date;
  @override
  final DateTime? time;
  @override
  final File? deposit;
  @override
  final Branch? branch;
  @override
  final Offer? offer;
  @override
  final PaymentMethod? paymentMethod;
  final List<SystemService> _services;
  @override
  List<SystemService> get services {
    if (_services is EqualUnmodifiableListView) return _services;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_services);
  }

  @override
  final TextEditingController clientNameController;
  @override
  final TextEditingController phoneController;
  @override
  final TextEditingController notesController;

  @override
  String toString() {
    return 'ReservationObject(countryCode: $countryCode, totalCost: $totalCost, totalDuration: $totalDuration, clientBirthdate: $clientBirthdate, date: $date, time: $time, deposit: $deposit, branch: $branch, offer: $offer, paymentMethod: $paymentMethod, services: $services, clientNameController: $clientNameController, phoneController: $phoneController, notesController: $notesController)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReservationObjectImpl &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.totalCost, totalCost) ||
                other.totalCost == totalCost) &&
            (identical(other.totalDuration, totalDuration) ||
                other.totalDuration == totalDuration) &&
            (identical(other.clientBirthdate, clientBirthdate) ||
                other.clientBirthdate == clientBirthdate) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.deposit, deposit) || other.deposit == deposit) &&
            (identical(other.branch, branch) || other.branch == branch) &&
            (identical(other.offer, offer) || other.offer == offer) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            const DeepCollectionEquality().equals(other._services, _services) &&
            (identical(other.clientNameController, clientNameController) ||
                other.clientNameController == clientNameController) &&
            (identical(other.phoneController, phoneController) ||
                other.phoneController == phoneController) &&
            (identical(other.notesController, notesController) ||
                other.notesController == notesController));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      countryCode,
      totalCost,
      totalDuration,
      clientBirthdate,
      date,
      time,
      deposit,
      branch,
      offer,
      paymentMethod,
      const DeepCollectionEquality().hash(_services),
      clientNameController,
      phoneController,
      notesController);

  /// Create a copy of ReservationObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReservationObjectImplCopyWith<_$ReservationObjectImpl> get copyWith =>
      __$$ReservationObjectImplCopyWithImpl<_$ReservationObjectImpl>(
          this, _$identity);
}

abstract class _ReservationObject implements ReservationObject {
  factory _ReservationObject(
      final String countryCode,
      final double totalCost,
      final Duration totalDuration,
      final DateTime? clientBirthdate,
      final DateTime? date,
      final DateTime? time,
      final File? deposit,
      final Branch? branch,
      final Offer? offer,
      final PaymentMethod? paymentMethod,
      final List<SystemService> services,
      final TextEditingController clientNameController,
      final TextEditingController phoneController,
      final TextEditingController notesController) = _$ReservationObjectImpl;

  @override
  String get countryCode;
  @override
  double get totalCost;
  @override
  Duration get totalDuration;
  @override
  DateTime? get clientBirthdate;
  @override
  DateTime? get date;
  @override
  DateTime? get time;
  @override
  File? get deposit;
  @override
  Branch? get branch;
  @override
  Offer? get offer;
  @override
  PaymentMethod? get paymentMethod;
  @override
  List<SystemService> get services;
  @override
  TextEditingController get clientNameController;
  @override
  TextEditingController get phoneController;
  @override
  TextEditingController get notesController;

  /// Create a copy of ReservationObject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReservationObjectImplCopyWith<_$ReservationObjectImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$WeekTimeFrameObject {
  WeekDay? get selectedDay => throw _privateConstructorUsedError;
  List<DayTimeFrameObject> get daysFrames => throw _privateConstructorUsedError;

  /// Create a copy of WeekTimeFrameObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WeekTimeFrameObjectCopyWith<WeekTimeFrameObject> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WeekTimeFrameObjectCopyWith<$Res> {
  factory $WeekTimeFrameObjectCopyWith(
          WeekTimeFrameObject value, $Res Function(WeekTimeFrameObject) then) =
      _$WeekTimeFrameObjectCopyWithImpl<$Res, WeekTimeFrameObject>;
  @useResult
  $Res call({WeekDay? selectedDay, List<DayTimeFrameObject> daysFrames});
}

/// @nodoc
class _$WeekTimeFrameObjectCopyWithImpl<$Res, $Val extends WeekTimeFrameObject>
    implements $WeekTimeFrameObjectCopyWith<$Res> {
  _$WeekTimeFrameObjectCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WeekTimeFrameObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedDay = freezed,
    Object? daysFrames = null,
  }) {
    return _then(_value.copyWith(
      selectedDay: freezed == selectedDay
          ? _value.selectedDay
          : selectedDay // ignore: cast_nullable_to_non_nullable
              as WeekDay?,
      daysFrames: null == daysFrames
          ? _value.daysFrames
          : daysFrames // ignore: cast_nullable_to_non_nullable
              as List<DayTimeFrameObject>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WeekTimeFrameObjectImplCopyWith<$Res>
    implements $WeekTimeFrameObjectCopyWith<$Res> {
  factory _$$WeekTimeFrameObjectImplCopyWith(_$WeekTimeFrameObjectImpl value,
          $Res Function(_$WeekTimeFrameObjectImpl) then) =
      __$$WeekTimeFrameObjectImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({WeekDay? selectedDay, List<DayTimeFrameObject> daysFrames});
}

/// @nodoc
class __$$WeekTimeFrameObjectImplCopyWithImpl<$Res>
    extends _$WeekTimeFrameObjectCopyWithImpl<$Res, _$WeekTimeFrameObjectImpl>
    implements _$$WeekTimeFrameObjectImplCopyWith<$Res> {
  __$$WeekTimeFrameObjectImplCopyWithImpl(_$WeekTimeFrameObjectImpl _value,
      $Res Function(_$WeekTimeFrameObjectImpl) _then)
      : super(_value, _then);

  /// Create a copy of WeekTimeFrameObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedDay = freezed,
    Object? daysFrames = null,
  }) {
    return _then(_$WeekTimeFrameObjectImpl(
      freezed == selectedDay
          ? _value.selectedDay
          : selectedDay // ignore: cast_nullable_to_non_nullable
              as WeekDay?,
      null == daysFrames
          ? _value._daysFrames
          : daysFrames // ignore: cast_nullable_to_non_nullable
              as List<DayTimeFrameObject>,
    ));
  }
}

/// @nodoc

class _$WeekTimeFrameObjectImpl implements _WeekTimeFrameObject {
  _$WeekTimeFrameObjectImpl(
      this.selectedDay, final List<DayTimeFrameObject> daysFrames)
      : _daysFrames = daysFrames;

  @override
  final WeekDay? selectedDay;
  final List<DayTimeFrameObject> _daysFrames;
  @override
  List<DayTimeFrameObject> get daysFrames {
    if (_daysFrames is EqualUnmodifiableListView) return _daysFrames;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_daysFrames);
  }

  @override
  String toString() {
    return 'WeekTimeFrameObject(selectedDay: $selectedDay, daysFrames: $daysFrames)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WeekTimeFrameObjectImpl &&
            (identical(other.selectedDay, selectedDay) ||
                other.selectedDay == selectedDay) &&
            const DeepCollectionEquality()
                .equals(other._daysFrames, _daysFrames));
  }

  @override
  int get hashCode => Object.hash(runtimeType, selectedDay,
      const DeepCollectionEquality().hash(_daysFrames));

  /// Create a copy of WeekTimeFrameObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WeekTimeFrameObjectImplCopyWith<_$WeekTimeFrameObjectImpl> get copyWith =>
      __$$WeekTimeFrameObjectImplCopyWithImpl<_$WeekTimeFrameObjectImpl>(
          this, _$identity);
}

abstract class _WeekTimeFrameObject implements WeekTimeFrameObject {
  factory _WeekTimeFrameObject(final WeekDay? selectedDay,
      final List<DayTimeFrameObject> daysFrames) = _$WeekTimeFrameObjectImpl;

  @override
  WeekDay? get selectedDay;
  @override
  List<DayTimeFrameObject> get daysFrames;

  /// Create a copy of WeekTimeFrameObject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WeekTimeFrameObjectImplCopyWith<_$WeekTimeFrameObjectImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$DayTimeFrameObject {
  WeekDay get day => throw _privateConstructorUsedError;
  List<TimeSlot> get activePeriods => throw _privateConstructorUsedError;

  /// Create a copy of DayTimeFrameObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DayTimeFrameObjectCopyWith<DayTimeFrameObject> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DayTimeFrameObjectCopyWith<$Res> {
  factory $DayTimeFrameObjectCopyWith(
          DayTimeFrameObject value, $Res Function(DayTimeFrameObject) then) =
      _$DayTimeFrameObjectCopyWithImpl<$Res, DayTimeFrameObject>;
  @useResult
  $Res call({WeekDay day, List<TimeSlot> activePeriods});
}

/// @nodoc
class _$DayTimeFrameObjectCopyWithImpl<$Res, $Val extends DayTimeFrameObject>
    implements $DayTimeFrameObjectCopyWith<$Res> {
  _$DayTimeFrameObjectCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DayTimeFrameObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = null,
    Object? activePeriods = null,
  }) {
    return _then(_value.copyWith(
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as WeekDay,
      activePeriods: null == activePeriods
          ? _value.activePeriods
          : activePeriods // ignore: cast_nullable_to_non_nullable
              as List<TimeSlot>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DayTimeFrameObjectImplCopyWith<$Res>
    implements $DayTimeFrameObjectCopyWith<$Res> {
  factory _$$DayTimeFrameObjectImplCopyWith(_$DayTimeFrameObjectImpl value,
          $Res Function(_$DayTimeFrameObjectImpl) then) =
      __$$DayTimeFrameObjectImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({WeekDay day, List<TimeSlot> activePeriods});
}

/// @nodoc
class __$$DayTimeFrameObjectImplCopyWithImpl<$Res>
    extends _$DayTimeFrameObjectCopyWithImpl<$Res, _$DayTimeFrameObjectImpl>
    implements _$$DayTimeFrameObjectImplCopyWith<$Res> {
  __$$DayTimeFrameObjectImplCopyWithImpl(_$DayTimeFrameObjectImpl _value,
      $Res Function(_$DayTimeFrameObjectImpl) _then)
      : super(_value, _then);

  /// Create a copy of DayTimeFrameObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = null,
    Object? activePeriods = null,
  }) {
    return _then(_$DayTimeFrameObjectImpl(
      null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as WeekDay,
      null == activePeriods
          ? _value._activePeriods
          : activePeriods // ignore: cast_nullable_to_non_nullable
              as List<TimeSlot>,
    ));
  }
}

/// @nodoc

class _$DayTimeFrameObjectImpl implements _DayTimeFrameObject {
  _$DayTimeFrameObjectImpl(this.day, final List<TimeSlot> activePeriods)
      : _activePeriods = activePeriods;

  @override
  final WeekDay day;
  final List<TimeSlot> _activePeriods;
  @override
  List<TimeSlot> get activePeriods {
    if (_activePeriods is EqualUnmodifiableListView) return _activePeriods;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activePeriods);
  }

  @override
  String toString() {
    return 'DayTimeFrameObject(day: $day, activePeriods: $activePeriods)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DayTimeFrameObjectImpl &&
            (identical(other.day, day) || other.day == day) &&
            const DeepCollectionEquality()
                .equals(other._activePeriods, _activePeriods));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, day, const DeepCollectionEquality().hash(_activePeriods));

  /// Create a copy of DayTimeFrameObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DayTimeFrameObjectImplCopyWith<_$DayTimeFrameObjectImpl> get copyWith =>
      __$$DayTimeFrameObjectImplCopyWithImpl<_$DayTimeFrameObjectImpl>(
          this, _$identity);
}

abstract class _DayTimeFrameObject implements DayTimeFrameObject {
  factory _DayTimeFrameObject(
          final WeekDay day, final List<TimeSlot> activePeriods) =
      _$DayTimeFrameObjectImpl;

  @override
  WeekDay get day;
  @override
  List<TimeSlot> get activePeriods;

  /// Create a copy of DayTimeFrameObject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DayTimeFrameObjectImplCopyWith<_$DayTimeFrameObjectImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
