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
;; package org.allbinary.game.input
(var J2MEKeyFactory {})
(tset package.loaded "org.allbinary.game.input.J2MEKeyFactory" J2MEKeyFactory)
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
(var GameKey (java_lazy "org.allbinary.game.input.GameKey"))
(var GameKeyFactory (java_lazy "org.allbinary.game.input.GameKeyFactory"))
(var Input (java_lazy "org.allbinary.game.input.Input"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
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
(set J2MEKeyFactory.__index J2MEKeyFactory)
(set J2MEKeyFactory.className "J2MEKeyFactory")
(set J2MEKeyFactory.javaClassName "org.allbinary.game.input.J2MEKeyFactory")
(fn J2MEKeyFactory._init_fields [self]
  (set self.gameKeyFactory_pJ2MEKeyFactory (GameKeyFactory.getInstance)))
(fn J2MEKeyFactory.getInstance []
  J2MEKeyFactory.instance_f)
(fn J2MEKeyFactory._jinit [self]
  (J2MEKeyFactory._init_fields self)
  self)
(fn J2MEKeyFactory.new [...]
  (var self (setmetatable {} J2MEKeyFactory))
  (J2MEKeyFactory._jinit self ...)
  self)
(fn J2MEKeyFactory.init [self]
  (var gameKeyArray [self.gameKeyFactory_pJ2MEKeyFactory.DOWN self.gameKeyFactory_pJ2MEKeyFactory.FIRE self.gameKeyFactory_pJ2MEKeyFactory.GAME_A self.gameKeyFactory_pJ2MEKeyFactory.GAME_B self.gameKeyFactory_pJ2MEKeyFactory.GAME_C self.gameKeyFactory_pJ2MEKeyFactory.GAME_D self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM0 self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM1 self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM2 self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM3 self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM4 self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM5 self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM6 self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM7 self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM8 self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM9 self.gameKeyFactory_pJ2MEKeyFactory.KEY_POUND self.gameKeyFactory_pJ2MEKeyFactory.KEY_STAR self.gameKeyFactory_pJ2MEKeyFactory.LEFT self.gameKeyFactory_pJ2MEKeyFactory.LEVEL_DOWN self.gameKeyFactory_pJ2MEKeyFactory.LEVEL_UP self.gameKeyFactory_pJ2MEKeyFactory.NONE self.gameKeyFactory_pJ2MEKeyFactory.RIGHT self.gameKeyFactory_pJ2MEKeyFactory.UP])
  (var inputFactory (InputFactory.getInstance))
  (do
    (var index (or gameKeyArray.n (length gameKeyArray)))
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (inputFactory:add (: (. gameKeyArray (+ index 1)) "getId") (. gameKeyArray (+ index 1))))))
(fn J2MEKeyFactory.isSubmission [self input]
  (if (rawequal input self.gameKeyFactory_pJ2MEKeyFactory.FIRE)
    (do
      true)
    (do
      false)))
(fn J2MEKeyFactory.isDelete [self input]
  (if (rawequal input self.gameKeyFactory_pJ2MEKeyFactory.GAME_D)
    (do
      true)
    (do
      false)))
(fn J2MEKeyFactory.isBackSpace [self input]
  false)
(fn J2MEKeyFactory.isUp [self input]
  (if (rawequal input self.gameKeyFactory_pJ2MEKeyFactory.UP)
    (do
      true)
    (do
      false)))
(fn J2MEKeyFactory.isDown [self input]
  (if (rawequal input self.gameKeyFactory_pJ2MEKeyFactory.DOWN)
    (do
      true)
    (do
      false)))
(fn J2MEKeyFactory.isLeft [self input]
  (if (rawequal input self.gameKeyFactory_pJ2MEKeyFactory.LEFT)
    (do
      true)
    (do
      false)))
(fn J2MEKeyFactory.isRight [self input]
  (if (rawequal input self.gameKeyFactory_pJ2MEKeyFactory.RIGHT)
    (do
      true)
    (do
      false)))
(fn J2MEKeyFactory.isEnter [self input]
  (if (rawequal input self.gameKeyFactory_pJ2MEKeyFactory.FIRE)
    (do
      true)
    (do
      false)))
(set J2MEKeyFactory.instance_f (J2MEKeyFactory.new))
J2MEKeyFactory

