(** DynamicColorIOS - iOS dark mode colors *)

type dynamicColorSpec

external spec :
  light:Color.t ->
  dark:Color.t ->
  ?highContrastLight:Color.t ->
  ?highContrastDark:Color.t ->
  unit ->
  dynamicColorSpec = "" [@@mel.obj]

(** Create a color that changes based on appearance mode *)
external make : dynamicColorSpec -> Color.t = "DynamicColorIOS"
[@@mel.module "react-native"]
