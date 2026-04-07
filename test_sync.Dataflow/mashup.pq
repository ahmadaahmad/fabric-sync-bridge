[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "Tablew_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared bhjhbhjbj = let
  Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("i44FAA==", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [Column1 = _t])
in
  Source;
shared Tablew_DataDestination = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = null]),
  Navigation_1 = Pattern{[workspaceId = "2b3676de-ef83-45cf-a735-8c03a68785c8"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "aeb26fde-a8f0-4af0-80ef-a4fdc92bf174"]}[Data],
  TableNavigation = Navigation_2{[Id = "Tablew", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
