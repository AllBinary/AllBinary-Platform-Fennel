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
(var PCKeyFactory {})
(tset package.loaded "org.allbinary.game.input.PCKeyFactory" PCKeyFactory)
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
(var PositionStrings (java_lazy "org.allbinary.math.PositionStrings"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var Input (java_lazy "org.allbinary.game.input.Input"))
(var PCGameKey (java_lazy "org.allbinary.game.input.PCGameKey"))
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
(set PCKeyFactory.__index PCKeyFactory)
(set PCKeyFactory.className "PCKeyFactory")
(set PCKeyFactory.javaClassName "org.allbinary.game.input.PCKeyFactory")
(fn PCKeyFactory._init_fields [self]
  (set self.UNKNOWN (PCGameKey.new 254 "UNKNOWN"))
  (set self.ENTER (PCGameKey.new 13 "Enter"))
  (set self._A (PCGameKey.new 65 "A"))
  (set self._B (PCGameKey.new 66 "B"))
  (set self._C (PCGameKey.new 67 "C"))
  (set self._D (PCGameKey.new 68 "D"))
  (set self._E (PCGameKey.new 69 "E"))
  (set self._F (PCGameKey.new 70 "F"))
  (set self._G (PCGameKey.new 71 "G"))
  (set self._H (PCGameKey.new 72 "H"))
  (set self._I (PCGameKey.new 73 "I"))
  (set self._J (PCGameKey.new 74 "J"))
  (set self._K (PCGameKey.new 75 "K"))
  (set self._L (PCGameKey.new 76 "L"))
  (set self._M (PCGameKey.new 77 "M"))
  (set self._N (PCGameKey.new 78 "N"))
  (set self._O (PCGameKey.new 79 "O"))
  (set self._P (PCGameKey.new 80 "P"))
  (set self._Q (PCGameKey.new 81 "Q"))
  (set self._R (PCGameKey.new 82 "R"))
  (set self._S (PCGameKey.new 83 "S"))
  (set self._T (PCGameKey.new 84 "T"))
  (set self._U (PCGameKey.new 85 "U"))
  (set self._V (PCGameKey.new 86 "V"))
  (set self._W (PCGameKey.new 87 "W"))
  (set self._X (PCGameKey.new 88 "X"))
  (set self._Y (PCGameKey.new 89 "Y"))
  (set self._Z (PCGameKey.new 90 "Z"))
  (set self.a (PCGameKey.new 97 "a"))
  (set self.b (PCGameKey.new 98 "b"))
  (set self.c (PCGameKey.new 99 "c"))
  (set self.d (PCGameKey.new 100 "d"))
  (set self.e (PCGameKey.new 101 "e"))
  (set self.f (PCGameKey.new 102 "f"))
  (set self.g (PCGameKey.new 103 "g"))
  (set self.h (PCGameKey.new 104 "h"))
  (set self.i (PCGameKey.new 105 "i"))
  (set self.j (PCGameKey.new 106 "j"))
  (set self.k (PCGameKey.new 107 "k"))
  (set self.l (PCGameKey.new 108 "l"))
  (set self.m (PCGameKey.new 109 "m"))
  (set self.n (PCGameKey.new 110 "n"))
  (set self.o (PCGameKey.new 111 "o"))
  (set self.p (PCGameKey.new 112 "p"))
  (set self.q (PCGameKey.new 113 "q"))
  (set self.r (PCGameKey.new 114 "r"))
  (set self.s (PCGameKey.new 115 "s"))
  (set self.t (PCGameKey.new 116 "t"))
  (set self.u (PCGameKey.new 117 "u"))
  (set self.v (PCGameKey.new 118 "v"))
  (set self.w (PCGameKey.new 119 "w"))
  (set self.x (PCGameKey.new 120 (. (PositionStrings.getInstance) "X")))
  (set self.y (PCGameKey.new 121 (. (PositionStrings.getInstance) "Y")))
  (set self.z (PCGameKey.new 122 "z"))
  (set self.ZERO (PCGameKey.new 48 (. (CommonPhoneStrings.getInstance) "ZERO")))
  (set self.ONE (PCGameKey.new 49 (. (CommonPhoneStrings.getInstance) "ONE")))
  (set self.TWO (PCGameKey.new 50 (. (CommonPhoneStrings.getInstance) "TWO")))
  (set self.THREE (PCGameKey.new 51 (. (CommonPhoneStrings.getInstance) "THREE")))
  (set self.FOUR (PCGameKey.new 52 (. (CommonPhoneStrings.getInstance) "FOUR")))
  (set self.FIVE (PCGameKey.new 53 (. (CommonPhoneStrings.getInstance) "FIVE")))
  (set self.SIX (PCGameKey.new 54 (. (CommonPhoneStrings.getInstance) "SIX")))
  (set self.SEVEN (PCGameKey.new 55 (. (CommonPhoneStrings.getInstance) "SEVEN")))
  (set self.EIGHT (PCGameKey.new 56 (. (CommonPhoneStrings.getInstance) "EIGHT")))
  (set self.NINE (PCGameKey.new 57 (. (CommonPhoneStrings.getInstance) "NINE")))
  (set self.DPAD_UP (PCGameKey.new 38 (. (CommonPhoneStrings.getInstance) "UP")))
  (set self.DPAD_DOWN (PCGameKey.new 40 (. (CommonPhoneStrings.getInstance) "DOWN")))
  (set self.DPAD_LEFT (PCGameKey.new 37 (. (CommonPhoneStrings.getInstance) "LEFT")))
  (set self.DPAD_RIGHT (PCGameKey.new 39 (. (CommonPhoneStrings.getInstance) "RIGHT")))
  (set self.DPAD_UP2 self.DPAD_UP)
  (set self.DPAD_DOWN2 self.DPAD_DOWN)
  (set self.DPAD_LEFT2 self.DPAD_LEFT)
  (set self.DPAD_RIGHT2 self.DPAD_RIGHT)
  (set self.COMMA (PCGameKey.new 44 "COMMA"))
  (set self.SPACE (PCGameKey.new 32 "SPACE"))
  (set self.DEL (PCGameKey.new 46 "DEL"))
  (set self.STAR (PCGameKey.new 42 (. (CommonPhoneStrings.getInstance) "STAR")))
  (set self.QUESTION (PCGameKey.new 47 "?"))
  (set self.PERIOD (PCGameKey.new 46 (. (CommonSeps.getInstance) "PERIOD")))
  (set self.ESCAPE (PCGameKey.new 27 "Esc"))
  (set self.BACK_SPACE (PCGameKey.new 8 "Backspace")))
(fn PCKeyFactory._jinit [self]
  (PCKeyFactory._init_fields self)
  self)
(fn PCKeyFactory.new []
  (PCKeyFactory._jinit (setmetatable {} PCKeyFactory)))
(fn PCKeyFactory.getInstance []
  PCKeyFactory.SINGLETON)
(fn PCKeyFactory.isSubmission [self input]
  (if (rawequal input self.ENTER)
    (do
      true)
    (do
      false)))
(fn PCKeyFactory.isDelete [self input]
  (if (rawequal input self.DEL)
    (do
      true)
    (do
      false)))
(fn PCKeyFactory.isBackSpace [self input]
  (if (rawequal input self.BACK_SPACE)
    (do
      true)
    (do
      false)))
(fn PCKeyFactory.isUp [self input]
  (if (or (rawequal input self.DPAD_UP) (rawequal input self.DPAD_UP2))
    (do
      true)
    (do
      false)))
(fn PCKeyFactory.isDown [self input]
  (if (or (rawequal input self.DPAD_DOWN) (rawequal input self.DPAD_DOWN2))
    (do
      true)
    (do
      false)))
(fn PCKeyFactory.isLeft [self input]
  (if (or (rawequal input self.DPAD_LEFT) (rawequal input self.DPAD_LEFT2))
    (do
      true)
    (do
      false)))
(fn PCKeyFactory.isRight [self input]
  (if (or (rawequal input self.DPAD_RIGHT) (rawequal input self.DPAD_RIGHT2))
    (do
      true)
    (do
      false)))
(fn PCKeyFactory.isEnter [self input]
  (if (rawequal input self.ENTER)
    (do
      true)
    (do
      false)))
(set PCKeyFactory.SINGLETON (PCKeyFactory.new))
PCKeyFactory

