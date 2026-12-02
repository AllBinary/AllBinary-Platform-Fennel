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
;; package org.allbinary.layer
(var LayerInterface {})
(tset package.loaded "org.allbinary.layer.LayerInterface" LayerInterface)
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
(var GroupInterfaceCompositeInterface (require "org.allbinary.game.identification.GroupInterfaceCompositeInterface"))
(var PaintableInterface (require "org.allbinary.graphics.paint.PaintableInterface"))
(var NamedInterface (require "org.allbinary.layer.NamedInterface"))
(var PositionInterface (require "org.allbinary.layer.PositionInterface"))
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
(set LayerInterface.__index LayerInterface)
(set LayerInterface.className "LayerInterface")
(set LayerInterface.javaClassName "org.allbinary.layer.LayerInterface")
(setmetatable LayerInterface {"__index" NamedInterface})
(do
  (set LayerInterface.java_interfaces (fn []
      [NamedInterface PaintableInterface GroupInterfaceCompositeInterface PositionInterface])))
(fn LayerInterface.getHeight [self]
  (error "abstract method getHeight")
  (values))
(fn LayerInterface.getWidth [self]
  (error "abstract method getWidth")
  (values))
(fn LayerInterface.getHalfHeight [self]
  (error "abstract method getHalfHeight")
  (values))
(fn LayerInterface.getHalfWidth [self]
  (error "abstract method getHalfWidth")
  (values))
(fn LayerInterface.getXP [self]
  (error "abstract method getXP")
  (values))
(fn LayerInterface.getYP [self]
  (error "abstract method getYP")
  (values))
(fn LayerInterface.getZP [self]
  (error "abstract method getZP")
  (values))
(fn LayerInterface.getX2 [self]
  (error "abstract method getX2")
  (values))
(fn LayerInterface.getY2 [self]
  (error "abstract method getY2")
  (values))
(fn LayerInterface.getZ2 [self]
  (error "abstract method getZ2")
  (values))
(fn LayerInterface.isVisible [self]
  (error "abstract method isVisible")
  (values))
(fn LayerInterface.moveDXYZ [self dx dy dz]
  (error "abstract method moveDXYZ")
  (values))
(fn LayerInterface.setVisible [self visible]
  (error "abstract method setVisible")
  (values))
(fn LayerInterface.implmentsTickableInterface [self]
  (error "abstract method implmentsTickableInterface")
  (values))
(fn LayerInterface.implmentsCollidableInterface [self]
  (error "abstract method implmentsCollidableInterface")
  (values))
(fn LayerInterface.implmentsGameInputInterface [self]
  (error "abstract method implmentsGameInputInterface")
  (values))
(fn LayerInterface.implmentsArtificialIntelligenceCompositeInterface [self]
  (error "abstract method implmentsArtificialIntelligenceCompositeInterface")
  (values))
(fn LayerInterface.getType [self]
  (error "abstract method getType")
  (values))
LayerInterface

