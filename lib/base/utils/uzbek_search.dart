/// Match both Uzbek Latin spellings while leaving stored/user text unchanged.
String normalizeUzbekSearch(String value) => value
    .toLowerCase()
    .replaceAll('ş', 'sh')
    .replaceAll('ç', 'ch')
    .replaceAll('ö', 'o')
    .replaceAll('ğ', 'g')
    .replaceAll(RegExp("['‘’ʻʼ`]"), '');
