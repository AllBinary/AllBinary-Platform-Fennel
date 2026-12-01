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
(var FullScreenPaintableFactory {})
(tset package.loaded "org.allbinary.graphics.displayable.screen.FullScreenPaintableFactory" FullScreenPaintableFactory)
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
(var FullScreenPaintable (java_lazy "org.allbinary.game.paint.FullScreenPaintable"))
(var Paintable (java_lazy "org.allbinary.graphics.paint.Paintable"))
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
(set FullScreenPaintableFactory.__index FullScreenPaintableFactory)
(set FullScreenPaintableFactory.className "FullScreenPaintableFactory")
(set FullScreenPaintableFactory.javaClassName "org.allbinary.graphics.displayable.screen.FullScreenPaintableFactory")
(fn FullScreenPaintableFactory._init_fields [self]
  (set self.paintable (FullScreenPaintable.getInstance)))
(fn FullScreenPaintableFactory._jinit [self]
  (FullScreenPaintableFactory._init_fields self)
  self)
(fn FullScreenPaintableFactory.new []
  (FullScreenPaintableFactory._jinit (setmetatable {} FullScreenPaintableFactory)))
(fn FullScreenPaintableFactory.getInstance []
  FullScreenPaintableFactory.instance_f)
(set FullScreenPaintableFactory.instance_f (FullScreenPaintableFactory.new))
FullScreenPaintableFactory

