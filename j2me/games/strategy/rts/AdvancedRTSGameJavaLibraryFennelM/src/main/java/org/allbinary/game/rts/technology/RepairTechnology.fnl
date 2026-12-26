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
(var RepairTechnology {})
(tset package.loaded "org.allbinary.game.rts.technology.RepairTechnology" RepairTechnology)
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
(var RTSInterface (java_lazy "org.allbinary.game.layer.RTSInterface"))
(var UnitTechnologySingletonFactory (java_lazy "org.allbinary.game.rts.technology.UnitTechnologySingletonFactory"))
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
(set RepairTechnology.__index RepairTechnology)
(set RepairTechnology.className "RepairTechnology")
(set RepairTechnology.javaClassName "org.allbinary.game.rts.technology.RepairTechnology")
(set RepairTechnology.java_implements " RTSInterface ")
(do
  (set RepairTechnology.java_interfaces (fn []
      [RTSInterface])))
(fn RepairTechnology._init_fields [self]
  (if (= self.level_pRepairTechnology nil)
    (do
      (set self.level_pRepairTechnology 0)))
  (if (= self.maxLevel_pRepairTechnology nil)
    (do
      (set self.maxLevel_pRepairTechnology 0))))
(fn RepairTechnology._jinit [self maxLevel]
  (RepairTechnology._init_fields self)
  (set self.maxLevel_pRepairTechnology maxLevel)
  self)
(fn RepairTechnology.new [...]
  (var self (setmetatable {} RepairTechnology))
  (RepairTechnology._jinit self ...)
  self)
(fn RepairTechnology.isCompleted [self]
  false)
(fn RepairTechnology.getPercentComplete [self]
  0)
(fn RepairTechnology.getLevel [self]
  self.level_pRepairTechnology)
(fn RepairTechnology.getMaxLevel [self]
  self.maxLevel_pRepairTechnology)
(fn RepairTechnology.getCost [self]
  0)
(fn RepairTechnology.downgrade [self] nil)
(fn RepairTechnology.getDowngradeCost [self]
  0)
(fn RepairTechnology.isDowngradeable [self]
  false)
(fn RepairTechnology.getUpgradeCost [self]
  (- (band (+ (* (* (self:getLevel) (self:getLevel)) 1000) 0x80000000) 0xFFFFFFFF) 0x80000000))
(fn RepairTechnology.isUpgradeable [self]
  (if (< (self:getLevel) (self:getMaxLevel))
    (do
      true)
    (do
      false)))
(fn RepairTechnology.upgrade [self]
  (set self.level_pRepairTechnology (- (band (+ (+ self.level_pRepairTechnology 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var unitTechnologySingletonFactory (UnitTechnologySingletonFactory.getInstance))
  (unitTechnologySingletonFactory:setRepair (- (band (+ (+ (unitTechnologySingletonFactory:getRepair) (* (self:getLevel) 10)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (values))
(fn RepairTechnology.isSelfUpgradeable [self]
  false)
RepairTechnology

