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
(var DiveAndDirectionalTrackingAIFactory {})
(tset package.loaded "org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAIFactory" DiveAndDirectionalTrackingAIFactory)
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
(var BasicRandomAIFactory (java_lazy "org.allbinary.game.ag.ai.tactical.BasicRandomAIFactory"))
(var ArtificialIntelligenceInterfaceFactoryInterface (java_lazy "org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface"))
(var BasicAI (java_lazy "org.allbinary.game.ai.BasicAI"))
(var GameInput (java_lazy "org.allbinary.game.input.GameInput"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var Visitor (java_lazy "org.allbinary.logic.util.visitor.Visitor"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicProbabilityAIDataFactory (java_lazy "org.allbinary.game.ag.ai.BasicProbabilityAIDataFactory"))
(var DiveAndDirectionalTrackingAI (java_lazy "org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI"))
(var LastKeyAIVisitorFactory (java_lazy "org.allbinary.game.ag.ai.LastKeyAIVisitorFactory"))
(var ThrustAIVisitorFactory (java_lazy "org.allbinary.game.ag.ai.ThrustAIVisitorFactory"))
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
(set DiveAndDirectionalTrackingAIFactory.__index DiveAndDirectionalTrackingAIFactory)
(set DiveAndDirectionalTrackingAIFactory.className "DiveAndDirectionalTrackingAIFactory")
(set DiveAndDirectionalTrackingAIFactory.javaClassName "org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAIFactory")
(set DiveAndDirectionalTrackingAIFactory.java_implements " ArtificialIntelligenceInterfaceFactoryInterface ")
(do
  (set DiveAndDirectionalTrackingAIFactory.java_interfaces (fn []
      [ArtificialIntelligenceInterfaceFactoryInterface])))
(fn DiveAndDirectionalTrackingAIFactory._jinit [self]
  self)
(fn DiveAndDirectionalTrackingAIFactory.new []
  (DiveAndDirectionalTrackingAIFactory._jinit (setmetatable {} DiveAndDirectionalTrackingAIFactory)))
(fn DiveAndDirectionalTrackingAIFactory.getInstance [self hashtable ownerLayerInterface gameInput]
  (var visitorCanBeNull (hashtable:get BasicAI.AI_VISITOR))
  (if (rawequal visitorCanBeNull nil)
    (do
      (set visitorCanBeNull (ThrustAIVisitorFactory.getInstance))))
  (var hashtable2 (: (BasicProbabilityAIDataFactory.new) "getInstance"))
  (hashtable2:put BasicAI.AI_VISITOR (LastKeyAIVisitorFactory.getInstance))
  (var artificialIntelligenceInterface (: (BasicRandomAIFactory.new) "getInstance" hashtable2 ownerLayerInterface gameInput))
  (DiveAndDirectionalTrackingAI.new ownerLayerInterface artificialIntelligenceInterface gameInput visitorCanBeNull))
DiveAndDirectionalTrackingAIFactory

