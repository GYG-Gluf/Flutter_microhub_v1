// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'freezed.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoginObject {

 TextEditingController get emailController; TextEditingController get passwordController; bool get showPassword; bool get rememberMe;
/// Create a copy of LoginObject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginObjectCopyWith<LoginObject> get copyWith => _$LoginObjectCopyWithImpl<LoginObject>(this as LoginObject, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginObject&&(identical(other.emailController, emailController) || other.emailController == emailController)&&(identical(other.passwordController, passwordController) || other.passwordController == passwordController)&&(identical(other.showPassword, showPassword) || other.showPassword == showPassword)&&(identical(other.rememberMe, rememberMe) || other.rememberMe == rememberMe));
}


@override
int get hashCode => Object.hash(runtimeType,emailController,passwordController,showPassword,rememberMe);

@override
String toString() {
  return 'LoginObject(emailController: $emailController, passwordController: $passwordController, showPassword: $showPassword, rememberMe: $rememberMe)';
}


}

/// @nodoc
abstract mixin class $LoginObjectCopyWith<$Res>  {
  factory $LoginObjectCopyWith(LoginObject value, $Res Function(LoginObject) _then) = _$LoginObjectCopyWithImpl;
@useResult
$Res call({
 TextEditingController emailController, TextEditingController passwordController, bool showPassword, bool rememberMe
});




}
/// @nodoc
class _$LoginObjectCopyWithImpl<$Res>
    implements $LoginObjectCopyWith<$Res> {
  _$LoginObjectCopyWithImpl(this._self, this._then);

  final LoginObject _self;
  final $Res Function(LoginObject) _then;

/// Create a copy of LoginObject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? emailController = null,Object? passwordController = null,Object? showPassword = null,Object? rememberMe = null,}) {
  return _then(_self.copyWith(
emailController: null == emailController ? _self.emailController : emailController // ignore: cast_nullable_to_non_nullable
as TextEditingController,passwordController: null == passwordController ? _self.passwordController : passwordController // ignore: cast_nullable_to_non_nullable
as TextEditingController,showPassword: null == showPassword ? _self.showPassword : showPassword // ignore: cast_nullable_to_non_nullable
as bool,rememberMe: null == rememberMe ? _self.rememberMe : rememberMe // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginObject].
extension LoginObjectPatterns on LoginObject {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginObject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginObject() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginObject value)  $default,){
final _that = this;
switch (_that) {
case _LoginObject():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginObject value)?  $default,){
final _that = this;
switch (_that) {
case _LoginObject() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TextEditingController emailController,  TextEditingController passwordController,  bool showPassword,  bool rememberMe)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginObject() when $default != null:
return $default(_that.emailController,_that.passwordController,_that.showPassword,_that.rememberMe);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TextEditingController emailController,  TextEditingController passwordController,  bool showPassword,  bool rememberMe)  $default,) {final _that = this;
switch (_that) {
case _LoginObject():
return $default(_that.emailController,_that.passwordController,_that.showPassword,_that.rememberMe);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TextEditingController emailController,  TextEditingController passwordController,  bool showPassword,  bool rememberMe)?  $default,) {final _that = this;
switch (_that) {
case _LoginObject() when $default != null:
return $default(_that.emailController,_that.passwordController,_that.showPassword,_that.rememberMe);case _:
  return null;

}
}

}

/// @nodoc


class _LoginObject implements LoginObject {
   _LoginObject(this.emailController, this.passwordController, this.showPassword, this.rememberMe);
  

@override final  TextEditingController emailController;
@override final  TextEditingController passwordController;
@override final  bool showPassword;
@override final  bool rememberMe;

/// Create a copy of LoginObject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginObjectCopyWith<_LoginObject> get copyWith => __$LoginObjectCopyWithImpl<_LoginObject>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginObject&&(identical(other.emailController, emailController) || other.emailController == emailController)&&(identical(other.passwordController, passwordController) || other.passwordController == passwordController)&&(identical(other.showPassword, showPassword) || other.showPassword == showPassword)&&(identical(other.rememberMe, rememberMe) || other.rememberMe == rememberMe));
}


@override
int get hashCode => Object.hash(runtimeType,emailController,passwordController,showPassword,rememberMe);

@override
String toString() {
  return 'LoginObject(emailController: $emailController, passwordController: $passwordController, showPassword: $showPassword, rememberMe: $rememberMe)';
}


}

/// @nodoc
abstract mixin class _$LoginObjectCopyWith<$Res> implements $LoginObjectCopyWith<$Res> {
  factory _$LoginObjectCopyWith(_LoginObject value, $Res Function(_LoginObject) _then) = __$LoginObjectCopyWithImpl;
@override @useResult
$Res call({
 TextEditingController emailController, TextEditingController passwordController, bool showPassword, bool rememberMe
});




}
/// @nodoc
class __$LoginObjectCopyWithImpl<$Res>
    implements _$LoginObjectCopyWith<$Res> {
  __$LoginObjectCopyWithImpl(this._self, this._then);

  final _LoginObject _self;
  final $Res Function(_LoginObject) _then;

/// Create a copy of LoginObject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? emailController = null,Object? passwordController = null,Object? showPassword = null,Object? rememberMe = null,}) {
  return _then(_LoginObject(
null == emailController ? _self.emailController : emailController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == passwordController ? _self.passwordController : passwordController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == showPassword ? _self.showPassword : showPassword // ignore: cast_nullable_to_non_nullable
as bool,null == rememberMe ? _self.rememberMe : rememberMe // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$RegisterObject {

 TextEditingController get nameController; TextEditingController get emailController; TextEditingController get phoneController; TextEditingController get passwordController; TextEditingController get confirmPasswordController; bool get acceptTerms; bool get showPassword; bool get showRePassword;
/// Create a copy of RegisterObject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterObjectCopyWith<RegisterObject> get copyWith => _$RegisterObjectCopyWithImpl<RegisterObject>(this as RegisterObject, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterObject&&(identical(other.nameController, nameController) || other.nameController == nameController)&&(identical(other.emailController, emailController) || other.emailController == emailController)&&(identical(other.phoneController, phoneController) || other.phoneController == phoneController)&&(identical(other.passwordController, passwordController) || other.passwordController == passwordController)&&(identical(other.confirmPasswordController, confirmPasswordController) || other.confirmPasswordController == confirmPasswordController)&&(identical(other.acceptTerms, acceptTerms) || other.acceptTerms == acceptTerms)&&(identical(other.showPassword, showPassword) || other.showPassword == showPassword)&&(identical(other.showRePassword, showRePassword) || other.showRePassword == showRePassword));
}


@override
int get hashCode => Object.hash(runtimeType,nameController,emailController,phoneController,passwordController,confirmPasswordController,acceptTerms,showPassword,showRePassword);

@override
String toString() {
  return 'RegisterObject(nameController: $nameController, emailController: $emailController, phoneController: $phoneController, passwordController: $passwordController, confirmPasswordController: $confirmPasswordController, acceptTerms: $acceptTerms, showPassword: $showPassword, showRePassword: $showRePassword)';
}


}

/// @nodoc
abstract mixin class $RegisterObjectCopyWith<$Res>  {
  factory $RegisterObjectCopyWith(RegisterObject value, $Res Function(RegisterObject) _then) = _$RegisterObjectCopyWithImpl;
@useResult
$Res call({
 TextEditingController nameController, TextEditingController emailController, TextEditingController phoneController, TextEditingController passwordController, TextEditingController confirmPasswordController, bool acceptTerms, bool showPassword, bool showRePassword
});




}
/// @nodoc
class _$RegisterObjectCopyWithImpl<$Res>
    implements $RegisterObjectCopyWith<$Res> {
  _$RegisterObjectCopyWithImpl(this._self, this._then);

  final RegisterObject _self;
  final $Res Function(RegisterObject) _then;

/// Create a copy of RegisterObject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nameController = null,Object? emailController = null,Object? phoneController = null,Object? passwordController = null,Object? confirmPasswordController = null,Object? acceptTerms = null,Object? showPassword = null,Object? showRePassword = null,}) {
  return _then(_self.copyWith(
nameController: null == nameController ? _self.nameController : nameController // ignore: cast_nullable_to_non_nullable
as TextEditingController,emailController: null == emailController ? _self.emailController : emailController // ignore: cast_nullable_to_non_nullable
as TextEditingController,phoneController: null == phoneController ? _self.phoneController : phoneController // ignore: cast_nullable_to_non_nullable
as TextEditingController,passwordController: null == passwordController ? _self.passwordController : passwordController // ignore: cast_nullable_to_non_nullable
as TextEditingController,confirmPasswordController: null == confirmPasswordController ? _self.confirmPasswordController : confirmPasswordController // ignore: cast_nullable_to_non_nullable
as TextEditingController,acceptTerms: null == acceptTerms ? _self.acceptTerms : acceptTerms // ignore: cast_nullable_to_non_nullable
as bool,showPassword: null == showPassword ? _self.showPassword : showPassword // ignore: cast_nullable_to_non_nullable
as bool,showRePassword: null == showRePassword ? _self.showRePassword : showRePassword // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RegisterObject].
extension RegisterObjectPatterns on RegisterObject {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegisterObject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegisterObject() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegisterObject value)  $default,){
final _that = this;
switch (_that) {
case _RegisterObject():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegisterObject value)?  $default,){
final _that = this;
switch (_that) {
case _RegisterObject() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TextEditingController nameController,  TextEditingController emailController,  TextEditingController phoneController,  TextEditingController passwordController,  TextEditingController confirmPasswordController,  bool acceptTerms,  bool showPassword,  bool showRePassword)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegisterObject() when $default != null:
return $default(_that.nameController,_that.emailController,_that.phoneController,_that.passwordController,_that.confirmPasswordController,_that.acceptTerms,_that.showPassword,_that.showRePassword);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TextEditingController nameController,  TextEditingController emailController,  TextEditingController phoneController,  TextEditingController passwordController,  TextEditingController confirmPasswordController,  bool acceptTerms,  bool showPassword,  bool showRePassword)  $default,) {final _that = this;
switch (_that) {
case _RegisterObject():
return $default(_that.nameController,_that.emailController,_that.phoneController,_that.passwordController,_that.confirmPasswordController,_that.acceptTerms,_that.showPassword,_that.showRePassword);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TextEditingController nameController,  TextEditingController emailController,  TextEditingController phoneController,  TextEditingController passwordController,  TextEditingController confirmPasswordController,  bool acceptTerms,  bool showPassword,  bool showRePassword)?  $default,) {final _that = this;
switch (_that) {
case _RegisterObject() when $default != null:
return $default(_that.nameController,_that.emailController,_that.phoneController,_that.passwordController,_that.confirmPasswordController,_that.acceptTerms,_that.showPassword,_that.showRePassword);case _:
  return null;

}
}

}

/// @nodoc


class _RegisterObject implements RegisterObject {
   _RegisterObject(this.nameController, this.emailController, this.phoneController, this.passwordController, this.confirmPasswordController, this.acceptTerms, this.showPassword, this.showRePassword);
  

@override final  TextEditingController nameController;
@override final  TextEditingController emailController;
@override final  TextEditingController phoneController;
@override final  TextEditingController passwordController;
@override final  TextEditingController confirmPasswordController;
@override final  bool acceptTerms;
@override final  bool showPassword;
@override final  bool showRePassword;

/// Create a copy of RegisterObject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterObjectCopyWith<_RegisterObject> get copyWith => __$RegisterObjectCopyWithImpl<_RegisterObject>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterObject&&(identical(other.nameController, nameController) || other.nameController == nameController)&&(identical(other.emailController, emailController) || other.emailController == emailController)&&(identical(other.phoneController, phoneController) || other.phoneController == phoneController)&&(identical(other.passwordController, passwordController) || other.passwordController == passwordController)&&(identical(other.confirmPasswordController, confirmPasswordController) || other.confirmPasswordController == confirmPasswordController)&&(identical(other.acceptTerms, acceptTerms) || other.acceptTerms == acceptTerms)&&(identical(other.showPassword, showPassword) || other.showPassword == showPassword)&&(identical(other.showRePassword, showRePassword) || other.showRePassword == showRePassword));
}


@override
int get hashCode => Object.hash(runtimeType,nameController,emailController,phoneController,passwordController,confirmPasswordController,acceptTerms,showPassword,showRePassword);

@override
String toString() {
  return 'RegisterObject(nameController: $nameController, emailController: $emailController, phoneController: $phoneController, passwordController: $passwordController, confirmPasswordController: $confirmPasswordController, acceptTerms: $acceptTerms, showPassword: $showPassword, showRePassword: $showRePassword)';
}


}

