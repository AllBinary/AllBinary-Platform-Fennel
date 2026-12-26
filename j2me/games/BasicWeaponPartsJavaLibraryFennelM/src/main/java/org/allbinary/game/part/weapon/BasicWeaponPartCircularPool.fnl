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
;; package org.allbinary.game.part.weapon
(var BasicWeaponPartCircularPool {})
(tset package.loaded "org.allbinary.game.part.weapon.BasicWeaponPartCircularPool" BasicWeaponPartCircularPool)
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
(var WeaponProperties (java_lazy "org.allbinary.game.combat.weapon.WeaponProperties"))
(var ScoreableInterface (java_lazy "org.allbinary.game.score.ScoreableInterface"))
(var RelativeRelationship (java_lazy "org.allbinary.graphics.RelativeRelationship"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var BasicWeaponPart (java_lazy "org.allbinary.game.part.weapon.BasicWeaponPart"))
(var BasicWeaponPartFactoryInterface (java_lazy "org.allbinary.game.part.weapon.BasicWeaponPartFactoryInterface"))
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
(set BasicWeaponPartCircularPool.__index BasicWeaponPartCircularPool)
(set BasicWeaponPartCircularPool.className "BasicWeaponPartCircularPool")
(set BasicWeaponPartCircularPool.javaClassName "org.allbinary.game.part.weapon.BasicWeaponPartCircularPool")
(fn BasicWeaponPartCircularPool._init_fields [self]
  (set self.lockObject_pBasicWeaponPartCircularPool (SynchObject.new))
  (set self.basicWeaponPart_pBasicWeaponPartCircularPool BasicWeaponPart.NULL_BASIC_WEAPON_PART))
(fn BasicWeaponPartCircularPool._jinit [self]
  (BasicWeaponPartCircularPool._init_fields self)
  self)
(fn BasicWeaponPartCircularPool.new []
  (BasicWeaponPartCircularPool._jinit (setmetatable {} BasicWeaponPartCircularPool)))
(fn BasicWeaponPartCircularPool.init [self basicWeaponPartFactoryInterface]
  (set self.basicWeaponPart_pBasicWeaponPartCircularPool (basicWeaponPartFactoryInterface:getInstance)))
(fn BasicWeaponPartCircularPool.getInstance [self sourceLayerInterface weaponProperties scoreableInterface relativeRelationship]
  (do
    (if (= self.lockObject_pBasicWeaponPartCircularPool nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.basicWeaponPart_pBasicWeaponPartCircularPool:init sourceLayerInterface weaponProperties scoreableInterface relativeRelationship)
    self.basicWeaponPart_pBasicWeaponPartCircularPool))
(set BasicWeaponPartCircularPool.NULL_BASIC_WEAPON_PART_CIRCULAR_POOL (BasicWeaponPartCircularPool.new))
BasicWeaponPartCircularPool

