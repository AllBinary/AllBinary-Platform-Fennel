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
;; package org.allbinary.game.ag.ai.tactical
(var BasicRandomAIFactory {})
(tset package.loaded "org.allbinary.game.ag.ai.tactical.BasicRandomAIFactory" BasicRandomAIFactory)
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
(var BasicAI (java_lazy "org.allbinary.game.ai.BasicAI"))
(var InputProbability (java_lazy "org.allbinary.game.ag.ai.InputProbability"))
(var GameInput (java_lazy "org.allbinary.game.input.GameInput"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var Visitor (java_lazy "org.allbinary.logic.util.visitor.Visitor"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicRandomAI (java_lazy "org.allbinary.game.ag.ai.tactical.BasicRandomAI"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set BasicRandomAIFactory.__index BasicRandomAIFactory)
(set BasicRandomAIFactory.className "BasicRandomAIFactory")
(set BasicRandomAIFactory.javaClassName "org.allbinary.game.ag.ai.tactical.BasicRandomAIFactory")
(set BasicRandomAIFactory.java_implements " ArtificialIntelligenceInterfaceFactoryInterface ")
(do
  (set BasicRandomAIFactory.java_interfaces (fn []
      [ArtificialIntelligenceInterfaceFactoryInterface])))
(fn BasicRandomAIFactory._jinit [self]
  self)
(fn BasicRandomAIFactory.new []
  (BasicRandomAIFactory._jinit (setmetatable {} BasicRandomAIFactory)))
(fn BasicRandomAIFactory.getInstance [self hashtable ownerLayerInterface gameInput]
  (var visitor (hashtable:get BasicAI.AI_VISITOR))
  (if (rawequal visitor nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "No Visitor Provided") 0)))
  (var inputProbability (hashtable:get InputProbability.INPUT_PROBABILITY))
  (BasicRandomAI.new ownerLayerInterface gameInput inputProbability visitor))
BasicRandomAIFactory

