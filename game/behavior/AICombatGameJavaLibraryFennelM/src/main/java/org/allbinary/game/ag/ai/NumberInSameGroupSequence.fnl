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
(var NumberInSameGroupSequence {})
(tset package.loaded "org.allbinary.game.ag.ai.NumberInSameGroupSequence" NumberInSameGroupSequence)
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
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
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
(set NumberInSameGroupSequence.__index NumberInSameGroupSequence)
(set NumberInSameGroupSequence.className "NumberInSameGroupSequence")
(set NumberInSameGroupSequence.javaClassName "org.allbinary.game.ag.ai.NumberInSameGroupSequence")
(fn NumberInSameGroupSequence._init_fields [self]
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_TWO nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_TWO nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE nil)))
  (if (= self.NUMBER_ON_SAME_TEAM_SEQUENCE nil)
    (do
      (set self.NUMBER_ON_SAME_TEAM_SEQUENCE nil))))
(fn NumberInSameGroupSequence.getInstance []
  (NumberInSameGroupSequence.new))
(fn NumberInSameGroupSequence._jinit [self]
  (NumberInSameGroupSequence._init_fields self)
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO (smallIntegerSingletonFactory:getAt 100))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE (smallIntegerSingletonFactory:getAt 101))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_TWO (smallIntegerSingletonFactory:getAt 102))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE (smallIntegerSingletonFactory:getAt 103))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR (smallIntegerSingletonFactory:getAt 104))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE (smallIntegerSingletonFactory:getAt 105))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX (smallIntegerSingletonFactory:getAt 106))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN (smallIntegerSingletonFactory:getAt 107))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT (smallIntegerSingletonFactory:getAt 108))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE (smallIntegerSingletonFactory:getAt 109))
  (set self.NUMBER_ON_SAME_TEAM_SEQUENCE [self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE])
  self)
(fn NumberInSameGroupSequence.new [...]
  (var self (setmetatable {} NumberInSameGroupSequence))
  (NumberInSameGroupSequence._jinit self ...)
  self)
NumberInSameGroupSequence

