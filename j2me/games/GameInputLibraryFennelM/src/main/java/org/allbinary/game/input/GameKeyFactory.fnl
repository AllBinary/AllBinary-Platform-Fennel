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
(var GameKeyFactory {})
(tset package.loaded "org.allbinary.game.input.GameKeyFactory" GameKeyFactory)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var GameKey (java_lazy "org.allbinary.game.input.GameKey"))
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
(set GameKeyFactory.__index GameKeyFactory)
(set GameKeyFactory.className "GameKeyFactory")
(set GameKeyFactory.javaClassName "org.allbinary.game.input.GameKeyFactory")
(fn GameKeyFactory._init_fields [self]
  (set self.NONE (GameKey.new (- (band (+ (- (. (InputFactory.getInstance) "MAX") 1) 0x80000000) 0xFFFFFFFF) 0x80000000) "None"))
  (set self.UP (GameKey.new Canvas.UP (. (CommonPhoneStrings.getInstance) "UP")))
  (set self.DOWN (GameKey.new Canvas.DOWN (. (CommonPhoneStrings.getInstance) "DOWN")))
  (set self.LEFT (GameKey.new Canvas.LEFT (. (CommonPhoneStrings.getInstance) "LEFT")))
  (set self.RIGHT (GameKey.new Canvas.RIGHT (. (CommonPhoneStrings.getInstance) "RIGHT")))
  (set self.KEY_POUND (GameKey.new Canvas.KEY_POUND "POUND"))
  (set self.KEY_STAR (GameKey.new Canvas.KEY_STAR "STAR"))
  (set self.KEY_NUM0 (GameKey.new Canvas.KEY_NUM0 (. (CommonPhoneStrings.getInstance) "ZERO")))
  (set self.KEY_NUM1 (GameKey.new Canvas.KEY_NUM1 (. (CommonPhoneStrings.getInstance) "ONE")))
  (set self.KEY_NUM2 (GameKey.new Canvas.KEY_NUM2 (. (CommonPhoneStrings.getInstance) "TWO")))
  (set self.KEY_NUM3 (GameKey.new Canvas.KEY_NUM3 (. (CommonPhoneStrings.getInstance) "THREE")))
  (set self.KEY_NUM4 (GameKey.new Canvas.KEY_NUM4 (. (CommonPhoneStrings.getInstance) "FOUR")))
  (set self.KEY_NUM5 (GameKey.new Canvas.KEY_NUM5 (. (CommonPhoneStrings.getInstance) "FIVE")))
  (set self.KEY_NUM6 (GameKey.new Canvas.KEY_NUM6 (. (CommonPhoneStrings.getInstance) "SIX")))
  (set self.KEY_NUM7 (GameKey.new Canvas.KEY_NUM7 (. (CommonPhoneStrings.getInstance) "SEVEN")))
  (set self.KEY_NUM8 (GameKey.new Canvas.KEY_NUM8 (. (CommonPhoneStrings.getInstance) "EIGHT")))
  (set self.KEY_NUM9 (GameKey.new Canvas.KEY_NUM9 (. (CommonPhoneStrings.getInstance) "NINE")))
  (set self.GAME_A (GameKey.new Canvas.GAME_A "Game A"))
  (set self.GAME_B (GameKey.new Canvas.GAME_B "Game B"))
  (set self.GAME_C (GameKey.new Canvas.GAME_C "Game C"))
  (set self.GAME_D (GameKey.new Canvas.GAME_D "Game D"))
  (set self.FIRE (GameKey.new Canvas.FIRE (. (CommonPhoneStrings.getInstance) "FIRE")))
  (set self.LEVEL_DOWN (GameKey.new (- (band (+ (+ Canvas.KEY_NUM9 1) 0x80000000) 0xFFFFFFFF) 0x80000000) "Cheat Level Up"))
  (set self.LEVEL_UP (GameKey.new (- (band (+ (+ Canvas.KEY_NUM9 2) 0x80000000) 0xFFFFFFFF) 0x80000000) "Cheat Level Down")))
(fn GameKeyFactory._jinit [self]
  (GameKeyFactory._init_fields self)
  self)
(fn GameKeyFactory.new []
  (GameKeyFactory._jinit (setmetatable {} GameKeyFactory)))
(fn GameKeyFactory.getInstance []
  (if (rawequal GameKeyFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set GameKeyFactory.instance_f (GameKeyFactory.new))))
  GameKeyFactory.instance_f)
(set GameKeyFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
GameKeyFactory

