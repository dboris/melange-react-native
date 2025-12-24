(** Systrace - Performance tracing *)

(** Install hooks for tracing *)
external installReactHook : unit -> unit = "installReactHook"
[@@mel.module "react-native"] [@@mel.scope "Systrace"]

(** Set enabled to true for tracing to work *)
external setEnabled : bool -> unit = "setEnabled"
[@@mel.module "react-native"] [@@mel.scope "Systrace"]

(** Check if tracing is enabled *)
external isEnabled : unit -> bool = "isEnabled"
[@@mel.module "react-native"] [@@mel.scope "Systrace"]

(** Begin an async trace event *)
external beginAsyncEvent : string -> unit = "beginAsyncEvent"
[@@mel.module "react-native"] [@@mel.scope "Systrace"]

(** End an async trace event *)
external endAsyncEvent : string -> unit = "endAsyncEvent"
[@@mel.module "react-native"] [@@mel.scope "Systrace"]

(** Begin a trace event *)
external beginEvent : string -> unit = "beginEvent"
[@@mel.module "react-native"] [@@mel.scope "Systrace"]

(** End a trace event *)
external endEvent : unit -> unit = "endEvent"
[@@mel.module "react-native"] [@@mel.scope "Systrace"]

(** A counter to track a value *)
external counterEvent : string -> int -> unit = "counterEvent"
[@@mel.module "react-native"] [@@mel.scope "Systrace"]
