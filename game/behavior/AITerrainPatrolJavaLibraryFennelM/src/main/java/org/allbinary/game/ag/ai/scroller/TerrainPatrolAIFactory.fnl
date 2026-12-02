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
(var TerrainPatrolAIFactory {})
(tset package.loaded "org.allbinary.game.ag.ai.scroller.TerrainPatrolAIFactory" TerrainPatrolAIFactory)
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
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasePatrolAI (java_lazy "org.allbinary.game.ag.ai.scroller.BasePatrolAI"))
(var TerrainPatrolAI (java_lazy "org.allbinary.game.ag.ai.scroller.TerrainPatrolAI"))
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
(set TerrainPatrolAIFactory.__index TerrainPatrolAIFactory)
(set TerrainPatrolAIFactory.className "TerrainPatrolAIFactory")
(set TerrainPatrolAIFactory.javaClassName "org.allbinary.game.ag.ai.scroller.TerrainPatrolAIFactory")
(set TerrainPatrolAIFactory.java_implements " ArtificialIntelligenceInterfaceFactoryInterface ")
(do
  (set TerrainPatrolAIFactory.java_interfaces (fn []
      [ArtificialIntelligenceInterfaceFactoryInterface])))
(fn TerrainPatrolAIFactory._jinit [self]
  self)
(fn TerrainPatrolAIFactory.new []
  (TerrainPatrolAIFactory._jinit (setmetatable {} TerrainPatrolAIFactory)))
(fn TerrainPatrolAIFactory.getInstance [self hashtable ownerLayerInterface gameInput]
  (hashtable:put BasePatrolAI.MAX_DISTANCE (: (SmallIntegerSingletonFactory.getInstance) "getAt" 220))
  (TerrainPatrolAI.new hashtable ownerLayerInterface gameInput))
TerrainPatrolAIFactory

