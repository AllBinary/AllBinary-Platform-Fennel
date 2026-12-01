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
(var BasicProbabilityAIDataFactory {})
(tset package.loaded "org.allbinary.game.ag.ai.BasicProbabilityAIDataFactory" BasicProbabilityAIDataFactory)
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
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var NoTimeDelayHelper (java_lazy "org.allbinary.time.NoTimeDelayHelper"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var InputProbability (java_lazy "org.allbinary.game.ag.ai.InputProbability"))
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
(set BasicProbabilityAIDataFactory.__index BasicProbabilityAIDataFactory)
(set BasicProbabilityAIDataFactory.className "BasicProbabilityAIDataFactory")
(set BasicProbabilityAIDataFactory.javaClassName "org.allbinary.game.ag.ai.BasicProbabilityAIDataFactory")
(fn BasicProbabilityAIDataFactory._jinit [self]
  self)
(fn BasicProbabilityAIDataFactory.new []
  (BasicProbabilityAIDataFactory._jinit (setmetatable {} BasicProbabilityAIDataFactory)))
(fn BasicProbabilityAIDataFactory.getInstance [self]
  (var likelyhoodIntegerArray (java_new_array nil (+ Canvas.KEY_NUM9 1) 2))
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (tset (. likelyhoodIntegerArray (+ Canvas.UP 1)) 1 (smallIntegerSingletonFactory:getAt 0))
  (tset (. likelyhoodIntegerArray (+ Canvas.UP 1)) 2 (smallIntegerSingletonFactory:getAt 10))
  (tset (. likelyhoodIntegerArray (+ Canvas.DOWN 1)) 1 (smallIntegerSingletonFactory:getAt 10))
  (tset (. likelyhoodIntegerArray (+ Canvas.DOWN 1)) 2 (smallIntegerSingletonFactory:getAt 14))
  (tset (. likelyhoodIntegerArray (+ Canvas.LEFT 1)) 1 (smallIntegerSingletonFactory:getAt 14))
  (tset (. likelyhoodIntegerArray (+ Canvas.LEFT 1)) 2 (smallIntegerSingletonFactory:getAt 18))
  (tset (. likelyhoodIntegerArray (+ Canvas.RIGHT 1)) 1 (smallIntegerSingletonFactory:getAt 18))
  (tset (. likelyhoodIntegerArray (+ Canvas.RIGHT 1)) 2 (smallIntegerSingletonFactory:getAt 22))
  (tset (. likelyhoodIntegerArray (+ Canvas.KEY_NUM7 1)) 1 (smallIntegerSingletonFactory:getAt 22))
  (tset (. likelyhoodIntegerArray (+ Canvas.KEY_NUM7 1)) 2 (smallIntegerSingletonFactory:getAt 26))
  (tset (. likelyhoodIntegerArray (+ Canvas.KEY_NUM9 1)) 1 (smallIntegerSingletonFactory:getAt 26))
  (tset (. likelyhoodIntegerArray (+ Canvas.KEY_NUM9 1)) 2 (smallIntegerSingletonFactory:getAt 30))
  (tset (. likelyhoodIntegerArray (+ Canvas.KEY_NUM1 1)) 1 (smallIntegerSingletonFactory:getAt 30))
  (tset (. likelyhoodIntegerArray (+ Canvas.KEY_NUM1 1)) 2 (smallIntegerSingletonFactory:getAt 40))
  (var repeatLikelyhoodIntegerArray (java_new_array nil (+ Canvas.KEY_NUM9 1)))
  (tset repeatLikelyhoodIntegerArray (+ Canvas.UP 1) (smallIntegerSingletonFactory:getAt 0))
  (tset repeatLikelyhoodIntegerArray (+ Canvas.DOWN 1) (smallIntegerSingletonFactory:getAt 0))
  (tset repeatLikelyhoodIntegerArray (+ Canvas.LEFT 1) (smallIntegerSingletonFactory:getAt 0))
  (tset repeatLikelyhoodIntegerArray (+ Canvas.RIGHT 1) (smallIntegerSingletonFactory:getAt 0))
  (tset repeatLikelyhoodIntegerArray (+ Canvas.KEY_NUM7 1) (smallIntegerSingletonFactory:getAt 0))
  (tset repeatLikelyhoodIntegerArray (+ Canvas.KEY_NUM9 1) (smallIntegerSingletonFactory:getAt 0))
  (tset repeatLikelyhoodIntegerArray (+ Canvas.KEY_NUM1 1) (smallIntegerSingletonFactory:getAt 10))
  (var inputProbability (InputProbability.new likelyhoodIntegerArray repeatLikelyhoodIntegerArray 42 NoTimeDelayHelper.SINGLETON))
  (inputProbability:toHashtable))
BasicProbabilityAIDataFactory

