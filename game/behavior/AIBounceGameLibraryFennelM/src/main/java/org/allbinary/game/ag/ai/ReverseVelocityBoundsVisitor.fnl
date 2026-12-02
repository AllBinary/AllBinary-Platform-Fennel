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
;; package org.allbinary.game.ag.ai
(var ReverseVelocityBoundsVisitor {})
(tset package.loaded "org.allbinary.game.ag.ai.ReverseVelocityBoundsVisitor" ReverseVelocityBoundsVisitor)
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
(var BoundsVisitorInterface (java_lazy "org.allbinary.bounds.BoundsVisitorInterface"))
(var VelocityInterface (java_lazy "org.allbinary.game.physics.velocity.VelocityInterface"))
(var VelocityInterfaceCompositeInterface (java_lazy "org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface"))
(var LayerInterface (java_lazy "org.allbinary.layer.LayerInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
(set ReverseVelocityBoundsVisitor.__index ReverseVelocityBoundsVisitor)
(set ReverseVelocityBoundsVisitor.className "ReverseVelocityBoundsVisitor")
(set ReverseVelocityBoundsVisitor.javaClassName "org.allbinary.game.ag.ai.ReverseVelocityBoundsVisitor")
(set ReverseVelocityBoundsVisitor.java_implements " BoundsVisitorInterface ")
(do
  (set ReverseVelocityBoundsVisitor.java_interfaces (fn []
      [BoundsVisitorInterface])))
(fn ReverseVelocityBoundsVisitor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.velocityInterface nil)
    (do
      (set self.velocityInterface nil)))
  (if (= self.layerInterface nil)
    (do
      (set self.layerInterface nil))))
(fn ReverseVelocityBoundsVisitor._jinit [self layerInterface]
  (ReverseVelocityBoundsVisitor._init_fields self)
  (set self.layerInterface layerInterface)
  (var velocityInterfaceCompositeInterface layerInterface)
  (set self.velocityInterface (velocityInterfaceCompositeInterface:getVelocityProperties))
  self)
(fn ReverseVelocityBoundsVisitor.new [...]
  (var self (setmetatable {} ReverseVelocityBoundsVisitor))
  (ReverseVelocityBoundsVisitor._jinit self ...)
  self)
(fn ReverseVelocityBoundsVisitor.getX [self]
  (self.layerInterface:getXP))
(fn ReverseVelocityBoundsVisitor.getY [self]
  (self.layerInterface:getYP))
(fn ReverseVelocityBoundsVisitor.minX [self]
  (if (< (: (self.velocityInterface:getVelocityXBasicDecimalP) "getUnscaled") 0)
    (do
      (: (self.velocityInterface:getVelocityXBasicDecimalP) "multiplyint" (- 1)))))
(fn ReverseVelocityBoundsVisitor.maxX [self]
  (if (> (: (self.velocityInterface:getVelocityXBasicDecimalP) "getUnscaled") 0)
    (do
      (: (self.velocityInterface:getVelocityXBasicDecimalP) "multiplyint" (- 1)))))
(fn ReverseVelocityBoundsVisitor.minY [self]
  (if (< (: (self.velocityInterface:getVelocityYBasicDecimalP) "getUnscaled") 0)
    (do
      (: (self.velocityInterface:getVelocityYBasicDecimalP) "multiplyint" (- 1)))))
(fn ReverseVelocityBoundsVisitor.maxY [self]
  (if (> (: (self.velocityInterface:getVelocityYBasicDecimalP) "getUnscaled") 0)
    (do
      (: (self.velocityInterface:getVelocityYBasicDecimalP) "multiplyint" (- 1)))))
ReverseVelocityBoundsVisitor

