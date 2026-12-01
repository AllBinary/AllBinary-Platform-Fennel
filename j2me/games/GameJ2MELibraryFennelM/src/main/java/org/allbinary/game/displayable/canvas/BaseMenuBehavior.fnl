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
;; package org.allbinary.game.displayable.canvas
(var BaseMenuBehavior {})
(tset package.loaded "org.allbinary.game.displayable.canvas.BaseMenuBehavior" BaseMenuBehavior)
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
(var DisplayChangeEvent (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEvent"))
(var NullPaintable (java_lazy "org.allbinary.graphics.paint.NullPaintable"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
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
(set BaseMenuBehavior.__index BaseMenuBehavior)
(set BaseMenuBehavior.className "BaseMenuBehavior")
(set BaseMenuBehavior.javaClassName "org.allbinary.game.displayable.canvas.BaseMenuBehavior")
(fn BaseMenuBehavior._jinit [self]
  self)
(fn BaseMenuBehavior.new []
  (BaseMenuBehavior._jinit (setmetatable {} BaseMenuBehavior)))
(fn BaseMenuBehavior.getInstance []
  BaseMenuBehavior.instance_f)
(fn BaseMenuBehavior.onDisplayChangeEvent [self allBinaryGameCanvas displayChangeEvent] nil)
(fn BaseMenuBehavior.initSpecialPaint [self allBinaryGameCanvas]
  (allBinaryGameCanvas:setNonBotPaintableP (NullPaintable.getInstance))
  (values))
(fn BaseMenuBehavior.initMenu [self allBinaryGameCanvas] nil)
(fn BaseMenuBehavior.updateMenu [self allBinaryGameCanvas] nil)
(fn BaseMenuBehavior.popupMenu [self allBinaryGameCanvas] nil)
(fn BaseMenuBehavior.closeMenu [self allBinaryGameCanvas] nil)
(set BaseMenuBehavior.instance_f (BaseMenuBehavior.new))
BaseMenuBehavior

