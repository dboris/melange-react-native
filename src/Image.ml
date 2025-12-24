(** Image component - for displaying images *)

include NativeElement

type cache =
  [ `default
  | `reload
  | `forceCache
  | `onlyIfCached ]

type uriSource

external uriSource :
  uri:string ->
  ?bundle:string ->
  ?method_:string ->
  ?headers:string Js.Dict.t ->
  ?body:string ->
  ?cache:([ `default | `reload | `forceCache [@mel.as "force-cache"] | `onlyIfCached [@mel.as "only-if-cached"] ] [@mel.string]) ->
  ?scale:float ->
  ?width:float ->
  ?height:float ->
  unit ->
  uriSource = "" [@@mel.obj]

module Source = struct
  type t

  external fromUri : string -> t = "%identity"
  external fromUriSource : uriSource -> t = "%identity"
  external fromUriSources : uriSource array -> t = "%identity"
end

type resizeMethod = [ `auto | `resize | `scale ]

type referrerPolicy =
  [ `noReferrer
  | `noReferrerWhenDowngrade
  | `origin
  | `originWhenCrossOrigin
  | `sameOrigin
  | `strictOrigin
  | `strictOriginWhenCrossOrigin
  | `unsafeUrl ]

type crossOrigin = [ `anonymous | `useCredentials ]

(** Image load event *)
type imageLoadEventSource = {
  width: float;
  height: float;
  uri: string;
}

type imageLoadEventPayload = {
  source: imageLoadEventSource;
}

type imageLoadEvent = < nativeEvent: imageLoadEventPayload > Js.t

(** Error event *)
type errorEventPayload = {
  error: string;
}

type errorEvent = < nativeEvent: errorEventPayload > Js.t

(** Progress event *)
type progressEventPayload = {
  loaded: float;
  total: float;
}

type progressEvent = < nativeEvent: progressEventPayload > Js.t

external make :
  ?ref:NativeElement.ref ->
  source:Source.t ->
  ?accessibilityLabel:string ->
  ?accessible:bool ->
  ?alt:string ->
  ?blurRadius:float ->
  ?crossOrigin:([ `anonymous | `useCredentials [@mel.as "use-credentials"] ] [@mel.string]) ->
  ?defaultSource:Source.t ->
  ?fadeDuration:float ->
  ?height:float ->
  ?loadingIndicatorSource:Source.t array ->
  ?onError:(errorEvent -> unit) ->
  ?onLayout:(Event.layoutEvent -> unit) ->
  ?onLoad:(imageLoadEvent -> unit) ->
  ?onLoadEnd:(unit -> unit) ->
  ?onLoadStart:(unit -> unit) ->
  ?onPartialLoad:(unit -> unit) ->
  ?onProgress:(progressEvent -> unit) ->
  ?progressiveRenderingEnabled:bool ->
  ?referrerPolicy:([ `noReferrer [@mel.as "no-referrer"] | `noReferrerWhenDowngrade [@mel.as "no-referrer-when-downgrade"] | `origin | `originWhenCrossOrigin [@mel.as "origin-when-cross-origin"] | `sameOrigin [@mel.as "same-origin"] | `strictOrigin [@mel.as "strict-origin"] | `strictOriginWhenCrossOrigin [@mel.as "strict-origin-when-cross-origin"] | `unsafeUrl [@mel.as "unsafe-url"] ] [@mel.string]) ->
  ?resizeMethod:[ `auto | `resize | `scale ] ->
  ?resizeMode:[ `cover | `contain | `stretch | `repeat | `center ] ->
  ?resizeMultiplier:float ->
  ?srcSet:string ->
  ?style:Style.t ->
  ?testID:string ->
  ?tintColor:Color.t ->
  ?width:float ->
  unit ->
  React.element = "Image"
[@@react.component] [@@mel.module "react-native"]

(** Static methods *)

type sizeError

external getSize :
  uri:string ->
  success:(width:float -> height:float -> unit) ->
  ?failure:(sizeError -> unit) ->
  unit ->
  unit = "getSize"
[@@mel.module "react-native"] [@@mel.scope "Image"]

type requestId

external prefetch : uri:string -> requestId = "prefetch"
[@@mel.module "react-native"] [@@mel.scope "Image"]

external abortPrefetch : requestId -> unit = "abortPrefetch"
[@@mel.module "react-native"] [@@mel.scope "Image"]

external queryCache : uris:string array -> unit = "queryCache"
[@@mel.module "react-native"] [@@mel.scope "Image"]

type asset = {
  uri: string;
  width: float;
  height: float;
}

external resolveAssetSource : Source.t -> asset = "resolveAssetSource"
[@@mel.module "react-native"] [@@mel.scope "Image"]
