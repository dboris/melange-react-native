(** Style module for React Native - Complete bindings *)

type t

(** Combine multiple styles into one *)
external array : t array -> t = "%identity"

(** Combine multiple optional styles into one *)
external arrayOption : t option array -> t = "%identity"

(** Combine a list of styles (works because OCaml lists compile to JS arrays) *)
external list : t list -> t = "%identity"

(** Escape hatch for unsupported style properties *)
external unsafeStyle : 'a Js.t -> t = "%identity"

(** Add additional properties to an existing style - use Object.assign *)
let unsafeAddStyle (style : t) (extra : 'a Js.t) : t =
  Obj.magic (Js.Obj.assign (Obj.magic style) extra)

(** Size type for dimensions - can be points, dp, or percentages *)
type size = string

(** Points (for fonts, etc) *)
external pt : float -> size = "%identity"

(** Density-independent pixels *)
external dp : float -> size = "%identity"

(** Percentage value *)
let pct num = Js.Float.toString num ^ "%"

(** Margin type - same as size but also accepts "auto" *)
type margin = size

let auto = "auto" [@@mel.inline]

(** Offset for shadows *)
type offset = { height: float; width: float }

external offset : height:float -> width:float -> offset = "" [@@mel.obj]

(** Angle type for rotations *)
type angle = string

let deg num = Js.Float.toString num ^ "deg"
let rad num = Js.Float.toString num ^ "rad"

(** Transform type *)
type transform

external perspective : perspective:float -> transform = "" [@@mel.obj]
external rotate : rotate:angle -> transform = "" [@@mel.obj]
external rotateX : rotateX:angle -> transform = "" [@@mel.obj]
external rotateY : rotateY:angle -> transform = "" [@@mel.obj]
external rotateZ : rotateZ:angle -> transform = "" [@@mel.obj]
external scale : scale:float -> transform = "" [@@mel.obj]
external scaleX : scaleX:float -> transform = "" [@@mel.obj]
external scaleY : scaleY:float -> transform = "" [@@mel.obj]
external translateX : translateX:size -> transform = "" [@@mel.obj]
external translateY : translateY:size -> transform = "" [@@mel.obj]
external skewX : skewX:angle -> transform = "" [@@mel.obj]
external skewY : skewY:angle -> transform = "" [@@mel.obj]
external unsafeTransform : < .. > -> transform = "%identity"

(** Transform origin types - these are typically used as string values *)
type transformOriginX = string
type transformOriginY = string

let transformOriginLeft = "0%"
let transformOriginRight = "100%"
let transformOriginCenterX = "50%"

let transformOriginTop = "0%"
let transformOriginBottom = "100%"
let transformOriginCenterY = "50%"

type transformOrigin = transformOriginX * transformOriginY * float

(** Box shadow record type (for boxShadow array) *)
type boxShadowRecord = {
  offsetX: float;
  offsetY: float;
  color: Color.t option;
  blurRadius: float option;
  spreadDistance: float option;
  inset: bool option;
}

(** Drop shadow for filter *)
type dropShadow = {
  offsetX: float;
  offsetY: float;
  standardDeviation: float option;
  color: Color.t option;
}

(** Filter type *)
type filter

external brightness : brightness:float -> filter = "" [@@mel.obj]
external blur : blur:float -> filter = "" [@@mel.obj]
external contrast : contrast:float -> filter = "" [@@mel.obj]
external grayscale : grayscale:float -> filter = "" [@@mel.obj]
external hueRotate : hueRotate:float -> filter = "" [@@mel.obj]
external invert : invert:float -> filter = "" [@@mel.obj]
external filterOpacity : opacity:float -> filter = "" [@@mel.obj]
external saturate : saturate:float -> filter = "" [@@mel.obj]
external sepia : sepia:float -> filter = "" [@@mel.obj]
external dropShadowFilter : dropShadow:dropShadow -> filter = "" [@@mel.obj]
external unsafeFilter : < .. > -> filter = "%identity"

(** Style property types - Note: these type aliases are for documentation only.
    The actual string conversion happens via [@mel.as] in the external functions. *)
type resizeMode = [ `cover | `contain | `stretch | `repeat | `center ]
type fontStyle = [ `normal | `italic ]
type textAlign = [ `auto | `left | `right | `center | `justify ]
type textAlignVertical = [ `auto | `top | `bottom | `center ]
type textDecorationStyle = [ `solid | `double | `dotted | `dashed ]
type textTransform = [ `none | `uppercase | `lowercase | `capitalize ]
type writingDirection = [ `auto | `ltr | `rtl ]
type backfaceVisibility = [ `visible | `hidden ]
type borderStyle = [ `solid | `dotted | `dashed ]
type display = [ `none | `flex | `contents ]
type overflow = [ `visible | `hidden | `scroll ]
type flexWrap = [ `wrap | `nowrap ]
type position = [ `absolute | `relative | `static ]
type objectFit = [ `cover | `contain | `fill | `scaleDown ]
type verticalAlign = [ `auto | `top | `bottom | `middle ]
type borderCurve = [ `circular | `continuous ]
type cursor = [ `auto | `pointer ]
type outlineStyle = [ `solid | `dotted | `dashed ]
type isolation = [ `auto | `isolate ]
type boxSizing = [ `borderBox | `contentBox ]

(** Object fit values - use these with objectFit parameter *)
let objectFitCover = "cover"
let objectFitContain = "contain"
let objectFitFill = "fill"
let objectFitScaleDown = "scale-down"

(** Box sizing values - use these with boxSizing parameter *)
let boxSizingBorderBox = "border-box"
let boxSizingContentBox = "content-box"

(** Blend mode values - use these with mixBlendMode parameter *)
let blendModeNormal = "normal"
let blendModeMultiply = "multiply"
let blendModeScreen = "screen"
let blendModeOverlay = "overlay"
let blendModeDarken = "darken"
let blendModeLighten = "lighten"
let blendModeColorDodge = "color-dodge"
let blendModeColorBurn = "color-burn"
let blendModeHardLight = "hard-light"
let blendModeSoftLight = "soft-light"
let blendModeDifference = "difference"
let blendModeExclusion = "exclusion"
let blendModeHue = "hue"
let blendModeSaturation = "saturation"
let blendModeColor = "color"
let blendModeLuminosity = "luminosity"

(** Font variant values - use these with fontVariant parameter *)
let fontVariantSmallCaps = "small-caps"
let fontVariantOldstyleNums = "oldstyle-nums"
let fontVariantLiningNums = "lining-nums"
let fontVariantTabularNums = "tabular-nums"
let fontVariantProportionalNums = "proportional-nums"

(** Create a style with all possible properties.
    This is the complete style that accepts any style property. *)
external style :
  (* Image Style Props *)
  ?resizeMode:[ `cover | `contain | `stretch | `repeat | `center ] ->
  ?overlayColor:Color.t ->
  ?tintColor:Color.t ->
  ?objectFit:[ `cover | `contain | `fill | `scaleDown [@mel.as "scale-down"] ] ->
  (* Text Style Props *)
  ?color:Color.t ->
  ?fontFamily:string ->
  ?fontSize:float ->
  ?fontStyle:[ `normal | `italic ] ->
  ?fontWeight:[ `normal | `bold | `_100 [@mel.as "100"] | `_200 [@mel.as "200"] | `_300 [@mel.as "300"] | `_400 [@mel.as "400"] | `_500 [@mel.as "500"] | `_600 [@mel.as "600"] | `_700 [@mel.as "700"] | `_800 [@mel.as "800"] | `_900 [@mel.as "900"] ] ->
  ?fontVariant:string array ->
  ?includeFontPadding:bool ->
  ?letterSpacing:float ->
  ?lineHeight:float ->
  ?textAlign:[ `auto | `left | `right | `center | `justify ] ->
  ?textAlignVertical:[ `auto | `top | `bottom | `center ] ->
  ?textDecorationColor:Color.t ->
  ?textDecorationLine:[ `none | `underline | `lineThrough [@mel.as "line-through"] | `underlineLineThrough [@mel.as "underline line-through"] ] ->
  ?textDecorationStyle:[ `solid | `double | `dotted | `dashed ] ->
  ?textShadowColor:Color.t ->
  ?textShadowOffset:offset ->
  ?textShadowRadius:float ->
  ?textTransform:[ `none | `uppercase | `lowercase | `capitalize ] ->
  ?writingDirection:[ `auto | `ltr | `rtl ] ->
  ?verticalAlign:[ `auto | `top | `bottom | `middle ] ->
  (* View Style Props *)
  ?backfaceVisibility:[ `visible | `hidden ] ->
  ?backgroundColor:Color.t ->
  ?borderBlockColor:Color.t ->
  ?borderBlockEndColor:Color.t ->
  ?borderBlockStartColor:Color.t ->
  ?borderBottomColor:Color.t ->
  ?borderBottomEndRadius:float ->
  ?borderBottomLeftRadius:float ->
  ?borderBottomRightRadius:float ->
  ?borderBottomStartRadius:float ->
  ?borderBottomWidth:float ->
  ?borderColor:Color.t ->
  ?borderCurve:[ `circular | `continuous ] ->
  ?borderEndColor:Color.t ->
  ?borderEndEndRadius:float ->
  ?borderEndStartRadius:float ->
  ?borderEndWidth:float ->
  ?borderLeftColor:Color.t ->
  ?borderLeftWidth:float ->
  ?borderRadius:float ->
  ?borderRightColor:Color.t ->
  ?borderRightWidth:float ->
  ?borderStartColor:Color.t ->
  ?borderStartEndRadius:float ->
  ?borderStartStartRadius:float ->
  ?borderStartWidth:float ->
  ?borderStyle:[ `solid | `dotted | `dashed ] ->
  ?borderTopColor:Color.t ->
  ?borderTopEndRadius:float ->
  ?borderTopLeftRadius:float ->
  ?borderTopRightRadius:float ->
  ?borderTopStartRadius:float ->
  ?borderTopWidth:float ->
  ?borderWidth:float ->
  ?elevation:float ->
  ?opacity:float ->
  (* Filter and blend *)
  ?filter:filter array ->
  ?mixBlendMode:[ `normal | `multiply | `screen | `overlay | `darken | `lighten
    | `colorDodge [@mel.as "color-dodge"] | `colorBurn [@mel.as "color-burn"]
    | `hardLight [@mel.as "hard-light"] | `softLight [@mel.as "soft-light"]
    | `difference | `exclusion | `hue | `saturation | `color | `luminosity ] ->
  ?isolation:[ `auto | `isolate ] ->
  (* Outline *)
  ?outlineColor:Color.t ->
  ?outlineOffset:float ->
  ?outlineStyle:[ `solid | `dotted | `dashed ] ->
  ?outlineWidth:float ->
  (* Cursor (iOS 17+) *)
  ?cursor:[ `auto | `pointer ] ->
  (* Transform Props *)
  ?transform:transform array ->
  (* Shadow Props - legacy iOS, use boxShadow for web *)
  ?shadowColor:Color.t ->
  ?shadowOffset:offset ->
  ?shadowOpacity:float ->
  ?shadowRadius:float ->
  (* Web Shadow Props - accepts string or boxShadowRecord array *)
  ?boxShadow:string ->
  (* Layout Style Props *)
  ?alignContent:[ `flexStart [@mel.as "flex-start"] | `flexEnd [@mel.as "flex-end"] | `center | `stretch | `spaceAround [@mel.as "space-around"] | `spaceBetween [@mel.as "space-between"] | `spaceEvenly [@mel.as "space-evenly"] ] ->
  ?alignItems:[ `flexStart [@mel.as "flex-start"] | `flexEnd [@mel.as "flex-end"] | `center | `stretch | `baseline ] ->
  ?alignSelf:[ `auto | `flexStart [@mel.as "flex-start"] | `flexEnd [@mel.as "flex-end"] | `center | `stretch | `baseline ] ->
  ?aspectRatio:float ->
  ?bottom:size ->
  ?boxSizing:[ `borderBox [@mel.as "border-box"] | `contentBox [@mel.as "content-box"] ] ->
  ?columnGap:size ->
  ?direction:[ `inherit_ [@mel.as "inherit"] | `ltr | `rtl ] ->
  ?display:[ `none | `flex | `contents ] ->
  ?_end:size ->
  ?flex:float ->
  ?flexBasis:margin ->
  ?flexDirection:[ `row | `rowReverse [@mel.as "row-reverse"] | `column | `columnReverse [@mel.as "column-reverse"] ] ->
  ?flexGrow:float ->
  ?flexShrink:float ->
  ?flexWrap:[ `wrap | `nowrap ] ->
  ?gap:size ->
  ?height:size ->
  ?justifyContent:[ `flexStart [@mel.as "flex-start"] | `flexEnd [@mel.as "flex-end"] | `center | `spaceAround [@mel.as "space-around"] | `spaceBetween [@mel.as "space-between"] | `spaceEvenly [@mel.as "space-evenly"] ] ->
  ?left:size ->
  ?margin:margin ->
  ?marginBlock:size ->
  ?marginBlockEnd:size ->
  ?marginBlockStart:size ->
  ?marginBottom:margin ->
  ?marginEnd:margin ->
  ?marginHorizontal:margin ->
  ?marginInline:size ->
  ?marginInlineEnd:size ->
  ?marginInlineStart:size ->
  ?marginLeft:margin ->
  ?marginRight:margin ->
  ?marginStart:margin ->
  ?marginTop:margin ->
  ?marginVertical:margin ->
  ?maxHeight:size ->
  ?maxWidth:size ->
  ?minHeight:size ->
  ?minWidth:size ->
  ?overflow:[ `visible | `hidden | `scroll ] ->
  ?padding:size ->
  ?paddingBlock:size ->
  ?paddingBlockEnd:size ->
  ?paddingBlockStart:size ->
  ?paddingBottom:size ->
  ?paddingEnd:size ->
  ?paddingHorizontal:size ->
  ?paddingInline:size ->
  ?paddingInlineEnd:size ->
  ?paddingInlineStart:size ->
  ?paddingLeft:size ->
  ?paddingRight:size ->
  ?paddingStart:size ->
  ?paddingTop:size ->
  ?paddingVertical:size ->
  ?position:[ `absolute | `relative | `static ] ->
  ?right:size ->
  ?rowGap:size ->
  ?start:size ->
  ?top:size ->
  ?width:size ->
  ?zIndex:int ->
  unit ->
  t = "" [@@mel.obj]

(** Create a view-specific style *)
external viewStyle :
  ?backfaceVisibility:[ `visible | `hidden ] ->
  ?backgroundColor:Color.t ->
  ?borderBlockColor:Color.t ->
  ?borderBlockEndColor:Color.t ->
  ?borderBlockStartColor:Color.t ->
  ?borderBottomColor:Color.t ->
  ?borderBottomEndRadius:float ->
  ?borderBottomLeftRadius:float ->
  ?borderBottomRightRadius:float ->
  ?borderBottomStartRadius:float ->
  ?borderBottomWidth:float ->
  ?borderColor:Color.t ->
  ?borderCurve:[ `circular | `continuous ] ->
  ?borderEndColor:Color.t ->
  ?borderEndEndRadius:float ->
  ?borderEndStartRadius:float ->
  ?borderEndWidth:float ->
  ?borderLeftColor:Color.t ->
  ?borderLeftWidth:float ->
  ?borderRadius:float ->
  ?borderRightColor:Color.t ->
  ?borderRightWidth:float ->
  ?borderStartColor:Color.t ->
  ?borderStartEndRadius:float ->
  ?borderStartStartRadius:float ->
  ?borderStartWidth:float ->
  ?borderStyle:[ `solid | `dotted | `dashed ] ->
  ?borderTopColor:Color.t ->
  ?borderTopEndRadius:float ->
  ?borderTopLeftRadius:float ->
  ?borderTopRightRadius:float ->
  ?borderTopStartRadius:float ->
  ?borderTopWidth:float ->
  ?borderWidth:float ->
  ?elevation:float ->
  ?opacity:float ->
  (* Filter and blend *)
  ?filter:filter array ->
  ?mixBlendMode:[ `normal | `multiply | `screen | `overlay | `darken | `lighten
    | `colorDodge [@mel.as "color-dodge"] | `colorBurn [@mel.as "color-burn"]
    | `hardLight [@mel.as "hard-light"] | `softLight [@mel.as "soft-light"]
    | `difference | `exclusion | `hue | `saturation | `color | `luminosity ] ->
  ?isolation:[ `auto | `isolate ] ->
  (* Outline *)
  ?outlineColor:Color.t ->
  ?outlineOffset:float ->
  ?outlineStyle:[ `solid | `dotted | `dashed ] ->
  ?outlineWidth:float ->
  (* Cursor (iOS 17+) *)
  ?cursor:[ `auto | `pointer ] ->
  ?transform:transform array ->
  (* Shadow Props - legacy iOS, use boxShadow for web *)
  ?shadowColor:Color.t ->
  ?shadowOffset:offset ->
  ?shadowOpacity:float ->
  ?shadowRadius:float ->
  (* Web Shadow Props *)
  ?boxShadow:string ->
  ?alignContent:[ `flexStart [@mel.as "flex-start"] | `flexEnd [@mel.as "flex-end"] | `center | `stretch | `spaceAround [@mel.as "space-around"] | `spaceBetween [@mel.as "space-between"] | `spaceEvenly [@mel.as "space-evenly"] ] ->
  ?alignItems:[ `flexStart [@mel.as "flex-start"] | `flexEnd [@mel.as "flex-end"] | `center | `stretch | `baseline ] ->
  ?alignSelf:[ `auto | `flexStart [@mel.as "flex-start"] | `flexEnd [@mel.as "flex-end"] | `center | `stretch | `baseline ] ->
  ?aspectRatio:float ->
  ?bottom:size ->
  ?boxSizing:[ `borderBox [@mel.as "border-box"] | `contentBox [@mel.as "content-box"] ] ->
  ?columnGap:size ->
  ?direction:[ `inherit_ [@mel.as "inherit"] | `ltr | `rtl ] ->
  ?display:[ `none | `flex | `contents ] ->
  ?_end:size ->
  ?flex:float ->
  ?flexBasis:margin ->
  ?flexDirection:[ `row | `rowReverse [@mel.as "row-reverse"] | `column | `columnReverse [@mel.as "column-reverse"] ] ->
  ?flexGrow:float ->
  ?flexShrink:float ->
  ?flexWrap:[ `wrap | `nowrap ] ->
  ?gap:size ->
  ?height:size ->
  ?justifyContent:[ `flexStart [@mel.as "flex-start"] | `flexEnd [@mel.as "flex-end"] | `center | `spaceAround [@mel.as "space-around"] | `spaceBetween [@mel.as "space-between"] | `spaceEvenly [@mel.as "space-evenly"] ] ->
  ?left:size ->
  ?margin:margin ->
  ?marginBlock:size ->
  ?marginBlockEnd:size ->
  ?marginBlockStart:size ->
  ?marginBottom:margin ->
  ?marginEnd:margin ->
  ?marginHorizontal:margin ->
  ?marginInline:size ->
  ?marginInlineEnd:size ->
  ?marginInlineStart:size ->
  ?marginLeft:margin ->
  ?marginRight:margin ->
  ?marginStart:margin ->
  ?marginTop:margin ->
  ?marginVertical:margin ->
  ?maxHeight:size ->
  ?maxWidth:size ->
  ?minHeight:size ->
  ?minWidth:size ->
  ?overflow:[ `visible | `hidden | `scroll ] ->
  ?padding:size ->
  ?paddingBlock:size ->
  ?paddingBlockEnd:size ->
  ?paddingBlockStart:size ->
  ?paddingBottom:size ->
  ?paddingEnd:size ->
  ?paddingHorizontal:size ->
  ?paddingInline:size ->
  ?paddingInlineEnd:size ->
  ?paddingInlineStart:size ->
  ?paddingLeft:size ->
  ?paddingRight:size ->
  ?paddingStart:size ->
  ?paddingTop:size ->
  ?paddingVertical:size ->
  ?position:[ `absolute | `relative | `static ] ->
  ?right:size ->
  ?rowGap:size ->
  ?start:size ->
  ?top:size ->
  ?width:size ->
  ?zIndex:int ->
  unit ->
  t = "" [@@mel.obj]

(** Create a text-specific style *)
external textStyle :
  ?color:Color.t ->
  ?fontFamily:string ->
  ?fontSize:float ->
  ?fontStyle:[ `normal | `italic ] ->
  ?fontWeight:[ `normal | `bold | `_100 [@mel.as "100"] | `_200 [@mel.as "200"] | `_300 [@mel.as "300"] | `_400 [@mel.as "400"] | `_500 [@mel.as "500"] | `_600 [@mel.as "600"] | `_700 [@mel.as "700"] | `_800 [@mel.as "800"] | `_900 [@mel.as "900"] ] ->
  ?fontVariant:string array ->
  ?includeFontPadding:bool ->
  ?letterSpacing:float ->
  ?lineHeight:float ->
  ?textAlign:[ `auto | `left | `right | `center | `justify ] ->
  ?textAlignVertical:[ `auto | `top | `bottom | `center ] ->
  ?textDecorationColor:Color.t ->
  ?textDecorationLine:[ `none | `underline | `lineThrough [@mel.as "line-through"] | `underlineLineThrough [@mel.as "underline line-through"] ] ->
  ?textDecorationStyle:[ `solid | `double | `dotted | `dashed ] ->
  ?textShadowColor:Color.t ->
  ?textShadowOffset:offset ->
  ?textShadowRadius:float ->
  ?textTransform:[ `none | `uppercase | `lowercase | `capitalize ] ->
  ?writingDirection:[ `auto | `ltr | `rtl ] ->
  ?verticalAlign:[ `auto | `top | `bottom | `middle ] ->
  (* Also include layout props for Text *)
  ?alignSelf:[ `auto | `flexStart [@mel.as "flex-start"] | `flexEnd [@mel.as "flex-end"] | `center | `stretch | `baseline ] ->
  ?bottom:size ->
  ?_end:size ->
  ?flex:float ->
  ?flexBasis:margin ->
  ?flexGrow:float ->
  ?flexShrink:float ->
  ?height:size ->
  ?left:size ->
  ?margin:margin ->
  ?marginBlock:size ->
  ?marginBlockEnd:size ->
  ?marginBlockStart:size ->
  ?marginBottom:margin ->
  ?marginEnd:margin ->
  ?marginHorizontal:margin ->
  ?marginInline:size ->
  ?marginInlineEnd:size ->
  ?marginInlineStart:size ->
  ?marginLeft:margin ->
  ?marginRight:margin ->
  ?marginStart:margin ->
  ?marginTop:margin ->
  ?marginVertical:margin ->
  ?maxHeight:size ->
  ?maxWidth:size ->
  ?minHeight:size ->
  ?minWidth:size ->
  ?padding:size ->
  ?paddingBlock:size ->
  ?paddingBlockEnd:size ->
  ?paddingBlockStart:size ->
  ?paddingBottom:size ->
  ?paddingEnd:size ->
  ?paddingHorizontal:size ->
  ?paddingInline:size ->
  ?paddingInlineEnd:size ->
  ?paddingInlineStart:size ->
  ?paddingLeft:size ->
  ?paddingRight:size ->
  ?paddingStart:size ->
  ?paddingTop:size ->
  ?paddingVertical:size ->
  ?position:[ `absolute | `relative | `static ] ->
  ?right:size ->
  ?start:size ->
  ?top:size ->
  ?width:size ->
  unit ->
  t = "" [@@mel.obj]

(** Create an image-specific style *)
external imageStyle :
  ?resizeMode:[ `cover | `contain | `stretch | `repeat | `center ] ->
  ?overlayColor:Color.t ->
  ?tintColor:Color.t ->
  ?objectFit:[ `cover | `contain | `fill | `scaleDown [@mel.as "scale-down"] ] ->
  (* Include view props *)
  ?backfaceVisibility:[ `visible | `hidden ] ->
  ?backgroundColor:Color.t ->
  ?borderBottomLeftRadius:float ->
  ?borderBottomRightRadius:float ->
  ?borderColor:Color.t ->
  ?borderRadius:float ->
  ?borderTopLeftRadius:float ->
  ?borderTopRightRadius:float ->
  ?borderWidth:float ->
  ?opacity:float ->
  ?overflow:[ `visible | `hidden ] ->
  (* Layout *)
  ?alignSelf:[ `auto | `flexStart [@mel.as "flex-start"] | `flexEnd [@mel.as "flex-end"] | `center | `stretch | `baseline ] ->
  ?aspectRatio:float ->
  ?bottom:size ->
  ?flex:float ->
  ?flexBasis:margin ->
  ?flexGrow:float ->
  ?flexShrink:float ->
  ?height:size ->
  ?left:size ->
  ?margin:margin ->
  ?marginBottom:margin ->
  ?marginEnd:margin ->
  ?marginHorizontal:margin ->
  ?marginLeft:margin ->
  ?marginRight:margin ->
  ?marginStart:margin ->
  ?marginTop:margin ->
  ?marginVertical:margin ->
  ?maxHeight:size ->
  ?maxWidth:size ->
  ?minHeight:size ->
  ?minWidth:size ->
  ?position:[ `absolute | `relative ] ->
  ?right:size ->
  ?top:size ->
  ?width:size ->
  ?zIndex:int ->
  unit ->
  t = "" [@@mel.obj]

(** Empty style *)
let empty : t = Obj.magic (Js.Obj.empty ())
