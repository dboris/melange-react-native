(** LogBox - Control log box display *)

(** Install LogBox *)
external install : unit -> unit = "install"
[@@mel.module "react-native"] [@@mel.scope "LogBox"]

(** Uninstall LogBox *)
external uninstall : unit -> unit = "uninstall"
[@@mel.module "react-native"] [@@mel.scope "LogBox"]

(** Ignore all log notifications matching any of the supplied patterns *)
external ignoreLogs : string array -> unit = "ignoreLogs"
[@@mel.module "react-native"] [@@mel.scope "LogBox"]

(** Ignore all logs *)
external ignoreAllLogs : ?value:bool -> unit -> unit = "ignoreAllLogs"
[@@mel.module "react-native"] [@@mel.scope "LogBox"]