/// @nodoc
abstract mixin class _$RegisterObjectCopyWith<$Res> implements $RegisterObjectCopyWith<$Res> {
  factory _$RegisterObjectCopyWith(_RegisterObject value, $Res Function(_RegisterObject) _then) = __$RegisterObjectCopyWithImpl;
@override @useResult
$Res call({
 TextEditingController nameController, TextEditingController emailController, TextEditingController phoneController, TextEditingController passwordController, TextEditingController confirmPasswordController, bool acceptTerms, bool showPassword, bool showRePassword
});




}
/// @nodoc
class __$RegisterObjectCopyWithImpl<$Res>
    implements _$RegisterObjectCopyWith<$Res> {
  __$RegisterObjectCopyWithImpl(this._self, this._then);

  final _RegisterObject _self;
  final $Res Function(_RegisterObject) _then;

/// Create a copy of RegisterObject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nameController = null,Object? emailController = null,Object? phoneController = null,Object? passwordController = null,Object? confirmPasswordController = null,Object? acceptTerms = null,Object? showPassword = null,Object? showRePassword = null,}) {
  return _then(_RegisterObject(
null == nameController ? _self.nameController : nameController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == emailController ? _self.emailController : emailController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == phoneController ? _self.phoneController : phoneController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == passwordController ? _self.passwordController : passwordController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == confirmPasswordController ? _self.confirmPasswordController : confirmPasswordController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == acceptTerms ? _self.acceptTerms : acceptTerms // ignore: cast_nullable_to_non_nullable
as bool,null == showPassword ? _self.showPassword : showPassword // ignore: cast_nullable_to_non_nullable
as bool,null == showRePassword ? _self.showRePassword : showRePassword // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ForgetPasswordObject {

 TextEditingController get emailController; TextEditingController get passwordController; TextEditingController get confirmPasswordController; String get otp; bool get showPassword; bool get showConfirmPassword;
/// Create a copy of ForgetPasswordObject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForgetPasswordObjectCopyWith<ForgetPasswordObject> get copyWith => _$ForgetPasswordObjectCopyWithImpl<ForgetPasswordObject>(this as ForgetPasswordObject, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForgetPasswordObject&&(identical(other.emailController, emailController) || other.emailController == emailController)&&(identical(other.passwordController, passwordController) || other.passwordController == passwordController)&&(identical(other.confirmPasswordController, confirmPasswordController) || other.confirmPasswordController == confirmPasswordController)&&(identical(other.otp, otp) || other.otp == otp)&&(identical(other.showPassword, showPassword) || other.showPassword == showPassword)&&(identical(other.showConfirmPassword, showConfirmPassword) || other.showConfirmPassword == showConfirmPassword));
}


@override
int get hashCode => Object.hash(runtimeType,emailController,passwordController,confirmPasswordController,otp,showPassword,showConfirmPassword);

@override
String toString() {
  return 'ForgetPasswordObject(emailController: $emailController, passwordController: $passwordController, confirmPasswordController: $confirmPasswordController, otp: $otp, showPassword: $showPassword, showConfirmPassword: $showConfirmPassword)';
}


}

/// @nodoc
abstract mixin class $ForgetPasswordObjectCopyWith<$Res>  {
  factory $ForgetPasswordObjectCopyWith(ForgetPasswordObject value, $Res Function(ForgetPasswordObject) _then) = _$ForgetPasswordObjectCopyWithImpl;
@useResult
$Res call({
 TextEditingController emailController, TextEditingController passwordController, TextEditingController confirmPasswordController, String otp, bool showPassword, bool showConfirmPassword
});




}
/// @nodoc
class _$ForgetPasswordObjectCopyWithImpl<$Res>
    implements $ForgetPasswordObjectCopyWith<$Res> {
  _$ForgetPasswordObjectCopyWithImpl(this._self, this._then);

  final ForgetPasswordObject _self;
  final $Res Function(ForgetPasswordObject) _then;

/// Create a copy of ForgetPasswordObject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? emailController = null,Object? passwordController = null,Object? confirmPasswordController = null,Object? otp = null,Object? showPassword = null,Object? showConfirmPassword = null,}) {
  return _then(_self.copyWith(
emailController: null == emailController ? _self.emailController : emailController // ignore: cast_nullable_to_non_nullable
as TextEditingController,passwordController: null == passwordController ? _self.passwordController : passwordController // ignore: cast_nullable_to_non_nullable
as TextEditingController,confirmPasswordController: null == confirmPasswordController ? _self.confirmPasswordController : confirmPasswordController // ignore: cast_nullable_to_non_nullable
as TextEditingController,otp: null == otp ? _self.otp : otp // ignore: cast_nullable_to_non_nullable
as String,showPassword: null == showPassword ? _self.showPassword : showPassword // ignore: cast_nullable_to_non_nullable
as bool,showConfirmPassword: null == showConfirmPassword ? _self.showConfirmPassword : showConfirmPassword // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ForgetPasswordObject].
extension ForgetPasswordObjectPatterns on ForgetPasswordObject {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ForgetPasswordObject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ForgetPasswordObject() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ForgetPasswordObject value)  $default,){
final _that = this;
switch (_that) {
case _ForgetPasswordObject():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ForgetPasswordObject value)?  $default,){
final _that = this;
switch (_that) {
case _ForgetPasswordObject() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TextEditingController emailController,  TextEditingController passwordController,  TextEditingController confirmPasswordController,  String otp,  bool showPassword,  bool showConfirmPassword)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ForgetPasswordObject() when $default != null:
return $default(_that.emailController,_that.passwordController,_that.confirmPasswordController,_that.otp,_that.showPassword,_that.showConfirmPassword);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TextEditingController emailController,  TextEditingController passwordController,  TextEditingController confirmPasswordController,  String otp,  bool showPassword,  bool showConfirmPassword)  $default,) {final _that = this;
switch (_that) {
case _ForgetPasswordObject():
return $default(_that.emailController,_that.passwordController,_that.confirmPasswordController,_that.otp,_that.showPassword,_that.showConfirmPassword);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TextEditingController emailController,  TextEditingController passwordController,  TextEditingController confirmPasswordController,  String otp,  bool showPassword,  bool showConfirmPassword)?  $default,) {final _that = this;
switch (_that) {
case _ForgetPasswordObject() when $default != null:
return $default(_that.emailController,_that.passwordController,_that.confirmPasswordController,_that.otp,_that.showPassword,_that.showConfirmPassword);case _:
  return null;

}
}

}

/// @nodoc


class _ForgetPasswordObject implements ForgetPasswordObject {
   _ForgetPasswordObject(this.emailController, this.passwordController, this.confirmPasswordController, this.otp, this.showPassword, this.showConfirmPassword);
  

@override final  TextEditingController emailController;
@override final  TextEditingController passwordController;
@override final  TextEditingController confirmPasswordController;
@override final  String otp;
@override final  bool showPassword;
@override final  bool showConfirmPassword;

/// Create a copy of ForgetPasswordObject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForgetPasswordObjectCopyWith<_ForgetPasswordObject> get copyWith => __$ForgetPasswordObjectCopyWithImpl<_ForgetPasswordObject>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ForgetPasswordObject&&(identical(other.emailController, emailController) || other.emailController == emailController)&&(identical(other.passwordController, passwordController) || other.passwordController == passwordController)&&(identical(other.confirmPasswordController, confirmPasswordController) || other.confirmPasswordController == confirmPasswordController)&&(identical(other.otp, otp) || other.otp == otp)&&(identical(other.showPassword, showPassword) || other.showPassword == showPassword)&&(identical(other.showConfirmPassword, showConfirmPassword) || other.showConfirmPassword == showConfirmPassword));
}


@override
int get hashCode => Object.hash(runtimeType,emailController,passwordController,confirmPasswordController,otp,showPassword,showConfirmPassword);

@override
String toString() {
  return 'ForgetPasswordObject(emailController: $emailController, passwordController: $passwordController, confirmPasswordController: $confirmPasswordController, otp: $otp, showPassword: $showPassword, showConfirmPassword: $showConfirmPassword)';
}


}

