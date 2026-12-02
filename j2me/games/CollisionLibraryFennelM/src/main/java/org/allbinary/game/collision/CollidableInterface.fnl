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
(var CollidableInterface {})
(tset package.loaded "org.allbinary.game.collision.CollidableInterface" CollidableInterface)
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
(var NamedInterface (require "org.allbinary.layer.NamedInterface"))
(var CollisionType (java_lazy "org.allbinary.game.collision.CollisionType"))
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
(set CollidableInterface.__index CollidableInterface)
(set CollidableInterface.className "CollidableInterface")
(set CollidableInterface.javaClassName "org.allbinary.game.collision.CollidableInterface")
(setmetatable CollidableInterface {"__index" NamedInterface})
(do
  (set CollidableInterface.java_interfaces (fn []
      [NamedInterface])))
(fn CollidableInterface.isCollidable [self ownerLayer]
  (error "abstract method isCollidable")
  (values))
(fn CollidableInterface.isCollision [self ownerLayer collidableInterfaceCompositeInterface]
  (error "abstract method isCollision")
  (values))
(fn CollidableInterface.collide [self ownerLayer collidableInterfaceCompositeInterface]
  (error "abstract method collide")
  (values))
(fn CollidableInterface.getCollisionTypeWith [self layerInterface]
  (error "abstract method getCollisionTypeWith")
  (values))
CollidableInterface

