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
(var HudGraphicsPosition {})
(tset package.loaded "org.allbinary.game.graphics.hud.HudGraphicsPosition" HudGraphicsPosition)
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
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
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
(set HudGraphicsPosition.__index HudGraphicsPosition)
(set HudGraphicsPosition.className "HudGraphicsPosition")
(set HudGraphicsPosition.javaClassName "org.allbinary.game.graphics.hud.HudGraphicsPosition")
(fn HudGraphicsPosition._init_fields [self]
  (if (= self.anchor nil)
    (do
      (set self.anchor 0)))
  (set self.point (. (PointFactory.getInstance) "ZERO_ZERO")))
(fn HudGraphicsPosition._jinit [self point anchor]
  (HudGraphicsPosition._init_fields self)
  (self:setAnchor anchor)
  (self:setPoint point)
  self)
(fn HudGraphicsPosition.new [...]
  (var self (setmetatable {} HudGraphicsPosition))
  (HudGraphicsPosition._jinit self ...)
  self)
(fn HudGraphicsPosition.getAnchor [self]
  self.anchor)
(fn HudGraphicsPosition.setAnchor [self anchor]
  (set self.anchor anchor))
(fn HudGraphicsPosition.getPoint [self]
  self.point)
(fn HudGraphicsPosition.setPoint [self point]
  (set self.point point))
(set HudGraphicsPosition.NULL_HUD_GRAPHICS_POSITION (HudGraphicsPosition.new (. (PointFactory.getInstance) "ZERO_ZERO") 9))
HudGraphicsPosition

