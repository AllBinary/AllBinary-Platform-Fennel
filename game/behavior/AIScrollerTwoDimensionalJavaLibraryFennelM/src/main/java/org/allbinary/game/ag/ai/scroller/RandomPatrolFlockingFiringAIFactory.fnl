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
(var RandomPatrolFlockingFiringAIFactory {})
(tset package.loaded "org.allbinary.game.ag.ai.scroller.RandomPatrolFlockingFiringAIFactory" RandomPatrolFlockingFiringAIFactory)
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
(var ArrayAI (java_lazy "org.allbinary.game.ag.ai.ArrayAI"))
(var ArtificialIntelligenceInterfaceFactoryInterface (java_lazy "org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface"))
(var GameInput (java_lazy "org.allbinary.game.input.GameInput"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var RandomPatrolAI (java_lazy "org.allbinary.game.ag.ai.scroller.RandomPatrolAI"))
(var TimedFireAI (java_lazy "org.allbinary.game.ag.ai.scroller.TimedFireAI"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set RandomPatrolFlockingFiringAIFactory.__index RandomPatrolFlockingFiringAIFactory)
(set RandomPatrolFlockingFiringAIFactory.className "RandomPatrolFlockingFiringAIFactory")
(set RandomPatrolFlockingFiringAIFactory.javaClassName "org.allbinary.game.ag.ai.scroller.RandomPatrolFlockingFiringAIFactory")
(set RandomPatrolFlockingFiringAIFactory.java_implements " ArtificialIntelligenceInterfaceFactoryInterface ")
(do
  (set RandomPatrolFlockingFiringAIFactory.java_interfaces (fn []
      [ArtificialIntelligenceInterfaceFactoryInterface])))
(fn RandomPatrolFlockingFiringAIFactory._jinit [self]
  self)
(fn RandomPatrolFlockingFiringAIFactory.new []
  (RandomPatrolFlockingFiringAIFactory._jinit (setmetatable {} RandomPatrolFlockingFiringAIFactory)))
(fn RandomPatrolFlockingFiringAIFactory.getInstance [self hashtable ownerLayerInterface gameInput]
  (var artificialIntelligenceInterface (java_new_array nil 2))
  (tset artificialIntelligenceInterface 1 (RandomPatrolAI.new hashtable ownerLayerInterface gameInput))
  (tset artificialIntelligenceInterface 2 (TimedFireAI.new 1800 ownerLayerInterface gameInput))
  (ArrayAI.new artificialIntelligenceInterface ownerLayerInterface gameInput))
RandomPatrolFlockingFiringAIFactory

