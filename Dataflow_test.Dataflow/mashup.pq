[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "Tabletest_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared #"Tabletes t" = let
  Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("i45WKkktLnHOz1GKjQUA", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [Column1 = _t])
in
  Source;
shared Tabletest_DataDestination = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = null]),
  Navigation_1 = Pattern{[workspaceId = "2b3676de-ef83-45cf-a735-8c03a68785c8"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "3fa3993a-5b1e-4d6c-a88c-c3cb44a92f52"]}[Data],
  TableNavigation = Navigation_2{[Id = "Tabletest", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
