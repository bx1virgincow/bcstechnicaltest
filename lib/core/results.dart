
abstract class Results<T> {}

class Failure<T> extends Results{
  final String errorMessage;
  Failure({required this.errorMessage});
}