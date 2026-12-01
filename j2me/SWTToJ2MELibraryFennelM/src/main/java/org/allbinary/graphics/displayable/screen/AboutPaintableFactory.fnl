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
;; package org.allbinary.graphics.displayable.screen
(var AboutPaintableFactory {})
(tset package.loaded "org.allbinary.graphics.displayable.screen.AboutPaintableFactory" AboutPaintableFactory)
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
(var AboutPaintable (java_lazy "org.allbinary.game.paint.AboutPaintable"))
(var NullPaintable (java_lazy "org.allbinary.graphics.paint.NullPaintable"))
(var Paintable (java_lazy "org.allbinary.graphics.paint.Paintable"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set AboutPaintableFactory.__index AboutPaintableFactory)
(set AboutPaintableFactory.className "AboutPaintableFactory")
(set AboutPaintableFactory.javaClassName "org.allbinary.graphics.displayable.screen.AboutPaintableFactory")
(fn AboutPaintableFactory._init_fields [self]
  (set self.paintableArray [(NullPaintable.getInstance)]))
(fn AboutPaintableFactory.getInstance []
  AboutPaintableFactory.instance_f)
(fn AboutPaintableFactory._jinit [self]
  (AboutPaintableFactory._init_fields self)
  (var INFO ["Built with the" "AllBinary Platform" (. (StringUtil.getInstance) "EMPTY_STRING") "Comments or Questions:" "support@allbinary.com"])
  (var DEVELOPERS ["Developed By:" "Travis Berthelot"])
  (set self.paintableArray (: (AboutPaintable.getInstance INFO DEVELOPERS) "getPaintableArrayInstance"))
  self)
(fn AboutPaintableFactory.new [...]
  (var self (setmetatable {} AboutPaintableFactory))
  (AboutPaintableFactory._jinit self ...)
  self)
(set AboutPaintableFactory.instance_f (AboutPaintableFactory.new))
AboutPaintableFactory