/// @nodoc
abstract mixin class _$ForgetPasswordObjectCopyWith<$Res> implements $ForgetPasswordObjectCopyWith<$Res> {
  factory _$ForgetPasswordObjectCopyWith(_ForgetPasswordObject value, $Res Function(_ForgetPasswordObject) _then) = __$ForgetPasswordObjectCopyWithImpl;
@override @useResult
$Res call({
 TextEditingController emailController, TextEditingController passwordController, TextEditingController confirmPasswordController, String otp, bool showPassword, bool showConfirmPassword
});




}
/// @nodoc
class __$ForgetPasswordObjectCopyWithImpl<$Res>
    implements _$ForgetPasswordObjectCopyWith<$Res> {
  __$ForgetPasswordObjectCopyWithImpl(this._self, this._then);

  final _ForgetPasswordObject _self;
  final $Res Function(_ForgetPasswordObject) _then;

/// Create a copy of ForgetPasswordObject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? emailController = null,Object? passwordController = null,Object? confirmPasswordController = null,Object? otp = null,Object? showPassword = null,Object? showConfirmPassword = null,}) {
  return _then(_ForgetPasswordObject(
null == emailController ? _self.emailController : emailController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == passwordController ? _self.passwordController : passwordController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == confirmPasswordController ? _self.confirmPasswordController : confirmPasswordController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == otp ? _self.otp : otp // ignore: cast_nullable_to_non_nullable
as String,null == showPassword ? _self.showPassword : showPassword // ignore: cast_nullable_to_non_nullable
as bool,null == showConfirmPassword ? _self.showConfirmPassword : showConfirmPassword // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ServiceObject {

 TextEditingController get arName; TextEditingController get enName; TextEditingController get price; TextEditingController get servicePeriod; TextEditingController get rootoshNumber; TextEditingController get expiresAt; int get rootoshs; int get monthsToExpire; Duration? get servicePeriodDuration; dynamic get icon;
/// Create a copy of ServiceObject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceObjectCopyWith<ServiceObject> get copyWith => _$ServiceObjectCopyWithImpl<ServiceObject>(this as ServiceObject, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceObject&&(identical(other.arName, arName) || other.arName == arName)&&(identical(other.enName, enName) || other.enName == enName)&&(identical(other.price, price) || other.price == price)&&(identical(other.servicePeriod, servicePeriod) || other.servicePeriod == servicePeriod)&&(identical(other.rootoshNumber, rootoshNumber) || other.rootoshNumber == rootoshNumber)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.rootoshs, rootoshs) || other.rootoshs == rootoshs)&&(identical(other.monthsToExpire, monthsToExpire) || other.monthsToExpire == monthsToExpire)&&(identical(other.servicePeriodDuration, servicePeriodDuration) || other.servicePeriodDuration == servicePeriodDuration)&&const DeepCollectionEquality().equals(other.icon, icon));
}


@override
int get hashCode => Object.hash(runtimeType,arName,enName,price,servicePeriod,rootoshNumber,expiresAt,rootoshs,monthsToExpire,servicePeriodDuration,const DeepCollectionEquality().hash(icon));

@override
String toString() {
  return 'ServiceObject(arName: $arName, enName: $enName, price: $price, servicePeriod: $servicePeriod, rootoshNumber: $rootoshNumber, expiresAt: $expiresAt, rootoshs: $rootoshs, monthsToExpire: $monthsToExpire, servicePeriodDuration: $servicePeriodDuration, icon: $icon)';
}


}

/// @nodoc
abstract mixin class $ServiceObjectCopyWith<$Res>  {
  factory $ServiceObjectCopyWith(ServiceObject value, $Res Function(ServiceObject) _then) = _$ServiceObjectCopyWithImpl;
@useResult
$Res call({
 TextEditingController arName, TextEditingController enName, TextEditingController price, TextEditingController servicePeriod, TextEditingController rootoshNumber, TextEditingController expiresAt, int rootoshs, int monthsToExpire, Duration? servicePeriodDuration, dynamic icon
});




}
/// @nodoc
class _$ServiceObjectCopyWithImpl<$Res>
    implements $ServiceObjectCopyWith<$Res> {
  _$ServiceObjectCopyWithImpl(this._self, this._then);

  final ServiceObject _self;
  final $Res Function(ServiceObject) _then;

/// Create a copy of ServiceObject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? arName = null,Object? enName = null,Object? price = null,Object? servicePeriod = null,Object? rootoshNumber = null,Object? expiresAt = null,Object? rootoshs = null,Object? monthsToExpire = null,Object? servicePeriodDuration = freezed,Object? icon = freezed,}) {
  return _then(_self.copyWith(
arName: null == arName ? _self.arName : arName // ignore: cast_nullable_to_non_nullable
as TextEditingController,enName: null == enName ? _self.enName : enName // ignore: cast_nullable_to_non_nullable
as TextEditingController,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as TextEditingController,servicePeriod: null == servicePeriod ? _self.servicePeriod : servicePeriod // ignore: cast_nullable_to_non_nullable
as TextEditingController,rootoshNumber: null == rootoshNumber ? _self.rootoshNumber : rootoshNumber // ignore: cast_nullable_to_non_nullable
as TextEditingController,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as TextEditingController,rootoshs: null == rootoshs ? _self.rootoshs : rootoshs // ignore: cast_nullable_to_non_nullable
as int,monthsToExpire: null == monthsToExpire ? _self.monthsToExpire : monthsToExpire // ignore: cast_nullable_to_non_nullable
as int,servicePeriodDuration: freezed == servicePeriodDuration ? _self.servicePeriodDuration : servicePeriodDuration // ignore: cast_nullable_to_non_nullable
as Duration?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}


/// Adds pattern-matching-related methods to [ServiceObject].
extension ServiceObjectPatterns on ServiceObject {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceObject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceObject() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceObject value)  $default,){
final _that = this;
switch (_that) {
case _ServiceObject():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceObject value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceObject() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TextEditingController arName,  TextEditingController enName,  TextEditingController price,  TextEditingController servicePeriod,  TextEditingController rootoshNumber,  TextEditingController expiresAt,  int rootoshs,  int monthsToExpire,  Duration? servicePeriodDuration,  dynamic icon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceObject() when $default != null:
return $default(_that.arName,_that.enName,_that.price,_that.servicePeriod,_that.rootoshNumber,_that.expiresAt,_that.rootoshs,_that.monthsToExpire,_that.servicePeriodDuration,_that.icon);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TextEditingController arName,  TextEditingController enName,  TextEditingController price,  TextEditingController servicePeriod,  TextEditingController rootoshNumber,  TextEditingController expiresAt,  int rootoshs,  int monthsToExpire,  Duration? servicePeriodDuration,  dynamic icon)  $default,) {final _that = this;
switch (_that) {
case _ServiceObject():
return $default(_that.arName,_that.enName,_that.price,_that.servicePeriod,_that.rootoshNumber,_that.expiresAt,_that.rootoshs,_that.monthsToExpire,_that.servicePeriodDuration,_that.icon);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TextEditingController arName,  TextEditingController enName,  TextEditingController price,  TextEditingController servicePeriod,  TextEditingController rootoshNumber,  TextEditingController expiresAt,  int rootoshs,  int monthsToExpire,  Duration? servicePeriodDuration,  dynamic icon)?  $default,) {final _that = this;
switch (_that) {
case _ServiceObject() when $default != null:
return $default(_that.arName,_that.enName,_that.price,_that.servicePeriod,_that.rootoshNumber,_that.expiresAt,_that.rootoshs,_that.monthsToExpire,_that.servicePeriodDuration,_that.icon);case _:
  return null;

}
}

}

/// @nodoc


class _ServiceObject implements ServiceObject {
   _ServiceObject(this.arName, this.enName, this.price, this.servicePeriod, this.rootoshNumber, this.expiresAt, this.rootoshs, this.monthsToExpire, this.servicePeriodDuration, this.icon);
  

@override final  TextEditingController arName;
@override final  TextEditingController enName;
@override final  TextEditingController price;
@override final  TextEditingController servicePeriod;
@override final  TextEditingController rootoshNumber;
@override final  TextEditingController expiresAt;
@override final  int rootoshs;
@override final  int monthsToExpire;
@override final  Duration? servicePeriodDuration;
@override final  dynamic icon;

/// Create a copy of ServiceObject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceObjectCopyWith<_ServiceObject> get copyWith => __$ServiceObjectCopyWithImpl<_ServiceObject>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceObject&&(identical(other.arName, arName) || other.arName == arName)&&(identical(other.enName, enName) || other.enName == enName)&&(identical(other.price, price) || other.price == price)&&(identical(other.servicePeriod, servicePeriod) || other.servicePeriod == servicePeriod)&&(identical(other.rootoshNumber, rootoshNumber) || other.rootoshNumber == rootoshNumber)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.rootoshs, rootoshs) || other.rootoshs == rootoshs)&&(identical(other.monthsToExpire, monthsToExpire) || other.monthsToExpire == monthsToExpire)&&(identical(other.servicePeriodDuration, servicePeriodDuration) || other.servicePeriodDuration == servicePeriodDuration)&&const DeepCollectionEquality().equals(other.icon, icon));
}


@override
int get hashCode => Object.hash(runtimeType,arName,enName,price,servicePeriod,rootoshNumber,expiresAt,rootoshs,monthsToExpire,servicePeriodDuration,const DeepCollectionEquality().hash(icon));

@override
String toString() {
  return 'ServiceObject(arName: $arName, enName: $enName, price: $price, servicePeriod: $servicePeriod, rootoshNumber: $rootoshNumber, expiresAt: $expiresAt, rootoshs: $rootoshs, monthsToExpire: $monthsToExpire, servicePeriodDuration: $servicePeriodDuration, icon: $icon)';
}


}

