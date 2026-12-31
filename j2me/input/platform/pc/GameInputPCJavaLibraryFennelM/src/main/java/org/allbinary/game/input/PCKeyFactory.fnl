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
(var ABKeyEventWrapper (java_lazy "org.allbinary.game.input.ABKeyEventWrapper"))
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
  (set self.keyEventWrapper_pPCKeyFactory (ABKeyEventWrapper.getInstance))
  (set self.UNKNOWN (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_UNDEFINED "UNKNOWN"))
  (set self.ENTER (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_ENTER "Enter"))
  (set self._A (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_A "A"))
  (set self._B (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_B "B"))
  (set self._C (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_C "C"))
  (set self._D (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_D "D"))
  (set self._E (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_E "E"))
  (set self._F (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_F "F"))
  (set self._G (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_G "G"))
  (set self._H (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_H "H"))
  (set self._I (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_I "I"))
  (set self._J (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_J "J"))
  (set self._K (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_K "K"))
  (set self._L (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_L "L"))
  (set self._M (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_M "M"))
  (set self._N (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_N "N"))
  (set self._O (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_O "O"))
  (set self._P (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_P "P"))
  (set self._Q (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_Q "Q"))
  (set self._R (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_R "R"))
  (set self._S (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_S "S"))
  (set self._T (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_T "T"))
  (set self._U (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_U "U"))
  (set self._V (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_V "V"))
  (set self._W (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_W "W"))
  (set self._X (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_X "X"))
  (set self._Y (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_Y "Y"))
  (set self._Z (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_Z "Z"))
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
  (set self.ZERO (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_0 (. (CommonPhoneStrings.getInstance) "ZERO")))
  (set self.ONE (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_1 (. (CommonPhoneStrings.getInstance) "ONE")))
  (set self.TWO (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_2 (. (CommonPhoneStrings.getInstance) "TWO")))
  (set self.THREE (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_3 (. (CommonPhoneStrings.getInstance) "THREE")))
  (set self.FOUR (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_4 (. (CommonPhoneStrings.getInstance) "FOUR")))
  (set self.FIVE (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_5 (. (CommonPhoneStrings.getInstance) "FIVE")))
  (set self.SIX (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_6 (. (CommonPhoneStrings.getInstance) "SIX")))
  (set self.SEVEN (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_7 (. (CommonPhoneStrings.getInstance) "SEVEN")))
  (set self.EIGHT (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_8 (. (CommonPhoneStrings.getInstance) "EIGHT")))
  (set self.NINE (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_9 (. (CommonPhoneStrings.getInstance) "NINE")))
  (set self.DPAD_UP (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_UP (. (CommonPhoneStrings.getInstance) "UP")))
  (set self.DPAD_DOWN (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_DOWN (. (CommonPhoneStrings.getInstance) "DOWN")))
  (set self.DPAD_LEFT (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_LEFT (. (CommonPhoneStrings.getInstance) "LEFT")))
  (set self.DPAD_RIGHT (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_RIGHT (. (CommonPhoneStrings.getInstance) "RIGHT")))
  (set self.DPAD_UP2 self.DPAD_UP)
  (set self.DPAD_DOWN2 self.DPAD_DOWN)
  (set self.DPAD_LEFT2 self.DPAD_LEFT)
  (set self.DPAD_RIGHT2 self.DPAD_RIGHT)
  (set self.COMMA (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_COMMA "COMMA"))
  (set self.SPACE (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_SPACE "SPACE"))
  (set self.DEL (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_DELETE "DEL"))
  (set self.STAR (PCGameKey.new 42 (. (CommonPhoneStrings.getInstance) "STAR")))
  (set self.QUESTION (PCGameKey.new 47 "?"))
  (set self.PERIOD (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_PERIOD (. (CommonSeps.getInstance) "PERIOD")))
  (set self.ESCAPE (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_ESCAPE "Esc"))
  (set self.BACK_SPACE (PCGameKey.new self.keyEventWrapper_pPCKeyFactory.VK_BACK_SPACE "Backspace")))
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

