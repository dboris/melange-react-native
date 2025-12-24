(** Share API - share content via system share dialog *)

type content

external content :
  ?message:string ->
  ?url:string ->
  ?title:string ->
  unit ->
  content = "" [@@mel.obj]

type options

external options :
  ?dialogTitle:string ->
  ?excludedActivityTypes:string array ->
  ?subject:string ->
  ?tintColor:Color.t ->
  unit ->
  options = "" [@@mel.obj]

type shareAction = {
  action: string;
  activityType: string option;
}

(** Open the share dialog *)
external share :
  content ->
  ?options:options ->
  unit ->
  shareAction Js.Promise.t = "share"
[@@mel.module "react-native"] [@@mel.scope "Share"]

(** Action type indicating the content was shared *)
external sharedAction : string = "sharedAction"
[@@mel.module "react-native"] [@@mel.scope "Share"]

(** Action type indicating the share dialog was dismissed *)
external dismissedAction : string = "dismissedAction"
[@@mel.module "react-native"] [@@mel.scope "Share"]