/// @nodoc
abstract mixin class _$ServiceObjectCopyWith<$Res> implements $ServiceObjectCopyWith<$Res> {
  factory _$ServiceObjectCopyWith(_ServiceObject value, $Res Function(_ServiceObject) _then) = __$ServiceObjectCopyWithImpl;
@override @useResult
$Res call({
 TextEditingController arName, TextEditingController enName, TextEditingController price, TextEditingController servicePeriod, TextEditingController rootoshNumber, TextEditingController expiresAt, int rootoshs, int monthsToExpire, Duration? servicePeriodDuration, dynamic icon
});




}
/// @nodoc
class __$ServiceObjectCopyWithImpl<$Res>
    implements _$ServiceObjectCopyWith<$Res> {
  __$ServiceObjectCopyWithImpl(this._self, this._then);

  final _ServiceObject _self;
  final $Res Function(_ServiceObject) _then;

/// Create a copy of ServiceObject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? arName = null,Object? enName = null,Object? price = null,Object? servicePeriod = null,Object? rootoshNumber = null,Object? expiresAt = null,Object? rootoshs = null,Object? monthsToExpire = null,Object? servicePeriodDuration = freezed,Object? icon = freezed,}) {
  return _then(_ServiceObject(
null == arName ? _self.arName : arName // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == enName ? _self.enName : enName // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == servicePeriod ? _self.servicePeriod : servicePeriod // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == rootoshNumber ? _self.rootoshNumber : rootoshNumber // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == rootoshs ? _self.rootoshs : rootoshs // ignore: cast_nullable_to_non_nullable
as int,null == monthsToExpire ? _self.monthsToExpire : monthsToExpire // ignore: cast_nullable_to_non_nullable
as int,freezed == servicePeriodDuration ? _self.servicePeriodDuration : servicePeriodDuration // ignore: cast_nullable_to_non_nullable
as Duration?,freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

/// @nodoc
mixin _$OfferObject {

 TextEditingController get arNameController; TextEditingController get enNameController; TextEditingController get startsDateController; TextEditingController get expiresDateController; TextEditingController get startsTimeController; TextEditingController get expiresTimeController; TextEditingController get percentageController; double get percentage; double get totalValue; double get totalAfterDiscount; DateTime? get startsDate; DateTime? get expiresDate; DateTime? get startsTime; DateTime? get expiresTime; List<SystemService> get services; List<Branch> get branches;
/// Create a copy of OfferObject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfferObjectCopyWith<OfferObject> get copyWith => _$OfferObjectCopyWithImpl<OfferObject>(this as OfferObject, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfferObject&&(identical(other.arNameController, arNameController) || other.arNameController == arNameController)&&(identical(other.enNameController, enNameController) || other.enNameController == enNameController)&&(identical(other.startsDateController, startsDateController) || other.startsDateController == startsDateController)&&(identical(other.expiresDateController, expiresDateController) || other.expiresDateController == expiresDateController)&&(identical(other.startsTimeController, startsTimeController) || other.startsTimeController == startsTimeController)&&(identical(other.expiresTimeController, expiresTimeController) || other.expiresTimeController == expiresTimeController)&&(identical(other.percentageController, percentageController) || other.percentageController == percentageController)&&(identical(other.percentage, percentage) || other.percentage == percentage)&&(identical(other.totalValue, totalValue) || other.totalValue == totalValue)&&(identical(other.totalAfterDiscount, totalAfterDiscount) || other.totalAfterDiscount == totalAfterDiscount)&&(identical(other.startsDate, startsDate) || other.startsDate == startsDate)&&(identical(other.expiresDate, expiresDate) || other.expiresDate == expiresDate)&&(identical(other.startsTime, startsTime) || other.startsTime == startsTime)&&(identical(other.expiresTime, expiresTime) || other.expiresTime == expiresTime)&&const DeepCollectionEquality().equals(other.services, services)&&const DeepCollectionEquality().equals(other.branches, branches));
}


@override
int get hashCode => Object.hash(runtimeType,arNameController,enNameController,startsDateController,expiresDateController,startsTimeController,expiresTimeController,percentageController,percentage,totalValue,totalAfterDiscount,startsDate,expiresDate,startsTime,expiresTime,const DeepCollectionEquality().hash(services),const DeepCollectionEquality().hash(branches));

@override
String toString() {
  return 'OfferObject(arNameController: $arNameController, enNameController: $enNameController, startsDateController: $startsDateController, expiresDateController: $expiresDateController, startsTimeController: $startsTimeController, expiresTimeController: $expiresTimeController, percentageController: $percentageController, percentage: $percentage, totalValue: $totalValue, totalAfterDiscount: $totalAfterDiscount, startsDate: $startsDate, expiresDate: $expiresDate, startsTime: $startsTime, expiresTime: $expiresTime, services: $services, branches: $branches)';
}


}

/// @nodoc
abstract mixin class $OfferObjectCopyWith<$Res>  {
  factory $OfferObjectCopyWith(OfferObject value, $Res Function(OfferObject) _then) = _$OfferObjectCopyWithImpl;
@useResult
$Res call({
 TextEditingController arNameController, TextEditingController enNameController, TextEditingController startsDateController, TextEditingController expiresDateController, TextEditingController startsTimeController, TextEditingController expiresTimeController, TextEditingController percentageController, double percentage, double totalValue, double totalAfterDiscount, DateTime? startsDate, DateTime? expiresDate, DateTime? startsTime, DateTime? expiresTime, List<SystemService> services, List<Branch> branches
});




}
/// @nodoc
class _$OfferObjectCopyWithImpl<$Res>
    implements $OfferObjectCopyWith<$Res> {
  _$OfferObjectCopyWithImpl(this._self, this._then);

  final OfferObject _self;
  final $Res Function(OfferObject) _then;

/// Create a copy of OfferObject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? arNameController = null,Object? enNameController = null,Object? startsDateController = null,Object? expiresDateController = null,Object? startsTimeController = null,Object? expiresTimeController = null,Object? percentageController = null,Object? percentage = null,Object? totalValue = null,Object? totalAfterDiscount = null,Object? startsDate = freezed,Object? expiresDate = freezed,Object? startsTime = freezed,Object? expiresTime = freezed,Object? services = null,Object? branches = null,}) {
  return _then(_self.copyWith(
arNameController: null == arNameController ? _self.arNameController : arNameController // ignore: cast_nullable_to_non_nullable
as TextEditingController,enNameController: null == enNameController ? _self.enNameController : enNameController // ignore: cast_nullable_to_non_nullable
as TextEditingController,startsDateController: null == startsDateController ? _self.startsDateController : startsDateController // ignore: cast_nullable_to_non_nullable
as TextEditingController,expiresDateController: null == expiresDateController ? _self.expiresDateController : expiresDateController // ignore: cast_nullable_to_non_nullable
as TextEditingController,startsTimeController: null == startsTimeController ? _self.startsTimeController : startsTimeController // ignore: cast_nullable_to_non_nullable
as TextEditingController,expiresTimeController: null == expiresTimeController ? _self.expiresTimeController : expiresTimeController // ignore: cast_nullable_to_non_nullable
as TextEditingController,percentageController: null == percentageController ? _self.percentageController : percentageController // ignore: cast_nullable_to_non_nullable
as TextEditingController,percentage: null == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as double,totalValue: null == totalValue ? _self.totalValue : totalValue // ignore: cast_nullable_to_non_nullable
as double,totalAfterDiscount: null == totalAfterDiscount ? _self.totalAfterDiscount : totalAfterDiscount // ignore: cast_nullable_to_non_nullable
as double,startsDate: freezed == startsDate ? _self.startsDate : startsDate // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresDate: freezed == expiresDate ? _self.expiresDate : expiresDate // ignore: cast_nullable_to_non_nullable
as DateTime?,startsTime: freezed == startsTime ? _self.startsTime : startsTime // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresTime: freezed == expiresTime ? _self.expiresTime : expiresTime // ignore: cast_nullable_to_non_nullable
as DateTime?,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as List<SystemService>,branches: null == branches ? _self.branches : branches // ignore: cast_nullable_to_non_nullable
as List<Branch>,
  ));
}

}


/// Adds pattern-matching-related methods to [OfferObject].
extension OfferObjectPatterns on OfferObject {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfferObject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfferObject() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfferObject value)  $default,){
final _that = this;
switch (_that) {
case _OfferObject():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfferObject value)?  $default,){
final _that = this;
switch (_that) {
case _OfferObject() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TextEditingController arNameController,  TextEditingController enNameController,  TextEditingController startsDateController,  TextEditingController expiresDateController,  TextEditingController startsTimeController,  TextEditingController expiresTimeController,  TextEditingController percentageController,  double percentage,  double totalValue,  double totalAfterDiscount,  DateTime? startsDate,  DateTime? expiresDate,  DateTime? startsTime,  DateTime? expiresTime,  List<SystemService> services,  List<Branch> branches)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfferObject() when $default != null:
return $default(_that.arNameController,_that.enNameController,_that.startsDateController,_that.expiresDateController,_that.startsTimeController,_that.expiresTimeController,_that.percentageController,_that.percentage,_that.totalValue,_that.totalAfterDiscount,_that.startsDate,_that.expiresDate,_that.startsTime,_that.expiresTime,_that.services,_that.branches);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TextEditingController arNameController,  TextEditingController enNameController,  TextEditingController startsDateController,  TextEditingController expiresDateController,  TextEditingController startsTimeController,  TextEditingController expiresTimeController,  TextEditingController percentageController,  double percentage,  double totalValue,  double totalAfterDiscount,  DateTime? startsDate,  DateTime? expiresDate,  DateTime? startsTime,  DateTime? expiresTime,  List<SystemService> services,  List<Branch> branches)  $default,) {final _that = this;
switch (_that) {
case _OfferObject():
return $default(_that.arNameController,_that.enNameController,_that.startsDateController,_that.expiresDateController,_that.startsTimeController,_that.expiresTimeController,_that.percentageController,_that.percentage,_that.totalValue,_that.totalAfterDiscount,_that.startsDate,_that.expiresDate,_that.startsTime,_that.expiresTime,_that.services,_that.branches);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TextEditingController arNameController,  TextEditingController enNameController,  TextEditingController startsDateController,  TextEditingController expiresDateController,  TextEditingController startsTimeController,  TextEditingController expiresTimeController,  TextEditingController percentageController,  double percentage,  double totalValue,  double totalAfterDiscount,  DateTime? startsDate,  DateTime? expiresDate,  DateTime? startsTime,  DateTime? expiresTime,  List<SystemService> services,  List<Branch> branches)?  $default,) {final _that = this;
switch (_that) {
case _OfferObject() when $default != null:
return $default(_that.arNameController,_that.enNameController,_that.startsDateController,_that.expiresDateController,_that.startsTimeController,_that.expiresTimeController,_that.percentageController,_that.percentage,_that.totalValue,_that.totalAfterDiscount,_that.startsDate,_that.expiresDate,_that.startsTime,_that.expiresTime,_that.services,_that.branches);case _:
  return null;

}
}

}

/// @nodoc


class _OfferObject implements OfferObject {
   _OfferObject(this.arNameController, this.enNameController, this.startsDateController, this.expiresDateController, this.startsTimeController, this.expiresTimeController, this.percentageController, this.percentage, this.totalValue, this.totalAfterDiscount, this.startsDate, this.expiresDate, this.startsTime, this.expiresTime, final  List<SystemService> services, final  List<Branch> branches): _services = services,_branches = branches;
  

@override final  TextEditingController arNameController;
@override final  TextEditingController enNameController;
@override final  TextEditingController startsDateController;
@override final  TextEditingController expiresDateController;
@override final  TextEditingController startsTimeController;
@override final  TextEditingController expiresTimeController;
@override final  TextEditingController percentageController;
@override final  double percentage;
@override final  double totalValue;
@override final  double totalAfterDiscount;
@override final  DateTime? startsDate;
@override final  DateTime? expiresDate;
@override final  DateTime? startsTime;
@override final  DateTime? expiresTime;
 final  List<SystemService> _services;
@override List<SystemService> get services {
  if (_services is EqualUnmodifiableListView) return _services;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_services);
}

 final  List<Branch> _branches;
@override List<Branch> get branches {
  if (_branches is EqualUnmodifiableListView) return _branches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_branches);
}


/// Create a copy of OfferObject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferObjectCopyWith<_OfferObject> get copyWith => __$OfferObjectCopyWithImpl<_OfferObject>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfferObject&&(identical(other.arNameController, arNameController) || other.arNameController == arNameController)&&(identical(other.enNameController, enNameController) || other.enNameController == enNameController)&&(identical(other.startsDateController, startsDateController) || other.startsDateController == startsDateController)&&(identical(other.expiresDateController, expiresDateController) || other.expiresDateController == expiresDateController)&&(identical(other.startsTimeController, startsTimeController) || other.startsTimeController == startsTimeController)&&(identical(other.expiresTimeController, expiresTimeController) || other.expiresTimeController == expiresTimeController)&&(identical(other.percentageController, percentageController) || other.percentageController == percentageController)&&(identical(other.percentage, percentage) || other.percentage == percentage)&&(identical(other.totalValue, totalValue) || other.totalValue == totalValue)&&(identical(other.totalAfterDiscount, totalAfterDiscount) || other.totalAfterDiscount == totalAfterDiscount)&&(identical(other.startsDate, startsDate) || other.startsDate == startsDate)&&(identical(other.expiresDate, expiresDate) || other.expiresDate == expiresDate)&&(identical(other.startsTime, startsTime) || other.startsTime == startsTime)&&(identical(other.expiresTime, expiresTime) || other.expiresTime == expiresTime)&&const DeepCollectionEquality().equals(other._services, _services)&&const DeepCollectionEquality().equals(other._branches, _branches));
}


@override
int get hashCode => Object.hash(runtimeType,arNameController,enNameController,startsDateController,expiresDateController,startsTimeController,expiresTimeController,percentageController,percentage,totalValue,totalAfterDiscount,startsDate,expiresDate,startsTime,expiresTime,const DeepCollectionEquality().hash(_services),const DeepCollectionEquality().hash(_branches));

@override
String toString() {
  return 'OfferObject(arNameController: $arNameController, enNameController: $enNameController, startsDateController: $startsDateController, expiresDateController: $expiresDateController, startsTimeController: $startsTimeController, expiresTimeController: $expiresTimeController, percentageController: $percentageController, percentage: $percentage, totalValue: $totalValue, totalAfterDiscount: $totalAfterDiscount, startsDate: $startsDate, expiresDate: $expiresDate, startsTime: $startsTime, expiresTime: $expiresTime, services: $services, branches: $branches)';
}


}

