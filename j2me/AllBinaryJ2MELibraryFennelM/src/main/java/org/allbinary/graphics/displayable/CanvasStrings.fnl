;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.displayable
(var CanvasStrings {})
(tset package.loaded "org.allbinary.graphics.displayable.CanvasStrings" CanvasStrings)
(require "java.lang.String")
(fn java_lazy [name]
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set CanvasStrings.__index CanvasStrings)
(set CanvasStrings.className "CanvasStrings")
(set CanvasStrings.javaClassName "org.allbinary.graphics.displayable.CanvasStrings")
(fn CanvasStrings._init_fields [self]
  (set self.CONSTRUCTOR "MyCanvas::MyCanvas")
  (set self.PAUSE "MyCanvas::pause")
  (set self.UN_PAUSE "MyCanvas::unPause")
  (set self.SET_FULL_SCREEN_MODE "setFullScreenMode")
  (set self.SIZE_CHANGED "sizeChanged")
  (set self.SCALED_IMAGES "scaledImages")
  (set self.PAINT "paint")
  (set self.ON_DISPLAY_CHANGE_EVENT "onDisplayChangeEvent")
  (set self.UPDATE_MEASUREMENT "updateMeasurement")
  (set self.FD_WIDTH " font/display width: ")
  (set self.FD_HEIGHT " font/display height: ")
  (set self.EMPTY_CHILD_NAME_LIST (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (set self.ABOUT "About")
  (set self.OPTIONS "Options")
  (set self.FONT_ATLAS "/font.png")
  (set self.OBJ_MODEL "_obj")
  (set self.MD2_MODEL "_md2")
  (set self._PNG ".png"))
(fn CanvasStrings._jinit [self]
  (CanvasStrings._init_fields self)
  self)
(fn CanvasStrings.new []
  (CanvasStrings._jinit (setmetatable {} CanvasStrings)))
(fn CanvasStrings.getInstance []
  CanvasStrings.instance_f)
(set CanvasStrings.instance_f (CanvasStrings.new))
CanvasStrings

