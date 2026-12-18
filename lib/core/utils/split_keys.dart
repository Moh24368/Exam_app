Set<String> splitKeys(String value) =>
    value.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toSet();