/// @nodoc
abstract mixin class _$OfferObjectCopyWith<$Res> implements $OfferObjectCopyWith<$Res> {
  factory _$OfferObjectCopyWith(_OfferObject value, $Res Function(_OfferObject) _then) = __$OfferObjectCopyWithImpl;
@override @useResult
$Res call({
 TextEditingController arNameController, TextEditingController enNameController, TextEditingController startsDateController, TextEditingController expiresDateController, TextEditingController startsTimeController, TextEditingController expiresTimeController, TextEditingController percentageController, double percentage, double totalValue, double totalAfterDiscount, DateTime? startsDate, DateTime? expiresDate, DateTime? startsTime, DateTime? expiresTime, List<SystemService> services, List<Branch> branches
});




}
/// @nodoc
class __$OfferObjectCopyWithImpl<$Res>
    implements _$OfferObjectCopyWith<$Res> {
  __$OfferObjectCopyWithImpl(this._self, this._then);

  final _OfferObject _self;
  final $Res Function(_OfferObject) _then;

/// Create a copy of OfferObject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? arNameController = null,Object? enNameController = null,Object? startsDateController = null,Object? expiresDateController = null,Object? startsTimeController = null,Object? expiresTimeController = null,Object? percentageController = null,Object? percentage = null,Object? totalValue = null,Object? totalAfterDiscount = null,Object? startsDate = freezed,Object? expiresDate = freezed,Object? startsTime = freezed,Object? expiresTime = freezed,Object? services = null,Object? branches = null,}) {
  return _then(_OfferObject(
null == arNameController ? _self.arNameController : arNameController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == enNameController ? _self.enNameController : enNameController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == startsDateController ? _self.startsDateController : startsDateController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == expiresDateController ? _self.expiresDateController : expiresDateController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == startsTimeController ? _self.startsTimeController : startsTimeController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == expiresTimeController ? _self.expiresTimeController : expiresTimeController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == percentageController ? _self.percentageController : percentageController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as double,null == totalValue ? _self.totalValue : totalValue // ignore: cast_nullable_to_non_nullable
as double,null == totalAfterDiscount ? _self.totalAfterDiscount : totalAfterDiscount // ignore: cast_nullable_to_non_nullable
as double,freezed == startsDate ? _self.startsDate : startsDate // ignore: cast_nullable_to_non_nullable
as DateTime?,freezed == expiresDate ? _self.expiresDate : expiresDate // ignore: cast_nullable_to_non_nullable
as DateTime?,freezed == startsTime ? _self.startsTime : startsTime // ignore: cast_nullable_to_non_nullable
as DateTime?,freezed == expiresTime ? _self.expiresTime : expiresTime // ignore: cast_nullable_to_non_nullable
as DateTime?,null == services ? _self._services : services // ignore: cast_nullable_to_non_nullable
as List<SystemService>,null == branches ? _self._branches : branches // ignore: cast_nullable_to_non_nullable
as List<Branch>,
  ));
}


}

/// @nodoc
mixin _$PaginationObject {

 int get limit; int get currentPage; bool get reachedMaxPages; String get sortBy; SortType get order; List<OrderStatus>? get orderStatus; List<OrderPaymentStatus>? get paymentStatus; String? get serviceId; String? get filterText;
/// Create a copy of PaginationObject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginationObjectCopyWith<PaginationObject> get copyWith => _$PaginationObjectCopyWithImpl<PaginationObject>(this as PaginationObject, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginationObject&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.reachedMaxPages, reachedMaxPages) || other.reachedMaxPages == reachedMaxPages)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy)&&(identical(other.order, order) || other.order == order)&&const DeepCollectionEquality().equals(other.orderStatus, orderStatus)&&const DeepCollectionEquality().equals(other.paymentStatus, paymentStatus)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.filterText, filterText) || other.filterText == filterText));
}


@override
int get hashCode => Object.hash(runtimeType,limit,currentPage,reachedMaxPages,sortBy,order,const DeepCollectionEquality().hash(orderStatus),const DeepCollectionEquality().hash(paymentStatus),serviceId,filterText);

@override
String toString() {
  return 'PaginationObject(limit: $limit, currentPage: $currentPage, reachedMaxPages: $reachedMaxPages, sortBy: $sortBy, order: $order, orderStatus: $orderStatus, paymentStatus: $paymentStatus, serviceId: $serviceId, filterText: $filterText)';
}


}

/// @nodoc
abstract mixin class $PaginationObjectCopyWith<$Res>  {
  factory $PaginationObjectCopyWith(PaginationObject value, $Res Function(PaginationObject) _then) = _$PaginationObjectCopyWithImpl;
@useResult
$Res call({
 int limit, int currentPage, bool reachedMaxPages, String sortBy, SortType order, List<OrderStatus>? orderStatus, List<OrderPaymentStatus>? paymentStatus, String? serviceId, String? filterText
});




}
/// @nodoc
class _$PaginationObjectCopyWithImpl<$Res>
    implements $PaginationObjectCopyWith<$Res> {
  _$PaginationObjectCopyWithImpl(this._self, this._then);

  final PaginationObject _self;
  final $Res Function(PaginationObject) _then;

/// Create a copy of PaginationObject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? limit = null,Object? currentPage = null,Object? reachedMaxPages = null,Object? sortBy = null,Object? order = null,Object? orderStatus = freezed,Object? paymentStatus = freezed,Object? serviceId = freezed,Object? filterText = freezed,}) {
  return _then(_self.copyWith(
limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,reachedMaxPages: null == reachedMaxPages ? _self.reachedMaxPages : reachedMaxPages // ignore: cast_nullable_to_non_nullable
as bool,sortBy: null == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as SortType,orderStatus: freezed == orderStatus ? _self.orderStatus : orderStatus // ignore: cast_nullable_to_non_nullable
as List<OrderStatus>?,paymentStatus: freezed == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as List<OrderPaymentStatus>?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,filterText: freezed == filterText ? _self.filterText : filterText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginationObject].
extension PaginationObjectPatterns on PaginationObject {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginationObject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginationObject() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginationObject value)  $default,){
final _that = this;
switch (_that) {
case _PaginationObject():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginationObject value)?  $default,){
final _that = this;
switch (_that) {
case _PaginationObject() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int limit,  int currentPage,  bool reachedMaxPages,  String sortBy,  SortType order,  List<OrderStatus>? orderStatus,  List<OrderPaymentStatus>? paymentStatus,  String? serviceId,  String? filterText)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginationObject() when $default != null:
return $default(_that.limit,_that.currentPage,_that.reachedMaxPages,_that.sortBy,_that.order,_that.orderStatus,_that.paymentStatus,_that.serviceId,_that.filterText);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int limit,  int currentPage,  bool reachedMaxPages,  String sortBy,  SortType order,  List<OrderStatus>? orderStatus,  List<OrderPaymentStatus>? paymentStatus,  String? serviceId,  String? filterText)  $default,) {final _that = this;
switch (_that) {
case _PaginationObject():
return $default(_that.limit,_that.currentPage,_that.reachedMaxPages,_that.sortBy,_that.order,_that.orderStatus,_that.paymentStatus,_that.serviceId,_that.filterText);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int limit,  int currentPage,  bool reachedMaxPages,  String sortBy,  SortType order,  List<OrderStatus>? orderStatus,  List<OrderPaymentStatus>? paymentStatus,  String? serviceId,  String? filterText)?  $default,) {final _that = this;
switch (_that) {
case _PaginationObject() when $default != null:
return $default(_that.limit,_that.currentPage,_that.reachedMaxPages,_that.sortBy,_that.order,_that.orderStatus,_that.paymentStatus,_that.serviceId,_that.filterText);case _:
  return null;

}
}

}

/// @nodoc


