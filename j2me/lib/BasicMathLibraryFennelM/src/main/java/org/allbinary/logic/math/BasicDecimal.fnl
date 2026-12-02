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
;; package org.allbinary.logic.math
(var BasicDecimal {})
(tset package.loaded "org.allbinary.logic.math.BasicDecimal" BasicDecimal)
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
(var ScaleFactorFactory (java_lazy "org.allbinary.logic.math.ScaleFactorFactory"))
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
(set BasicDecimal.__index BasicDecimal)
(set BasicDecimal.className "BasicDecimal")
(set BasicDecimal.javaClassName "org.allbinary.logic.math.BasicDecimal")
(fn BasicDecimal._init_fields [self]
  (if (= self.units nil)
    (do
      (set self.units 0)))
  (if (= self.scaled nil)
    (do
      (set self.scaled 0)))
  (set self.factor (. (ScaleFactorFactory.getInstance) "DEFAULT_SCALE_FACTOR"))
  (set self.factorValue (. (ScaleFactorFactory.getInstance) "DEFAULT_SCALE_VALUE")))
(fn BasicDecimal.createBigDecimal [bigDecimal]
  (BasicDecimal.new (bigDecimal:getUnscaled)))
(fn BasicDecimal._jinit [self units]
  (BasicDecimal._init_fields self)
  (set self.units units)
  (self:updateScaled)
  self)
(fn BasicDecimal.new [...]
  (var self (setmetatable {} BasicDecimal))
  (BasicDecimal._jinit self ...)
  self)
(fn BasicDecimal.setint [self value]
  (set self.units value)
  (self:updateScaled)
  (values))
(fn BasicDecimal.setlong [self value]
  (set self.units value)
  (self:updateScaled)
  (values))
(tset BasicDecimal "set" (fn [self bigDecimal]
  (set self.units (bigDecimal:getUnscaled))
  (self:updateScaled)
  (values)))
(fn BasicDecimal.addint [self value]
  (set self.units (+ self.units value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.addlong [self value]
  (set self.units (+ self.units value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.add [self bigDecimal]
  (set self.units (+ self.units (bigDecimal:getUnscaled)))
  (self:updateScaled)
  (values))
(fn BasicDecimal.subtractint [self value]
  (set self.units (- self.units value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.subtractlong [self value]
  (set self.units (- self.units value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.subtract [self bigDecimal]
  (set self.units (- self.units (bigDecimal:getUnscaled)))
  (self:updateScaled)
  (values))
(fn BasicDecimal.multiplyint [self value]
  (set self.units (* self.units value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.multiplylong [self value]
  (set self.units (* self.units value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.multiply [self bigDecimal]
  (set self.units (* self.units (bigDecimal:getUnscaled)))
  (self:updateScaled)
  (values))
(fn BasicDecimal.divideint [self value]
  (set self.units (java_idiv self.units value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.dividelong [self value]
  (set self.units (java_idiv self.units value))
  (self:updateScaled)
  (values))
(fn BasicDecimal.divide [self bigDecimal]
  (set self.units (/ self.units (bigDecimal:getUnscaled)))
  (self:updateScaled)
  (values))
(fn BasicDecimal.getUnscaled [self]
  self.units)
(fn BasicDecimal.updateScaled [self]
  (set self.scaled (pick-values 1 (java_idiv self.units self.factorValue))))
(fn BasicDecimal.getScaled [self]
  self.scaled)
(fn BasicDecimal.toString [self]
  (tostring self.units))
(do
  (set BasicDecimal.__tostring (fn [self]
      (self:toString))))
(fn BasicDecimal.getScaledFactor [self]
  self.factor)
(fn BasicDecimal.getScaledFactorValue [self]
  self.factorValue)
(set BasicDecimal.ZERO_BIGDECIMAL (BasicDecimal.new 0))
BasicDecimal

