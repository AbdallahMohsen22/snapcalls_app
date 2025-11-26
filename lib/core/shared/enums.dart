enum DeviceType {
  mobile,
  tablet,
  ultraTablet,
  desktop,
  unknown,
}

enum UserRole {
  admin,
  user,
  guest,
}

enum UnitTypes {
  //? ['sale', 'rent', 'instead', 'musataha', 'mortgage', 'installment']
  sale(
    name: "sale",
    typeEn: "For sale",
    typeAr: "بيع",
  ),
  rent(
    name: "rent",
    typeEn: "For rent",
    typeAr: "ايجار",
  ),
  instead(
    name: "instead",
    typeEn: "For trade",
    typeAr: "بدل",
  ),
  musataha(
    name: "musataha",
    typeEn: "For alignment",
    typeAr: "مساطحة",
  ),
  mortgage(
    name: "mortgage",
    typeEn: "For mortgage",
    typeAr: "رهن",
  ),
  installment(
    name: "installment",
    typeEn: "For installment",
    typeAr: "تقسيط",
  );

  final String name;
  final String typeEn;
  final String typeAr;

  const UnitTypes(
      {required this.name, required this.typeEn, required this.typeAr});
}

enum Tabs { home, requests, store, settings }

bool showSearchTextField(Tabs tab) {
  switch (tab) {
    case Tabs.home:
    case Tabs.requests:
    case Tabs.store:
      return true;
    case Tabs.settings:
      return false;
  }
}
