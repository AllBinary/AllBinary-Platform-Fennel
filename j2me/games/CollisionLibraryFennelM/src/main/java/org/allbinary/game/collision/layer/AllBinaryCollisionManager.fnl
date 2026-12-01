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
;; package org.allbinary.game.collision.layer
(var AllBinaryCollisionManager {})
(tset package.loaded "org.allbinary.game.collision.layer.AllBinaryCollisionManager" AllBinaryCollisionManager)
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
(var CollidableBaseBehavior (java_lazy "org.allbinary.game.collision.CollidableBaseBehavior"))
(var CollidableInterfaceCompositeInterface (java_lazy "org.allbinary.game.collision.CollidableInterfaceCompositeInterface"))
(var CollidableCompositeLayer (java_lazy "org.allbinary.game.layer.CollidableCompositeLayer"))
(var LayerManager (java_lazy "org.allbinary.layer.LayerManager"))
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
(set AllBinaryCollisionManager.__index AllBinaryCollisionManager)
(set AllBinaryCollisionManager.className "AllBinaryCollisionManager")
(set AllBinaryCollisionManager.javaClassName "org.allbinary.game.collision.layer.AllBinaryCollisionManager")
(fn AllBinaryCollisionManager._jinit [self]
  self)
(fn AllBinaryCollisionManager.new [...]
  (var self (setmetatable {} AllBinaryCollisionManager))
  (AllBinaryCollisionManager._jinit self ...)
  self)
(fn AllBinaryCollisionManager.getInstance []
  AllBinaryCollisionManager.allBinaryCollisionManager)
(fn AllBinaryCollisionManager.process [self layerManager collidableInterfaceCompositeInterface startIndex]
  (var size (layerManager:getSize))
  (for [index (+ startIndex 1) (- size 1)]
    (var collidableInterfaceCompositeInterface2 (layerManager:getLayerAt index))
    (self:collide layerManager collidableInterfaceCompositeInterface collidableInterfaceCompositeInterface2)))
(fn AllBinaryCollisionManager.collide [self layerManager collidableInterfaceCompositeInterface collidableInterfaceCompositeInterface2]
  (var collidableBase2 (collidableInterfaceCompositeInterface2:getCollidableInferface))
  (var collidableBase (collidableInterfaceCompositeInterface:getCollidableInferface))
  (if (collidableBase2:isCollidable collidableInterfaceCompositeInterface)
    (do
      (if (collidableBase:isCollisionInterface collidableInterfaceCompositeInterface collidableInterfaceCompositeInterface2)
        (do
          (collidableBase:collideInterface collidableInterfaceCompositeInterface collidableInterfaceCompositeInterface2)
          (collidableBase2:collideInterface collidableInterfaceCompositeInterface collidableInterfaceCompositeInterface))))))
(set AllBinaryCollisionManager.allBinaryCollisionManager (AllBinaryCollisionManager.new))
AllBinaryCollisionManager

