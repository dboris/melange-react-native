(** useWindowDimensions hook - responsive design hook *)

(** Window dimensions result *)
type windowDimensions = {
  width: float;
  height: float;
  scale: float;
  fontScale: float;
}

(** Hook that returns the current window dimensions.
    Updates automatically when dimensions change (e.g., orientation). *)
external useWindowDimensions : unit -> windowDimensions = "useWindowDimensions"
[@@mel.module "react-native"]
