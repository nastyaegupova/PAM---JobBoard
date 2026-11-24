// Ответ: либо успех с данными, либо ошибка с текстом
sealed class Result<T> {
  const Result();
}

// Успех: внутри данные (value)
class Ok<T> extends Result<T> {
  const Ok(this.value);
  final T value;
}

// Ошибка: внутри текст ошибки (msg)
class Err<T> extends Result<T> {
  const Err(this.msg);
  final String msg;
}