;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2006 AllBinary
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
;; package org.allbinary.game.rts.technology
(var UnitTechnologySingletonFactory {})
(tset package.loaded "org.allbinary.game.rts.technology.UnitTechnologySingletonFactory" UnitTechnologySingletonFactory)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set UnitTechnologySingletonFactory.__index UnitTechnologySingletonFactory)
(set UnitTechnologySingletonFactory.className "UnitTechnologySingletonFactory")
(set UnitTechnologySingletonFactory.javaClassName "org.allbinary.game.rts.technology.UnitTechnologySingletonFactory")
(fn UnitTechnologySingletonFactory._init_fields [self]
  (if (= self.damage_pUnitTechnologySingletonFactory nil)
    (do
      (set self.damage_pUnitTechnologySingletonFactory 0)))
  (if (= self.health_pUnitTechnologySingletonFactory nil)
    (do
      (set self.health_pUnitTechnologySingletonFactory 0)))
  (if (= self.reload_pUnitTechnologySingletonFactory nil)
    (do
      (set self.reload_pUnitTechnologySingletonFactory 0)))
  (if (= self.repair_pUnitTechnologySingletonFactory nil)
    (do
      (set self.repair_pUnitTechnologySingletonFactory 0)))
  (if (= self.speed_pUnitTechnologySingletonFactory nil)
    (do
      (set self.speed_pUnitTechnologySingletonFactory 0))))
(fn UnitTechnologySingletonFactory.getInstance []
  UnitTechnologySingletonFactory.instance_f)
(fn UnitTechnologySingletonFactory._jinit [self]
  (UnitTechnologySingletonFactory._init_fields self)
  self)
(fn UnitTechnologySingletonFactory.new [...]
  (var self (setmetatable {} UnitTechnologySingletonFactory))
  (UnitTechnologySingletonFactory._jinit self ...)
  self)
(fn UnitTechnologySingletonFactory.init [self]
  (self:setDamage 0)
  (self:setHealth 0)
  (self:setReload 0)
  (self:setRepair 0)
  (self:setSpeed 0)
  (values))
(fn UnitTechnologySingletonFactory.getDamage [self]
  self.damage_pUnitTechnologySingletonFactory)
(fn UnitTechnologySingletonFactory.setDamage [self damage]
  (set self.damage_pUnitTechnologySingletonFactory damage))
(fn UnitTechnologySingletonFactory.getHealth [self]
  self.health_pUnitTechnologySingletonFactory)
(fn UnitTechnologySingletonFactory.setHealth [self health]
  (set self.health_pUnitTechnologySingletonFactory health))
(fn UnitTechnologySingletonFactory.getReload [self]
  self.reload_pUnitTechnologySingletonFactory)
(fn UnitTechnologySingletonFactory.setReload [self reload]
  (set self.reload_pUnitTechnologySingletonFactory reload))
(fn UnitTechnologySingletonFactory.getRepair [self]
  self.repair_pUnitTechnologySingletonFactory)
(fn UnitTechnologySingletonFactory.setRepair [self repair]
  (set self.repair_pUnitTechnologySingletonFactory repair))
(fn UnitTechnologySingletonFactory.getSpeed [self]
  self.speed_pUnitTechnologySingletonFactory)
(fn UnitTechnologySingletonFactory.setSpeed [self speed]
  (set self.speed_pUnitTechnologySingletonFactory speed))
(set UnitTechnologySingletonFactory.instance_f (UnitTechnologySingletonFactory.new))
UnitTechnologySingletonFactory

