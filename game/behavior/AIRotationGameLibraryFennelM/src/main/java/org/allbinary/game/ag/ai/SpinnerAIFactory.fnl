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
(var SpinnerAIFactory {})
(tset package.loaded "org.allbinary.game.ag.ai.SpinnerAIFactory" SpinnerAIFactory)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var ArtificialIntelligenceInterface (java_lazy "org.allbinary.ai.ArtificialIntelligenceInterface"))
(var ArtificialIntelligenceInterfaceFactoryInterface (java_lazy "org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface"))
(var GameInput (java_lazy "org.allbinary.game.input.GameInput"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var SpinnerAI (java_lazy "org.allbinary.game.ag.ai.SpinnerAI"))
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
(set SpinnerAIFactory.__index SpinnerAIFactory)
(set SpinnerAIFactory.className "SpinnerAIFactory")
(set SpinnerAIFactory.javaClassName "org.allbinary.game.ag.ai.SpinnerAIFactory")
(set SpinnerAIFactory.java_implements " ArtificialIntelligenceInterfaceFactoryInterface ")
(do
  (set SpinnerAIFactory.java_interfaces (fn []
      [ArtificialIntelligenceInterfaceFactoryInterface])))
(fn SpinnerAIFactory._jinit [self]
  self)
(fn SpinnerAIFactory.new []
  (SpinnerAIFactory._jinit (setmetatable {} SpinnerAIFactory)))
(fn SpinnerAIFactory.getInstance [self hashtable ownerLayerInterface gameInput]
  (var direction {"jt" "I" 1 Canvas.LEFT})
  (SpinnerAI.new direction ownerLayerInterface gameInput))
SpinnerAIFactory

