enum UserRole {
  ngo('NGO / Field Officer'),
  admin('Admin / NCCR Verifier'),
  investor('Investor');

  const UserRole(this.displayName);
  final String displayName;
}
