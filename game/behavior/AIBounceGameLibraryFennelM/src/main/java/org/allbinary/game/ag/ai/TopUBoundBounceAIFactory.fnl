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
  (var maxDistancePerTick (// (pick-values 1 (velocityInterface:getMaxForwardVelocity)) (lshift 1 (pick-values 1 (: (velocityInterface:getVelocityXBasicDecimalP) "getScaledFactor")))))
  (var halfWidth (+ (+ (* (ownerLayerInterface:getWidth) 2) maxDistancePerTick) 1))
  (var halfHeight (+ (+ (* (ownerLayerInterface:getHeight) 2) maxDistancePerTick) 1))
  (var point (: (PointFactory.getInstance) "createXY" halfWidth (+ halfHeight 60)))
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (var rectangle (Rectangle.new point (- (- (displayInfo:getLastWidth) halfWidth) (point:getX)) (- (- (displayInfo:getLastHeight) halfHeight) (point:getY))))
  (BoundBounceAI.new ownerLayerInterface gameInput (TopULayerBounds.new rectangle) (ReverseVelocityBoundsVisitor.new ownerLayerInterface)))
TopUBoundBounceAIFactory

