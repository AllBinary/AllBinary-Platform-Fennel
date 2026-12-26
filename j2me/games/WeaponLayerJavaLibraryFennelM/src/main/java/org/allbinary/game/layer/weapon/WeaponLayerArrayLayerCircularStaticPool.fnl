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
;; package org.allbinary.game.layer.weapon
(var WeaponLayerArrayLayerCircularStaticPool {})
(tset package.loaded "org.allbinary.game.layer.weapon.WeaponLayerArrayLayerCircularStaticPool" WeaponLayerArrayLayerCircularStaticPool)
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
(var CircularIndexUtil (java_lazy "org.allbinary.util.CircularIndexUtil"))
(var WeaponLayer (java_lazy "org.allbinary.game.layer.weapon.WeaponLayer"))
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
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set WeaponLayerArrayLayerCircularStaticPool.__index WeaponLayerArrayLayerCircularStaticPool)
(set WeaponLayerArrayLayerCircularStaticPool.className "WeaponLayerArrayLayerCircularStaticPool")
(set WeaponLayerArrayLayerCircularStaticPool.javaClassName "org.allbinary.game.layer.weapon.WeaponLayerArrayLayerCircularStaticPool")
(fn WeaponLayerArrayLayerCircularStaticPool._init_fields [self]
  (set self.MAX_pWeaponLayerArrayLayerCircularStaticPool 5)
  (set self.circularIndexUtil_pWeaponLayerArrayLayerCircularStaticPool (CircularIndexUtil.createInstance self.MAX_pWeaponLayerArrayLayerCircularStaticPool))
  (set self.WEAPONLAYER_ARRAY_pWeaponLayerArrayLayerCircularStaticPool (java_new_array nil (- (band (+ (* self.MAX_pWeaponLayerArrayLayerCircularStaticPool 2) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.TWO_WEAPONLAYER_ARRAY_pWeaponLayerArrayLayerCircularStaticPool (java_new_array nil self.MAX_pWeaponLayerArrayLayerCircularStaticPool))
  (set self.THREE_WEAPONLAYER_ARRAY_pWeaponLayerArrayLayerCircularStaticPool (java_new_array nil self.MAX_pWeaponLayerArrayLayerCircularStaticPool)))
(fn WeaponLayerArrayLayerCircularStaticPool._jinit [self]
  (WeaponLayerArrayLayerCircularStaticPool._init_fields self)
  self)
(fn WeaponLayerArrayLayerCircularStaticPool.new []
  (WeaponLayerArrayLayerCircularStaticPool._jinit (setmetatable {} WeaponLayerArrayLayerCircularStaticPool)))
(fn WeaponLayerArrayLayerCircularStaticPool.getInstance []
  WeaponLayerArrayLayerCircularStaticPool.instance_f)
(fn WeaponLayerArrayLayerCircularStaticPool.init [self]
  (for [index 0 (- self.MAX_pWeaponLayerArrayLayerCircularStaticPool 1)]
    (tset self.WEAPONLAYER_ARRAY_pWeaponLayerArrayLayerCircularStaticPool (+ index 1) (java_new_array nil 1))
    (tset self.TWO_WEAPONLAYER_ARRAY_pWeaponLayerArrayLayerCircularStaticPool (+ index 1) (java_new_array nil 2))
    (tset self.THREE_WEAPONLAYER_ARRAY_pWeaponLayerArrayLayerCircularStaticPool (+ index 1) (java_new_array nil 3)))
  (set self.WEAPONLAYER_ARRAY_pWeaponLayerArrayLayerCircularStaticPool self.WEAPONLAYER_ARRAY_pWeaponLayerArrayLayerCircularStaticPool)
  (set self.TWO_WEAPONLAYER_ARRAY_pWeaponLayerArrayLayerCircularStaticPool self.TWO_WEAPONLAYER_ARRAY_pWeaponLayerArrayLayerCircularStaticPool)
  (set self.THREE_WEAPONLAYER_ARRAY_pWeaponLayerArrayLayerCircularStaticPool self.THREE_WEAPONLAYER_ARRAY_pWeaponLayerArrayLayerCircularStaticPool))
(fn WeaponLayerArrayLayerCircularStaticPool.getWeaponLayerArrays [self size]
  (if (rawequal size 1)
    (do
      self.WEAPONLAYER_ARRAY_pWeaponLayerArrayLayerCircularStaticPool) (rawequal size 2)
    (do
      self.TWO_WEAPONLAYER_ARRAY_pWeaponLayerArrayLayerCircularStaticPool) (rawequal size 3)
    (do
      self.THREE_WEAPONLAYER_ARRAY_pWeaponLayerArrayLayerCircularStaticPool)
    (do
      (error ((. (require "java.lang.RuntimeException") "new")) 0)
      (values))))
(fn WeaponLayerArrayLayerCircularStaticPool.getInstanceArray [self size]
  (var weaponLayerArray (. (self:getWeaponLayerArrays size) (+ (self.circularIndexUtil_pWeaponLayerArrayLayerCircularStaticPool:getIndex) 1)))
  (self.circularIndexUtil_pWeaponLayerArrayLayerCircularStaticPool:next)
  weaponLayerArray)
(set WeaponLayerArrayLayerCircularStaticPool.instance_f (WeaponLayerArrayLayerCircularStaticPool.new))
WeaponLayerArrayLayerCircularStaticPool

