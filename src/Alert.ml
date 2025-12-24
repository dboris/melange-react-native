(** Alert API - display alert dialogs *)

type buttonStyle = [ `default | `cancel | `destructive ]

type button

external button :
  ?text:string ->
  ?onPress:(unit -> unit) ->
  ?style:buttonStyle ->
  ?isPreferred:bool ->
  unit ->
  button = "" [@@mel.obj]

type options

external options :
  ?cancelable:bool ->
  ?onDismiss:(unit -> unit) ->
  unit ->
  options = "" [@@mel.obj]

(** Display an alert dialog *)
external alert :
  title:string ->
  ?message:string ->
  ?buttons:button array ->
  ?options:options ->
  unit ->
  unit = "alert"
[@@mel.scope "Alert"] [@@mel.module "react-native"]

(** iOS only: display a prompt dialog *)
external prompt :
  title:string ->
  ?message:string ->
  ?callback:(string -> unit) ->
  ?type_:([
    | `default
    | `plainText [@mel.as "plain-text"]
    | `secureText [@mel.as "secure-text"]
    | `loginPassword [@mel.as "login-password"]
  ] [@mel.string]) ->
  ?defaultValue:string ->
  ?keyboardType:string ->
  unit ->
  unit = "prompt"
[@@mel.scope "Alert"] [@@mel.module "react-native"]
