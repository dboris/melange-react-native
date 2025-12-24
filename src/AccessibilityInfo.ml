(** AccessibilityInfo API - query and respond to accessibility settings *)

type subscription

(** Check if a screen reader is enabled *)
external isScreenReaderEnabled : unit -> bool Js.Promise.t = "isScreenReaderEnabled"
[@@mel.module "react-native"] [@@mel.scope "AccessibilityInfo"]

(** Check if bold text is enabled (iOS) *)
external isBoldTextEnabled : unit -> bool Js.Promise.t = "isBoldTextEnabled"
[@@mel.module "react-native"] [@@mel.scope "AccessibilityInfo"]

(** Check if grayscale is enabled (iOS) *)
external isGrayscaleEnabled : unit -> bool Js.Promise.t = "isGrayscaleEnabled"
[@@mel.module "react-native"] [@@mel.scope "AccessibilityInfo"]

(** Check if invert colors is enabled (iOS) *)
external isInvertColorsEnabled : unit -> bool Js.Promise.t = "isInvertColorsEnabled"
[@@mel.module "react-native"] [@@mel.scope "AccessibilityInfo"]

(** Check if reduce motion is enabled *)
external isReduceMotionEnabled : unit -> bool Js.Promise.t = "isReduceMotionEnabled"
[@@mel.module "react-native"] [@@mel.scope "AccessibilityInfo"]

(** Check if reduce transparency is enabled (iOS) *)
external isReduceTransparencyEnabled : unit -> bool Js.Promise.t = "isReduceTransparencyEnabled"
[@@mel.module "react-native"] [@@mel.scope "AccessibilityInfo"]

(** Announce a message for screen readers *)
external announceForAccessibility : string -> unit = "announceForAccessibility"
[@@mel.module "react-native"] [@@mel.scope "AccessibilityInfo"]

(** Set focus to an accessibility element *)
external setAccessibilityFocus : int -> unit = "setAccessibilityFocus"
[@@mel.module "react-native"] [@@mel.scope "AccessibilityInfo"]

(** Add event listener *)
external addEventListener : string -> (bool -> unit) -> subscription = "addEventListener"
[@@mel.module "react-native"] [@@mel.scope "AccessibilityInfo"]

(** Remove subscription *)
external remove : subscription -> unit = "remove" [@@mel.send]

(** Event names *)
let screenReaderChanged = "screenReaderChanged"
let reduceMotionChanged = "reduceMotionChanged"
let boldTextChanged = "boldTextChanged"
let grayscaleChanged = "grayscaleChanged"
let invertColorsChanged = "invertColorsChanged"
let reduceTransparencyChanged = "reduceTransparencyChanged"
