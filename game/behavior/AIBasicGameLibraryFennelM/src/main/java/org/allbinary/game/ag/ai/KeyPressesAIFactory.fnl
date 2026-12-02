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
(var KeyPressesAIFactory {})
(tset package.loaded "org.allbinary.game.ag.ai.KeyPressesAIFactory" KeyPressesAIFactory)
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
(var InputFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.InputFeatureFactory"))
(var GameInput (java_lazy "org.allbinary.game.input.GameInput"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var KeyPressesAI (java_lazy "org.allbinary.game.ag.ai.KeyPressesAI"))
(var MultiKeyPressesAI (java_lazy "org.allbinary.game.ag.ai.MultiKeyPressesAI"))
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
(set KeyPressesAIFactory.__index KeyPressesAIFactory)
(set KeyPressesAIFactory.className "KeyPressesAIFactory")
(set KeyPressesAIFactory.javaClassName "org.allbinary.game.ag.ai.KeyPressesAIFactory")
(set KeyPressesAIFactory.java_implements " ArtificialIntelligenceInterfaceFactoryInterface ")
(do
  (set KeyPressesAIFactory.java_interfaces (fn []
      [ArtificialIntelligenceInterfaceFactoryInterface])))
(fn KeyPressesAIFactory._jinit [self]
  self)
(fn KeyPressesAIFactory.new []
  (KeyPressesAIFactory._jinit (setmetatable {} KeyPressesAIFactory)))
(fn KeyPressesAIFactory.getInstance [self hashtable ownerLayerInterface gameInput]
  (var isSingleKeyProcessing (: (InputFeatureFactory.getInstance) "isSingleKeyProcessing"))
  (if isSingleKeyProcessing
    (do
      (KeyPressesAI.new hashtable ownerLayerInterface gameInput))
    (do
      (MultiKeyPressesAI.new hashtable ownerLayerInterface gameInput))))
KeyPressesAIFactory