class _PaginationObject implements PaginationObject {
   _PaginationObject(this.limit, this.currentPage, this.reachedMaxPages, this.sortBy, this.order, final  List<OrderStatus>? orderStatus, final  List<OrderPaymentStatus>? paymentStatus, this.serviceId, this.filterText): _orderStatus = orderStatus,_paymentStatus = paymentStatus;
  

@override final  int limit;
@override final  int currentPage;
@override final  bool reachedMaxPages;
@override final  String sortBy;
@override final  SortType order;
 final  List<OrderStatus>? _orderStatus;
@override List<OrderStatus>? get orderStatus {
  final value = _orderStatus;
  if (value == null) return null;
  if (_orderStatus is EqualUnmodifiableListView) return _orderStatus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<OrderPaymentStatus>? _paymentStatus;
@override List<OrderPaymentStatus>? get paymentStatus {
  final value = _paymentStatus;
  if (value == null) return null;
  if (_paymentStatus is EqualUnmodifiableListView) return _paymentStatus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? serviceId;
@override final  String? filterText;

/// Create a copy of PaginationObject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginationObjectCopyWith<_PaginationObject> get copyWith => __$PaginationObjectCopyWithImpl<_PaginationObject>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginationObject&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.reachedMaxPages, reachedMaxPages) || other.reachedMaxPages == reachedMaxPages)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy)&&(identical(other.order, order) || other.order == order)&&const DeepCollectionEquality().equals(other._orderStatus, _orderStatus)&&const DeepCollectionEquality().equals(other._paymentStatus, _paymentStatus)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&(identical(other.filterText, filterText) || other.filterText == filterText));
}


@override
int get hashCode => Object.hash(runtimeType,limit,currentPage,reachedMaxPages,sortBy,order,const DeepCollectionEquality().hash(_orderStatus),const DeepCollectionEquality().hash(_paymentStatus),serviceId,filterText);

@override
String toString() {
  return 'PaginationObject(limit: $limit, currentPage: $currentPage, reachedMaxPages: $reachedMaxPages, sortBy: $sortBy, order: $order, orderStatus: $orderStatus, paymentStatus: $paymentStatus, serviceId: $serviceId, filterText: $filterText)';
}


}

/// @nodoc
abstract mixin class _$PaginationObjectCopyWith<$Res> implements $PaginationObjectCopyWith<$Res> {
  factory _$PaginationObjectCopyWith(_PaginationObject value, $Res Function(_PaginationObject) _then) = __$PaginationObjectCopyWithImpl;
@override @useResult
$Res call({
 int limit, int currentPage, bool reachedMaxPages, String sortBy, SortType order, List<OrderStatus>? orderStatus, List<OrderPaymentStatus>? paymentStatus, String? serviceId, String? filterText
});




}
/// @nodoc
class __$PaginationObjectCopyWithImpl<$Res>
    implements _$PaginationObjectCopyWith<$Res> {
  __$PaginationObjectCopyWithImpl(this._self, this._then);

  final _PaginationObject _self;
  final $Res Function(_PaginationObject) _then;

/// Create a copy of PaginationObject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? limit = null,Object? currentPage = null,Object? reachedMaxPages = null,Object? sortBy = null,Object? order = null,Object? orderStatus = freezed,Object? paymentStatus = freezed,Object? serviceId = freezed,Object? filterText = freezed,}) {
  return _then(_PaginationObject(
null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,null == reachedMaxPages ? _self.reachedMaxPages : reachedMaxPages // ignore: cast_nullable_to_non_nullable
as bool,null == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as String,null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as SortType,freezed == orderStatus ? _self._orderStatus : orderStatus // ignore: cast_nullable_to_non_nullable
as List<OrderStatus>?,freezed == paymentStatus ? _self._paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as List<OrderPaymentStatus>?,freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,freezed == filterText ? _self.filterText : filterText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$EmployeeObject {

 TextEditingController get arNameController; TextEditingController get enNameController; TextEditingController get emailController; TextEditingController get phoneController; TextEditingController get passwordController; TextEditingController get workingHoursController; TextEditingController get branchController; TextEditingController get typeController; TextEditingController get positionController; String get countryCode; int get workingHours; Branch? get branch; EmployeeType? get type; EmployeePosition? get position; dynamic get image;
/// Create a copy of EmployeeObject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployeeObjectCopyWith<EmployeeObject> get copyWith => _$EmployeeObjectCopyWithImpl<EmployeeObject>(this as EmployeeObject, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeObject&&(identical(other.arNameController, arNameController) || other.arNameController == arNameController)&&(identical(other.enNameController, enNameController) || other.enNameController == enNameController)&&(identical(other.emailController, emailController) || other.emailController == emailController)&&(identical(other.phoneController, phoneController) || other.phoneController == phoneController)&&(identical(other.passwordController, passwordController) || other.passwordController == passwordController)&&(identical(other.workingHoursController, workingHoursController) || other.workingHoursController == workingHoursController)&&(identical(other.branchController, branchController) || other.branchController == branchController)&&(identical(other.typeController, typeController) || other.typeController == typeController)&&(identical(other.positionController, positionController) || other.positionController == positionController)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode)&&(identical(other.workingHours, workingHours) || other.workingHours == workingHours)&&(identical(other.branch, branch) || other.branch == branch)&&(identical(other.type, type) || other.type == type)&&(identical(other.position, position) || other.position == position)&&const DeepCollectionEquality().equals(other.image, image));
}


@override
int get hashCode => Object.hash(runtimeType,arNameController,enNameController,emailController,phoneController,passwordController,workingHoursController,branchController,typeController,positionController,countryCode,workingHours,branch,type,position,const DeepCollectionEquality().hash(image));

@override
String toString() {
  return 'EmployeeObject(arNameController: $arNameController, enNameController: $enNameController, emailController: $emailController, phoneController: $phoneController, passwordController: $passwordController, workingHoursController: $workingHoursController, branchController: $branchController, typeController: $typeController, positionController: $positionController, countryCode: $countryCode, workingHours: $workingHours, branch: $branch, type: $type, position: $position, image: $image)';
}


}

/// @nodoc
abstract mixin class $EmployeeObjectCopyWith<$Res>  {
  factory $EmployeeObjectCopyWith(EmployeeObject value, $Res Function(EmployeeObject) _then) = _$EmployeeObjectCopyWithImpl;
@useResult
$Res call({
 TextEditingController arNameController, TextEditingController enNameController, TextEditingController emailController, TextEditingController phoneController, TextEditingController passwordController, TextEditingController workingHoursController, TextEditingController branchController, TextEditingController typeController, TextEditingController positionController, String countryCode, int workingHours, Branch? branch, EmployeeType? type, EmployeePosition? position, dynamic image
});




}
/// @nodoc
class _$EmployeeObjectCopyWithImpl<$Res>
    implements $EmployeeObjectCopyWith<$Res> {
  _$EmployeeObjectCopyWithImpl(this._self, this._then);

  final EmployeeObject _self;
  final $Res Function(EmployeeObject) _then;

/// Create a copy of EmployeeObject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? arNameController = null,Object? enNameController = null,Object? emailController = null,Object? phoneController = null,Object? passwordController = null,Object? workingHoursController = null,Object? branchController = null,Object? typeController = null,Object? positionController = null,Object? countryCode = null,Object? workingHours = null,Object? branch = freezed,Object? type = freezed,Object? position = freezed,Object? image = freezed,}) {
  return _then(_self.copyWith(
arNameController: null == arNameController ? _self.arNameController : arNameController // ignore: cast_nullable_to_non_nullable
as TextEditingController,enNameController: null == enNameController ? _self.enNameController : enNameController // ignore: cast_nullable_to_non_nullable
as TextEditingController,emailController: null == emailController ? _self.emailController : emailController // ignore: cast_nullable_to_non_nullable
as TextEditingController,phoneController: null == phoneController ? _self.phoneController : phoneController // ignore: cast_nullable_to_non_nullable
as TextEditingController,passwordController: null == passwordController ? _self.passwordController : passwordController // ignore: cast_nullable_to_non_nullable
as TextEditingController,workingHoursController: null == workingHoursController ? _self.workingHoursController : workingHoursController // ignore: cast_nullable_to_non_nullable
as TextEditingController,branchController: null == branchController ? _self.branchController : branchController // ignore: cast_nullable_to_non_nullable
as TextEditingController,typeController: null == typeController ? _self.typeController : typeController // ignore: cast_nullable_to_non_nullable
as TextEditingController,positionController: null == positionController ? _self.positionController : positionController // ignore: cast_nullable_to_non_nullable
as TextEditingController,countryCode: null == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String,workingHours: null == workingHours ? _self.workingHours : workingHours // ignore: cast_nullable_to_non_nullable
as int,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as Branch?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EmployeeType?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as EmployeePosition?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}


/// Adds pattern-matching-related methods to [EmployeeObject].
extension EmployeeObjectPatterns on EmployeeObject {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EmployeeObject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EmployeeObject() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EmployeeObject value)  $default,){
final _that = this;
switch (_that) {
case _EmployeeObject():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EmployeeObject value)?  $default,){
final _that = this;
switch (_that) {
case _EmployeeObject() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TextEditingController arNameController,  TextEditingController enNameController,  TextEditingController emailController,  TextEditingController phoneController,  TextEditingController passwordController,  TextEditingController workingHoursController,  TextEditingController branchController,  TextEditingController typeController,  TextEditingController positionController,  String countryCode,  int workingHours,  Branch? branch,  EmployeeType? type,  EmployeePosition? position,  dynamic image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EmployeeObject() when $default != null:
return $default(_that.arNameController,_that.enNameController,_that.emailController,_that.phoneController,_that.passwordController,_that.workingHoursController,_that.branchController,_that.typeController,_that.positionController,_that.countryCode,_that.workingHours,_that.branch,_that.type,_that.position,_that.image);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TextEditingController arNameController,  TextEditingController enNameController,  TextEditingController emailController,  TextEditingController phoneController,  TextEditingController passwordController,  TextEditingController workingHoursController,  TextEditingController branchController,  TextEditingController typeController,  TextEditingController positionController,  String countryCode,  int workingHours,  Branch? branch,  EmployeeType? type,  EmployeePosition? position,  dynamic image)  $default,) {final _that = this;
switch (_that) {
case _EmployeeObject():
return $default(_that.arNameController,_that.enNameController,_that.emailController,_that.phoneController,_that.passwordController,_that.workingHoursController,_that.branchController,_that.typeController,_that.positionController,_that.countryCode,_that.workingHours,_that.branch,_that.type,_that.position,_that.image);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TextEditingController arNameController,  TextEditingController enNameController,  TextEditingController emailController,  TextEditingController phoneController,  TextEditingController passwordController,  TextEditingController workingHoursController,  TextEditingController branchController,  TextEditingController typeController,  TextEditingController positionController,  String countryCode,  int workingHours,  Branch? branch,  EmployeeType? type,  EmployeePosition? position,  dynamic image)?  $default,) {final _that = this;
switch (_that) {
case _EmployeeObject() when $default != null:
return $default(_that.arNameController,_that.enNameController,_that.emailController,_that.phoneController,_that.passwordController,_that.workingHoursController,_that.branchController,_that.typeController,_that.positionController,_that.countryCode,_that.workingHours,_that.branch,_that.type,_that.position,_that.image);case _:
  return null;

}
}

}

/// @nodoc


class _EmployeeObject implements EmployeeObject {
   _EmployeeObject(this.arNameController, this.enNameController, this.emailController, this.phoneController, this.passwordController, this.workingHoursController, this.branchController, this.typeController, this.positionController, this.countryCode, this.workingHours, this.branch, this.type, this.position, this.image);
  

@override final  TextEditingController arNameController;
@override final  TextEditingController enNameController;
@override final  TextEditingController emailController;
@override final  TextEditingController phoneController;
@override final  TextEditingController passwordController;
@override final  TextEditingController workingHoursController;
@override final  TextEditingController branchController;
@override final  TextEditingController typeController;
@override final  TextEditingController positionController;
@override final  String countryCode;
@override final  int workingHours;
@override final  Branch? branch;
@override final  EmployeeType? type;
@override final  EmployeePosition? position;
@override final  dynamic image;

/// Create a copy of EmployeeObject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmployeeObjectCopyWith<_EmployeeObject> get copyWith => __$EmployeeObjectCopyWithImpl<_EmployeeObject>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmployeeObject&&(identical(other.arNameController, arNameController) || other.arNameController == arNameController)&&(identical(other.enNameController, enNameController) || other.enNameController == enNameController)&&(identical(other.emailController, emailController) || other.emailController == emailController)&&(identical(other.phoneController, phoneController) || other.phoneController == phoneController)&&(identical(other.passwordController, passwordController) || other.passwordController == passwordController)&&(identical(other.workingHoursController, workingHoursController) || other.workingHoursController == workingHoursController)&&(identical(other.branchController, branchController) || other.branchController == branchController)&&(identical(other.typeController, typeController) || other.typeController == typeController)&&(identical(other.positionController, positionController) || other.positionController == positionController)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode)&&(identical(other.workingHours, workingHours) || other.workingHours == workingHours)&&(identical(other.branch, branch) || other.branch == branch)&&(identical(other.type, type) || other.type == type)&&(identical(other.position, position) || other.position == position)&&const DeepCollectionEquality().equals(other.image, image));
}


@override
int get hashCode => Object.hash(runtimeType,arNameController,enNameController,emailController,phoneController,passwordController,workingHoursController,branchController,typeController,positionController,countryCode,workingHours,branch,type,position,const DeepCollectionEquality().hash(image));

@override
String toString() {
  return 'EmployeeObject(arNameController: $arNameController, enNameController: $enNameController, emailController: $emailController, phoneController: $phoneController, passwordController: $passwordController, workingHoursController: $workingHoursController, branchController: $branchController, typeController: $typeController, positionController: $positionController, countryCode: $countryCode, workingHours: $workingHours, branch: $branch, type: $type, position: $position, image: $image)';
}


}

/// @nodoc
abstract mixin class _$EmployeeObjectCopyWith<$Res> implements $EmployeeObjectCopyWith<$Res> {
  factory _$EmployeeObjectCopyWith(_EmployeeObject value, $Res Function(_EmployeeObject) _then) = __$EmployeeObjectCopyWithImpl;
@override @useResult
$Res call({
 TextEditingController arNameController, TextEditingController enNameController, TextEditingController emailController, TextEditingController phoneController, TextEditingController passwordController, TextEditingController workingHoursController, TextEditingController branchController, TextEditingController typeController, TextEditingController positionController, String countryCode, int workingHours, Branch? branch, EmployeeType? type, EmployeePosition? position, dynamic image
});




}
/// @nodoc
class __$EmployeeObjectCopyWithImpl<$Res>
    implements _$EmployeeObjectCopyWith<$Res> {
  __$EmployeeObjectCopyWithImpl(this._self, this._then);

  final _EmployeeObject _self;
  final $Res Function(_EmployeeObject) _then;

/// Create a copy of EmployeeObject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? arNameController = null,Object? enNameController = null,Object? emailController = null,Object? phoneController = null,Object? passwordController = null,Object? workingHoursController = null,Object? branchController = null,Object? typeController = null,Object? positionController = null,Object? countryCode = null,Object? workingHours = null,Object? branch = freezed,Object? type = freezed,Object? position = freezed,Object? image = freezed,}) {
  return _then(_EmployeeObject(
null == arNameController ? _self.arNameController : arNameController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == enNameController ? _self.enNameController : enNameController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == emailController ? _self.emailController : emailController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == phoneController ? _self.phoneController : phoneController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == passwordController ? _self.passwordController : passwordController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == workingHoursController ? _self.workingHoursController : workingHoursController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == branchController ? _self.branchController : branchController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == typeController ? _self.typeController : typeController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == positionController ? _self.positionController : positionController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String,null == workingHours ? _self.workingHours : workingHours // ignore: cast_nullable_to_non_nullable
as int,freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as Branch?,freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EmployeeType?,freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as EmployeePosition?,freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

/// @nodoc
mixin _$ReservationObject {

 String get countryCode; double get totalCost; Duration get totalDuration; DateTime? get clientBirthdate; DateTime? get date; DateTime? get time; dynamic get deposit; Branch? get branch; Offer? get offer; PaymentMethod? get paymentMethod; List<SystemService> get services; TextEditingController get clientNameController; TextEditingController get phoneController; TextEditingController get notesController;
/// Create a copy of ReservationObject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReservationObjectCopyWith<ReservationObject> get copyWith => _$ReservationObjectCopyWithImpl<ReservationObject>(this as ReservationObject, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReservationObject&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode)&&(identical(other.totalCost, totalCost) || other.totalCost == totalCost)&&(identical(other.totalDuration, totalDuration) || other.totalDuration == totalDuration)&&(identical(other.clientBirthdate, clientBirthdate) || other.clientBirthdate == clientBirthdate)&&(identical(other.date, date) || other.date == date)&&(identical(other.time, time) || other.time == time)&&const DeepCollectionEquality().equals(other.deposit, deposit)&&(identical(other.branch, branch) || other.branch == branch)&&(identical(other.offer, offer) || other.offer == offer)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&const DeepCollectionEquality().equals(other.services, services)&&(identical(other.clientNameController, clientNameController) || other.clientNameController == clientNameController)&&(identical(other.phoneController, phoneController) || other.phoneController == phoneController)&&(identical(other.notesController, notesController) || other.notesController == notesController));
}


@override
int get hashCode => Object.hash(runtimeType,countryCode,totalCost,totalDuration,clientBirthdate,date,time,const DeepCollectionEquality().hash(deposit),branch,offer,paymentMethod,const DeepCollectionEquality().hash(services),clientNameController,phoneController,notesController);

@override
String toString() {
  return 'ReservationObject(countryCode: $countryCode, totalCost: $totalCost, totalDuration: $totalDuration, clientBirthdate: $clientBirthdate, date: $date, time: $time, deposit: $deposit, branch: $branch, offer: $offer, paymentMethod: $paymentMethod, services: $services, clientNameController: $clientNameController, phoneController: $phoneController, notesController: $notesController)';
}


}

/// @nodoc
abstract mixin class $ReservationObjectCopyWith<$Res>  {
  factory $ReservationObjectCopyWith(ReservationObject value, $Res Function(ReservationObject) _then) = _$ReservationObjectCopyWithImpl;
@useResult
$Res call({
 String countryCode, double totalCost, Duration totalDuration, DateTime? clientBirthdate, DateTime? date, DateTime? time, dynamic deposit, Branch? branch, Offer? offer, PaymentMethod? paymentMethod, List<SystemService> services, TextEditingController clientNameController, TextEditingController phoneController, TextEditingController notesController
});




}
/// @nodoc
class _$ReservationObjectCopyWithImpl<$Res>
    implements $ReservationObjectCopyWith<$Res> {
  _$ReservationObjectCopyWithImpl(this._self, this._then);

  final ReservationObject _self;
  final $Res Function(ReservationObject) _then;

/// Create a copy of ReservationObject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? countryCode = null,Object? totalCost = null,Object? totalDuration = null,Object? clientBirthdate = freezed,Object? date = freezed,Object? time = freezed,Object? deposit = freezed,Object? branch = freezed,Object? offer = freezed,Object? paymentMethod = freezed,Object? services = null,Object? clientNameController = null,Object? phoneController = null,Object? notesController = null,}) {
  return _then(_self.copyWith(
countryCode: null == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String,totalCost: null == totalCost ? _self.totalCost : totalCost // ignore: cast_nullable_to_non_nullable
as double,totalDuration: null == totalDuration ? _self.totalDuration : totalDuration // ignore: cast_nullable_to_non_nullable
as Duration,clientBirthdate: freezed == clientBirthdate ? _self.clientBirthdate : clientBirthdate // ignore: cast_nullable_to_non_nullable
as DateTime?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime?,deposit: freezed == deposit ? _self.deposit : deposit // ignore: cast_nullable_to_non_nullable
as dynamic,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as Branch?,offer: freezed == offer ? _self.offer : offer // ignore: cast_nullable_to_non_nullable
as Offer?,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod?,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as List<SystemService>,clientNameController: null == clientNameController ? _self.clientNameController : clientNameController // ignore: cast_nullable_to_non_nullable
as TextEditingController,phoneController: null == phoneController ? _self.phoneController : phoneController // ignore: cast_nullable_to_non_nullable
as TextEditingController,notesController: null == notesController ? _self.notesController : notesController // ignore: cast_nullable_to_non_nullable
as TextEditingController,
  ));
}

}


/// Adds pattern-matching-related methods to [ReservationObject].
extension ReservationObjectPatterns on ReservationObject {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReservationObject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReservationObject() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReservationObject value)  $default,){
final _that = this;
switch (_that) {
case _ReservationObject():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReservationObject value)?  $default,){
final _that = this;
switch (_that) {
case _ReservationObject() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String countryCode,  double totalCost,  Duration totalDuration,  DateTime? clientBirthdate,  DateTime? date,  DateTime? time,  dynamic deposit,  Branch? branch,  Offer? offer,  PaymentMethod? paymentMethod,  List<SystemService> services,  TextEditingController clientNameController,  TextEditingController phoneController,  TextEditingController notesController)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReservationObject() when $default != null:
return $default(_that.countryCode,_that.totalCost,_that.totalDuration,_that.clientBirthdate,_that.date,_that.time,_that.deposit,_that.branch,_that.offer,_that.paymentMethod,_that.services,_that.clientNameController,_that.phoneController,_that.notesController);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String countryCode,  double totalCost,  Duration totalDuration,  DateTime? clientBirthdate,  DateTime? date,  DateTime? time,  dynamic deposit,  Branch? branch,  Offer? offer,  PaymentMethod? paymentMethod,  List<SystemService> services,  TextEditingController clientNameController,  TextEditingController phoneController,  TextEditingController notesController)  $default,) {final _that = this;
switch (_that) {
case _ReservationObject():
return $default(_that.countryCode,_that.totalCost,_that.totalDuration,_that.clientBirthdate,_that.date,_that.time,_that.deposit,_that.branch,_that.offer,_that.paymentMethod,_that.services,_that.clientNameController,_that.phoneController,_that.notesController);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String countryCode,  double totalCost,  Duration totalDuration,  DateTime? clientBirthdate,  DateTime? date,  DateTime? time,  dynamic deposit,  Branch? branch,  Offer? offer,  PaymentMethod? paymentMethod,  List<SystemService> services,  TextEditingController clientNameController,  TextEditingController phoneController,  TextEditingController notesController)?  $default,) {final _that = this;
switch (_that) {
case _ReservationObject() when $default != null:
return $default(_that.countryCode,_that.totalCost,_that.totalDuration,_that.clientBirthdate,_that.date,_that.time,_that.deposit,_that.branch,_that.offer,_that.paymentMethod,_that.services,_that.clientNameController,_that.phoneController,_that.notesController);case _:
  return null;

}
}

}

