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
(var TopUBoundBounceAIFactory {})
(tset package.loaded "org.allbinary.game.ag.ai.TopUBoundBounceAIFactory" TopUBoundBounceAIFactory)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var ArtificialIntelligenceInterface (java_lazy "org.allbinary.ai.ArtificialIntelligenceInterface"))
(var TopULayerBounds (java_lazy "org.allbinary.bounds.TopULayerBounds"))
(var ArtificialIntelligenceInterfaceFactoryInterface (java_lazy "org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface"))
(var GameInput (java_lazy "org.allbinary.game.input.GameInput"))
(var VelocityInterface (java_lazy "org.allbinary.game.physics.velocity.VelocityInterface"))
(var VelocityInterfaceCompositeInterface (java_lazy "org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BoundBounceAI (java_lazy "org.allbinary.game.ag.ai.BoundBounceAI"))
(var ReverseVelocityBoundsVisitor (java_lazy "org.allbinary.game.ag.ai.ReverseVelocityBoundsVisitor"))
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set TopUBoundBounceAIFactory.__index TopUBoundBounceAIFactory)
(set TopUBoundBounceAIFactory.className "TopUBoundBounceAIFactory")
(set TopUBoundBounceAIFactory.javaClassName "org.allbinary.game.ag.ai.TopUBoundBounceAIFactory")
(set TopUBoundBounceAIFactory.java_implements " ArtificialIntelligenceInterfaceFactoryInterface ")
(do
  (set TopUBoundBounceAIFactory.java_interfaces (fn []
      [ArtificialIntelligenceInterfaceFactoryInterface])))
(fn TopUBoundBounceAIFactory._jinit [self]
  self)
(fn TopUBoundBounceAIFactory.new []
  (TopUBoundBounceAIFactory._jinit (setmetatable {} TopUBoundBounceAIFactory)))
(fn TopUBoundBounceAIFactory.getInstance [self hashtable ownerLayerInterface gameInput]
  (var velocityInterfaceCompositeInterface ownerLayerInterface)
  (var velocityInterface (velocityInterfaceCompositeInterface:getVelocityProperties))
  (var maxDistancePerTick (// (pick-values 1 (velocityInterface:getMaxForwardVelocity)) (lshift 1 (band (pick-values 1 (: (velocityInterface:getVelocityXBasicDecimalP) "getScaledFactor")) 31))))
  (var halfWidth (- (band (+ (+ (+ (* (ownerLayerInterface:getWidth) 2) maxDistancePerTick) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var halfHeight (- (band (+ (+ (+ (* (ownerLayerInterface:getHeight) 2) maxDistancePerTick) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var point (: (PointFactory.getInstance) "createXY" halfWidth (- (band (+ (+ halfHeight 60) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (var rectangle (Rectangle.new point (- (band (+ (- (- (displayInfo:getLastWidth) halfWidth) (point:getX)) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (- (displayInfo:getLastHeight) halfHeight) (point:getY)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (BoundBounceAI.new ownerLayerInterface gameInput (TopULayerBounds.new rectangle) (ReverseVelocityBoundsVisitor.new ownerLayerInterface)))
TopUBoundBounceAIFactory

