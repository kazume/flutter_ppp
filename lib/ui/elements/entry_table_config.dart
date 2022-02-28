class EntryTableConfig {
  final int minimumNumberOfDataColumns;
  final int maximumNumberOfDataColumns;
  final int maximumNumberOfDataRows;
  final int firstColumnFlex;
  final bool alignFirstColumnLeft;

  const EntryTableConfig({
    this.minimumNumberOfDataColumns = 1,
    this.maximumNumberOfDataColumns = 1,
    this.maximumNumberOfDataRows = 10, // only used for funnel atm
    this.firstColumnFlex = 1,
    this.alignFirstColumnLeft = false,
  });
}