/// @nodoc


class _ReservationObject implements ReservationObject {
   _ReservationObject(this.countryCode, this.totalCost, this.totalDuration, this.clientBirthdate, this.date, this.time, this.deposit, this.branch, this.offer, this.paymentMethod, final  List<SystemService> services, this.clientNameController, this.phoneController, this.notesController): _services = services;
  

@override final  String countryCode;
@override final  double totalCost;
@override final  Duration totalDuration;
@override final  DateTime? clientBirthdate;
@override final  DateTime? date;
@override final  DateTime? time;
@override final  dynamic deposit;
@override final  Branch? branch;
@override final  Offer? offer;
@override final  PaymentMethod? paymentMethod;
 final  List<SystemService> _services;
@override List<SystemService> get services {
  if (_services is EqualUnmodifiableListView) return _services;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_services);
}

@override final  TextEditingController clientNameController;
@override final  TextEditingController phoneController;
@override final  TextEditingController notesController;

/// Create a copy of ReservationObject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReservationObjectCopyWith<_ReservationObject> get copyWith => __$ReservationObjectCopyWithImpl<_ReservationObject>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReservationObject&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode)&&(identical(other.totalCost, totalCost) || other.totalCost == totalCost)&&(identical(other.totalDuration, totalDuration) || other.totalDuration == totalDuration)&&(identical(other.clientBirthdate, clientBirthdate) || other.clientBirthdate == clientBirthdate)&&(identical(other.date, date) || other.date == date)&&(identical(other.time, time) || other.time == time)&&const DeepCollectionEquality().equals(other.deposit, deposit)&&(identical(other.branch, branch) || other.branch == branch)&&(identical(other.offer, offer) || other.offer == offer)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&const DeepCollectionEquality().equals(other._services, _services)&&(identical(other.clientNameController, clientNameController) || other.clientNameController == clientNameController)&&(identical(other.phoneController, phoneController) || other.phoneController == phoneController)&&(identical(other.notesController, notesController) || other.notesController == notesController));
}


@override
int get hashCode => Object.hash(runtimeType,countryCode,totalCost,totalDuration,clientBirthdate,date,time,const DeepCollectionEquality().hash(deposit),branch,offer,paymentMethod,const DeepCollectionEquality().hash(_services),clientNameController,phoneController,notesController);

@override
String toString() {
  return 'ReservationObject(countryCode: $countryCode, totalCost: $totalCost, totalDuration: $totalDuration, clientBirthdate: $clientBirthdate, date: $date, time: $time, deposit: $deposit, branch: $branch, offer: $offer, paymentMethod: $paymentMethod, services: $services, clientNameController: $clientNameController, phoneController: $phoneController, notesController: $notesController)';
}


}

/// @nodoc
abstract mixin class _$ReservationObjectCopyWith<$Res> implements $ReservationObjectCopyWith<$Res> {
  factory _$ReservationObjectCopyWith(_ReservationObject value, $Res Function(_ReservationObject) _then) = __$ReservationObjectCopyWithImpl;
@override @useResult
$Res call({
 String countryCode, double totalCost, Duration totalDuration, DateTime? clientBirthdate, DateTime? date, DateTime? time, dynamic deposit, Branch? branch, Offer? offer, PaymentMethod? paymentMethod, List<SystemService> services, TextEditingController clientNameController, TextEditingController phoneController, TextEditingController notesController
});




}
/// @nodoc
class __$ReservationObjectCopyWithImpl<$Res>
    implements _$ReservationObjectCopyWith<$Res> {
  __$ReservationObjectCopyWithImpl(this._self, this._then);

  final _ReservationObject _self;
  final $Res Function(_ReservationObject) _then;

/// Create a copy of ReservationObject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? countryCode = null,Object? totalCost = null,Object? totalDuration = null,Object? clientBirthdate = freezed,Object? date = freezed,Object? time = freezed,Object? deposit = freezed,Object? branch = freezed,Object? offer = freezed,Object? paymentMethod = freezed,Object? services = null,Object? clientNameController = null,Object? phoneController = null,Object? notesController = null,}) {
  return _then(_ReservationObject(
null == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String,null == totalCost ? _self.totalCost : totalCost // ignore: cast_nullable_to_non_nullable
as double,null == totalDuration ? _self.totalDuration : totalDuration // ignore: cast_nullable_to_non_nullable
as Duration,freezed == clientBirthdate ? _self.clientBirthdate : clientBirthdate // ignore: cast_nullable_to_non_nullable
as DateTime?,freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime?,freezed == deposit ? _self.deposit : deposit // ignore: cast_nullable_to_non_nullable
as dynamic,freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as Branch?,freezed == offer ? _self.offer : offer // ignore: cast_nullable_to_non_nullable
as Offer?,freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod?,null == services ? _self._services : services // ignore: cast_nullable_to_non_nullable
as List<SystemService>,null == clientNameController ? _self.clientNameController : clientNameController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == phoneController ? _self.phoneController : phoneController // ignore: cast_nullable_to_non_nullable
as TextEditingController,null == notesController ? _self.notesController : notesController // ignore: cast_nullable_to_non_nullable
as TextEditingController,
  ));
}


}

