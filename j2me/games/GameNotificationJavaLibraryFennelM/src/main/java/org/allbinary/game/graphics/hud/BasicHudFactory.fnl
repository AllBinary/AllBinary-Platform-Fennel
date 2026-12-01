;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.game.graphics.hud
(var BasicHudFactory {})
(tset package.loaded "org.allbinary.game.graphics.hud.BasicHudFactory" BasicHudFactory)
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
(set BasicHudFactory.__index BasicHudFactory)
(set BasicHudFactory.className "BasicHudFactory")
(set BasicHudFactory.javaClassName "org.allbinary.game.graphics.hud.BasicHudFactory")
(fn BasicHudFactory._init_fields [self]
  (set self.DIRECTION_EXCEPTION "Only Horizontal Direction is Allowed Currently")
  (set self.VERTICAL 0)
  (set self.HORIZONTAL 1)
  (set self.BOTTOMLEFT 0)
  (set self.BOTTOMRIGHT 1)
  (set self.TOPLEFT 2)
  (set self.TOPRIGHT 3)
  (set self.BOTTOMCENTER 4)
  (set self.TOPCENTER 5)
  (set self.ABSOLUTE 6))
(fn BasicHudFactory.getInstance []
  BasicHudFactory.instance_f)
(fn BasicHudFactory._jinit [self]
  (BasicHudFactory._init_fields self)
  self)
(fn BasicHudFactory.new [...]
  (var self (setmetatable {} BasicHudFactory))
  (BasicHudFactory._jinit self ...)
  self)
(set BasicHudFactory.instance_f (BasicHudFactory.new))
BasicHudFactory

