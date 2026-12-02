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
;; package org.allbinary.game.ag.ai.scroller
(var HorizontalScreenPatrolFiringAIFactory {})
(tset package.loaded "org.allbinary.game.ag.ai.scroller.HorizontalScreenPatrolFiringAIFactory" HorizontalScreenPatrolFiringAIFactory)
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
(var ArtificialIntelligenceInterfaceFactoryInterface (java_lazy "org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface"))
(var GameInput (java_lazy "org.allbinary.game.input.GameInput"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var HorizontalScreenPatrolAI (java_lazy "org.allbinary.game.ag.ai.scroller.HorizontalScreenPatrolAI"))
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
(set HorizontalScreenPatrolFiringAIFactory.__index HorizontalScreenPatrolFiringAIFactory)
(set HorizontalScreenPatrolFiringAIFactory.className "HorizontalScreenPatrolFiringAIFactory")
(set HorizontalScreenPatrolFiringAIFactory.javaClassName "org.allbinary.game.ag.ai.scroller.HorizontalScreenPatrolFiringAIFactory")
(set HorizontalScreenPatrolFiringAIFactory.java_implements " ArtificialIntelligenceInterfaceFactoryInterface ")
(do
  (set HorizontalScreenPatrolFiringAIFactory.java_interfaces (fn []
      [ArtificialIntelligenceInterfaceFactoryInterface])))
(fn HorizontalScreenPatrolFiringAIFactory._jinit [self]
  self)
(fn HorizontalScreenPatrolFiringAIFactory.new []
  (HorizontalScreenPatrolFiringAIFactory._jinit (setmetatable {} HorizontalScreenPatrolFiringAIFactory)))
(fn HorizontalScreenPatrolFiringAIFactory.getInstance [self hashtable ownerLayerInterface gameInput]
  (HorizontalScreenPatrolAI.new hashtable ownerLayerInterface gameInput))
HorizontalScreenPatrolFiringAIFactory