/// @nodoc
mixin _$WeekTimeFrameObject {

 WeekDay? get selectedDay; List<DayTimeFrameObject> get daysFrames;
/// Create a copy of WeekTimeFrameObject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeekTimeFrameObjectCopyWith<WeekTimeFrameObject> get copyWith => _$WeekTimeFrameObjectCopyWithImpl<WeekTimeFrameObject>(this as WeekTimeFrameObject, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeekTimeFrameObject&&(identical(other.selectedDay, selectedDay) || other.selectedDay == selectedDay)&&const DeepCollectionEquality().equals(other.daysFrames, daysFrames));
}


@override
int get hashCode => Object.hash(runtimeType,selectedDay,const DeepCollectionEquality().hash(daysFrames));

@override
String toString() {
  return 'WeekTimeFrameObject(selectedDay: $selectedDay, daysFrames: $daysFrames)';
}


}

/// @nodoc
abstract mixin class $WeekTimeFrameObjectCopyWith<$Res>  {
  factory $WeekTimeFrameObjectCopyWith(WeekTimeFrameObject value, $Res Function(WeekTimeFrameObject) _then) = _$WeekTimeFrameObjectCopyWithImpl;
@useResult
$Res call({
 WeekDay? selectedDay, List<DayTimeFrameObject> daysFrames
});




}
/// @nodoc
class _$WeekTimeFrameObjectCopyWithImpl<$Res>
    implements $WeekTimeFrameObjectCopyWith<$Res> {
  _$WeekTimeFrameObjectCopyWithImpl(this._self, this._then);

  final WeekTimeFrameObject _self;
  final $Res Function(WeekTimeFrameObject) _then;

/// Create a copy of WeekTimeFrameObject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedDay = freezed,Object? daysFrames = null,}) {
  return _then(_self.copyWith(
selectedDay: freezed == selectedDay ? _self.selectedDay : selectedDay // ignore: cast_nullable_to_non_nullable
as WeekDay?,daysFrames: null == daysFrames ? _self.daysFrames : daysFrames // ignore: cast_nullable_to_non_nullable
as List<DayTimeFrameObject>,
  ));
}

}


/// Adds pattern-matching-related methods to [WeekTimeFrameObject].
extension WeekTimeFrameObjectPatterns on WeekTimeFrameObject {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeekTimeFrameObject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeekTimeFrameObject() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeekTimeFrameObject value)  $default,){
final _that = this;
switch (_that) {
case _WeekTimeFrameObject():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeekTimeFrameObject value)?  $default,){
final _that = this;
switch (_that) {
case _WeekTimeFrameObject() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WeekDay? selectedDay,  List<DayTimeFrameObject> daysFrames)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeekTimeFrameObject() when $default != null:
return $default(_that.selectedDay,_that.daysFrames);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WeekDay? selectedDay,  List<DayTimeFrameObject> daysFrames)  $default,) {final _that = this;
switch (_that) {
case _WeekTimeFrameObject():
return $default(_that.selectedDay,_that.daysFrames);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WeekDay? selectedDay,  List<DayTimeFrameObject> daysFrames)?  $default,) {final _that = this;
switch (_that) {
case _WeekTimeFrameObject() when $default != null:
return $default(_that.selectedDay,_that.daysFrames);case _:
  return null;

}
}

}

/// @nodoc


class _WeekTimeFrameObject implements WeekTimeFrameObject {
   _WeekTimeFrameObject(this.selectedDay, final  List<DayTimeFrameObject> daysFrames): _daysFrames = daysFrames;
  

@override final  WeekDay? selectedDay;
 final  List<DayTimeFrameObject> _daysFrames;
@override List<DayTimeFrameObject> get daysFrames {
  if (_daysFrames is EqualUnmodifiableListView) return _daysFrames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_daysFrames);
}


/// Create a copy of WeekTimeFrameObject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeekTimeFrameObjectCopyWith<_WeekTimeFrameObject> get copyWith => __$WeekTimeFrameObjectCopyWithImpl<_WeekTimeFrameObject>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeekTimeFrameObject&&(identical(other.selectedDay, selectedDay) || other.selectedDay == selectedDay)&&const DeepCollectionEquality().equals(other._daysFrames, _daysFrames));
}


@override
int get hashCode => Object.hash(runtimeType,selectedDay,const DeepCollectionEquality().hash(_daysFrames));

@override
String toString() {
  return 'WeekTimeFrameObject(selectedDay: $selectedDay, daysFrames: $daysFrames)';
}


}

/// @nodoc
abstract mixin class _$WeekTimeFrameObjectCopyWith<$Res> implements $WeekTimeFrameObjectCopyWith<$Res> {
  factory _$WeekTimeFrameObjectCopyWith(_WeekTimeFrameObject value, $Res Function(_WeekTimeFrameObject) _then) = __$WeekTimeFrameObjectCopyWithImpl;
@override @useResult
$Res call({
 WeekDay? selectedDay, List<DayTimeFrameObject> daysFrames
});




}
/// @nodoc
class __$WeekTimeFrameObjectCopyWithImpl<$Res>
    implements _$WeekTimeFrameObjectCopyWith<$Res> {
  __$WeekTimeFrameObjectCopyWithImpl(this._self, this._then);

  final _WeekTimeFrameObject _self;
  final $Res Function(_WeekTimeFrameObject) _then;

/// Create a copy of WeekTimeFrameObject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedDay = freezed,Object? daysFrames = null,}) {
  return _then(_WeekTimeFrameObject(
freezed == selectedDay ? _self.selectedDay : selectedDay // ignore: cast_nullable_to_non_nullable
as WeekDay?,null == daysFrames ? _self._daysFrames : daysFrames // ignore: cast_nullable_to_non_nullable
as List<DayTimeFrameObject>,
  ));
}


}

/// @nodoc
mixin _$DayTimeFrameObject {

 WeekDay get day; List<TimeSlot> get activePeriods;
/// Create a copy of DayTimeFrameObject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DayTimeFrameObjectCopyWith<DayTimeFrameObject> get copyWith => _$DayTimeFrameObjectCopyWithImpl<DayTimeFrameObject>(this as DayTimeFrameObject, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DayTimeFrameObject&&(identical(other.day, day) || other.day == day)&&const DeepCollectionEquality().equals(other.activePeriods, activePeriods));
}


@override
int get hashCode => Object.hash(runtimeType,day,const DeepCollectionEquality().hash(activePeriods));

@override
String toString() {
  return 'DayTimeFrameObject(day: $day, activePeriods: $activePeriods)';
}


}

/// @nodoc
abstract mixin class $DayTimeFrameObjectCopyWith<$Res>  {
  factory $DayTimeFrameObjectCopyWith(DayTimeFrameObject value, $Res Function(DayTimeFrameObject) _then) = _$DayTimeFrameObjectCopyWithImpl;
@useResult
$Res call({
 WeekDay day, List<TimeSlot> activePeriods
});




}
/// @nodoc
class _$DayTimeFrameObjectCopyWithImpl<$Res>
    implements $DayTimeFrameObjectCopyWith<$Res> {
  _$DayTimeFrameObjectCopyWithImpl(this._self, this._then);

  final DayTimeFrameObject _self;
  final $Res Function(DayTimeFrameObject) _then;

/// Create a copy of DayTimeFrameObject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? activePeriods = null,}) {
  return _then(_self.copyWith(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as WeekDay,activePeriods: null == activePeriods ? _self.activePeriods : activePeriods // ignore: cast_nullable_to_non_nullable
as List<TimeSlot>,
  ));
}

}


/// Adds pattern-matching-related methods to [DayTimeFrameObject].
extension DayTimeFrameObjectPatterns on DayTimeFrameObject {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DayTimeFrameObject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DayTimeFrameObject() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DayTimeFrameObject value)  $default,){
final _that = this;
switch (_that) {
case _DayTimeFrameObject():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DayTimeFrameObject value)?  $default,){
final _that = this;
switch (_that) {
case _DayTimeFrameObject() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WeekDay day,  List<TimeSlot> activePeriods)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DayTimeFrameObject() when $default != null:
return $default(_that.day,_that.activePeriods);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WeekDay day,  List<TimeSlot> activePeriods)  $default,) {final _that = this;
switch (_that) {
case _DayTimeFrameObject():
return $default(_that.day,_that.activePeriods);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WeekDay day,  List<TimeSlot> activePeriods)?  $default,) {final _that = this;
switch (_that) {
case _DayTimeFrameObject() when $default != null:
return $default(_that.day,_that.activePeriods);case _:
  return null;

}
}

}

/// @nodoc


class _DayTimeFrameObject implements DayTimeFrameObject {
   _DayTimeFrameObject(this.day, final  List<TimeSlot> activePeriods): _activePeriods = activePeriods;
  

@override final  WeekDay day;
 final  List<TimeSlot> _activePeriods;
@override List<TimeSlot> get activePeriods {
  if (_activePeriods is EqualUnmodifiableListView) return _activePeriods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activePeriods);
}


/// Create a copy of DayTimeFrameObject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DayTimeFrameObjectCopyWith<_DayTimeFrameObject> get copyWith => __$DayTimeFrameObjectCopyWithImpl<_DayTimeFrameObject>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DayTimeFrameObject&&(identical(other.day, day) || other.day == day)&&const DeepCollectionEquality().equals(other._activePeriods, _activePeriods));
}


@override
int get hashCode => Object.hash(runtimeType,day,const DeepCollectionEquality().hash(_activePeriods));

@override
String toString() {
  return 'DayTimeFrameObject(day: $day, activePeriods: $activePeriods)';
}


}

/// @nodoc
abstract mixin class _$DayTimeFrameObjectCopyWith<$Res> implements $DayTimeFrameObjectCopyWith<$Res> {
  factory _$DayTimeFrameObjectCopyWith(_DayTimeFrameObject value, $Res Function(_DayTimeFrameObject) _then) = __$DayTimeFrameObjectCopyWithImpl;
@override @useResult
$Res call({
 WeekDay day, List<TimeSlot> activePeriods
});




}
/// @nodoc
class __$DayTimeFrameObjectCopyWithImpl<$Res>
    implements _$DayTimeFrameObjectCopyWith<$Res> {
  __$DayTimeFrameObjectCopyWithImpl(this._self, this._then);

  final _DayTimeFrameObject _self;
  final $Res Function(_DayTimeFrameObject) _then;

/// Create a copy of DayTimeFrameObject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? activePeriods = null,}) {
  return _then(_DayTimeFrameObject(
null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as WeekDay,null == activePeriods ? _self._activePeriods : activePeriods // ignore: cast_nullable_to_non_nullable
as List<TimeSlot>,
  ));
}


}

// dart format on
