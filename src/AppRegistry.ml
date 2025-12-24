(** AppRegistry - Entry point for React Native apps *)

(** Run params type *)
type runParams

external runParams :
  initialProps:'a Js.t ->
  rootTag:int ->
  unit ->
  runParams = "" [@@mel.obj]

(** Get the list of registered app keys *)
external getAppKeys : unit -> string array = "getAppKeys"
[@@mel.module "react-native"] [@@mel.scope "AppRegistry"]

(** Get the section for a given key *)
external getSectionKeys : unit -> string array = "getSectionKeys"
[@@mel.module "react-native"] [@@mel.scope "AppRegistry"]

(** Register a component as the main entry point.
    The most common way to register an app. *)
external registerComponent : string -> (unit -> React.element React.component) -> unit = "registerComponent"
[@@mel.module "react-native"] [@@mel.scope "AppRegistry"]

(** Register a section (for app sections/bundles) *)
external registerSection : string -> (unit -> React.element React.component) -> unit = "registerSection"
[@@mel.module "react-native"] [@@mel.scope "AppRegistry"]

(** Run the application *)
external runApplication : string -> runParams -> unit = "runApplication"
[@@mel.module "react-native"] [@@mel.scope "AppRegistry"]

(** Unmount the application at the given root tag *)
external unmountApplicationComponentAtRootTag : int -> unit = "unmountApplicationComponentAtRootTag"
[@@mel.module "react-native"] [@@mel.scope "AppRegistry"]

(** Register a headless task (runs without UI).
    The task provider should return a function that takes data and returns a Promise. *)
external registerHeadlessTask : string -> (unit -> ('a -> unit Js.Promise.t)) -> unit = "registerHeadlessTask"
[@@mel.module "react-native"] [@@mel.scope "AppRegistry"]

(** Start a headless task *)
external startHeadlessTask : int -> string -> 'a -> unit = "startHeadlessTask"
[@@mel.module "react-native"] [@@mel.scope "AppRegistry"]

(** Cancel a headless task *)
external cancelHeadlessTask : int -> string -> unit = "cancelHeadlessTask"
[@@mel.module "react-native"] [@@mel.scope "AppRegistry"]
