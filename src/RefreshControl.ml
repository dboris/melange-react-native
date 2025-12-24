(** RefreshControl component - pull to refresh functionality *)

external make :
  refreshing:bool ->
  ?onRefresh:(unit -> unit) ->
  ?colors:Color.t array ->
  ?enabled:bool ->
  ?progressBackgroundColor:Color.t ->
  ?progressViewOffset:float ->
  ?size:[ `default | `large ] ->
  ?tintColor:Color.t ->
  ?title:string ->
  ?titleColor:Color.t ->
  unit ->
  React.element = "RefreshControl"
[@@react.component] [@@mel.module "react-native"]
