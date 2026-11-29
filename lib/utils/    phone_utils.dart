String normalizePhone(String phone) {
  String number = phone.replaceAll(RegExp(r'[^0-9]'), '');
  if (number.startsWith('91') && number.length == 12) {
    number = number.substring(2);
  }

  return number;
}
