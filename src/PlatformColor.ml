(** PlatformColor - Platform-specific semantic colors *)

(** Get a platform-specific color by name.
    On iOS: Uses UIColor semantic colors (e.g., "systemBlue", "label")
    On Android: Uses Android color resources (e.g., "@android:color/holo_blue_bright") *)
external platformColor : string -> Color.t = "PlatformColor"
[@@mel.module "react-native"]

(** Get a platform-specific color with fallback options *)
external platformColorWithFallbacks : string array -> Color.t = "PlatformColor"
[@@mel.module "react-native"] [@@mel.variadic]
