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
;; package org.allbinary.game.collision
(var CollisionHelper {})
(tset package.loaded "org.allbinary.game.collision.CollisionHelper" CollisionHelper)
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
(var CollidableCompositeLayer (java_lazy "org.allbinary.game.layer.CollidableCompositeLayer"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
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
(set CollisionHelper.__index CollisionHelper)
(set CollisionHelper.className "CollisionHelper")
(set CollisionHelper.javaClassName "org.allbinary.game.collision.CollisionHelper")
(fn CollisionHelper._init_fields [self]
  (if (= self.sourceLayerInterface nil)
    (do
      (set self.sourceLayerInterface nil))))
(fn CollisionHelper._jinit [self sourceLayerInterface]
  (CollisionHelper._init_fields self)
  (set self.sourceLayerInterface sourceLayerInterface)
  self)
(fn CollisionHelper.new [...]
  (var self (setmetatable {} CollisionHelper))
  (CollisionHelper._jinit self ...)
  self)
(fn CollisionHelper.isCollidable [self layerInterface]
  true)
(fn CollisionHelper.getOwnerLayerInterface [self]
  self.sourceLayerInterface)
(fn CollisionHelper.setOwnerLayerInterface [self sourceLayerInterface]
  (set self.sourceLayerInterface sourceLayerInterface))
CollisionHelper

