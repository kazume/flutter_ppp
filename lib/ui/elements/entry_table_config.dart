class EntryTableConfig {
  final int minimumNumberOfDataColumns;
  final int maximumNumberOfDataColumns;
  final int firstColumnFlex;
  final bool alignFirstColumnLeft;

  const EntryTableConfig({
    this.minimumNumberOfDataColumns = 1,
    this.maximumNumberOfDataColumns = 1,
    this.firstColumnFlex = 1,
    this.alignFirstColumnLeft = false,
  });
}