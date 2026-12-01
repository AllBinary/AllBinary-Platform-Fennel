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
(var InputProbability {})
(tset package.loaded "org.allbinary.game.ag.ai.InputProbability" InputProbability)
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
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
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
(set InputProbability.__index InputProbability)
(set InputProbability.className "InputProbability")
(set InputProbability.javaClassName "org.allbinary.game.ag.ai.InputProbability")
(fn InputProbability._init_fields [self]
  (if (= self.likelyhoodIntegerArray nil)
    (do
      (set self.likelyhoodIntegerArray nil)))
  (if (= self.repeatLikelyhoodIntegerArray nil)
    (do
      (set self.repeatLikelyhoodIntegerArray nil)))
  (if (= self.max nil)
    (do
      (set self.max 0)))
  (if (= self.timeDelayHelper nil)
    (do
      (set self.timeDelayHelper nil))))
(fn InputProbability._jinit [self likelyhoodIntegerArray repeatLikelyhoodIntegerArray max timeDelayHelper]
  (InputProbability._init_fields self)
  (set self.likelyhoodIntegerArray likelyhoodIntegerArray)
  (set self.repeatLikelyhoodIntegerArray repeatLikelyhoodIntegerArray)
  (set self.max max)
  (set self.timeDelayHelper timeDelayHelper)
  self)
(fn InputProbability.new [...]
  (var self (setmetatable {} InputProbability))
  (InputProbability._jinit self ...)
  self)
(fn InputProbability.getLikelyhoodIntegerArray [self]
  self.likelyhoodIntegerArray)
(fn InputProbability.getRepeatLikelyhoodIntegerArray [self]
  self.repeatLikelyhoodIntegerArray)
(fn InputProbability.getMax [self]
  self.max)
(fn InputProbability.getTimeDelayHelper [self]
  self.timeDelayHelper)
(fn InputProbability.toHashtable [self]
  (var hashtable (: (StdUtil.getInstance) "createHashtable"))
  (hashtable:put InputProbability.INPUT_PROBABILITY self)
  hashtable)
(set InputProbability.INPUT_PROBABILITY (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0))
InputProbability

