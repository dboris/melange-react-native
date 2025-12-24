(** Web-specific types for react-native-web *)

(** Link target type - use target* string constants *)
type target = string

let targetBlank = "_blank"
let targetSelf = "_self"
let targetParent = "_parent"
let targetTop = "_top"

(** Link rel attribute type - use rel* string constants *)
type rel = string

let relExternal = "external"
let relAlternate = "alternate"
let relAuthor = "author"
let relBookmark = "bookmark"
let relHelp = "help"
let relLicense = "license"
let relNext = "next"
let relNofollow = "nofollow"
let relNoopener = "noopener"
let relNoreferrer = "noreferrer"
let relOpener = "opener"
let relPrev = "prev"
let relSearch = "search"
let relTag = "tag"
let relUgc = "ugc"

(** href attributes for web links *)
type hrefAttrs

external hrefAttrs :
  ?download:string ->
  ?rel:rel ->
  ?target:target ->
  unit ->
  hrefAttrs = "" [@@mel.obj]
