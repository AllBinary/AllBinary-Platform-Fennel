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
(var GameKeyMappingFactory {})
(tset package.loaded "org.allbinary.game.input.GameKeyMappingFactory" GameKeyMappingFactory)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var GameKey (java_lazy "org.allbinary.game.input.GameKey"))
(var GameKeyFactory (java_lazy "org.allbinary.game.input.GameKeyFactory"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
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
(set GameKeyMappingFactory.__index GameKeyMappingFactory)
(set GameKeyMappingFactory.className "GameKeyMappingFactory")
(set GameKeyMappingFactory.javaClassName "org.allbinary.game.input.GameKeyMappingFactory")
(fn GameKeyMappingFactory._init_fields [self]
  (set self.intKeyToGameKey_pGameKeyMappingFactory (java_new_array nil (. (InputFactory.getInstance) "MAX"))))
(fn GameKeyMappingFactory.getInstance []
  (if (rawequal GameKeyMappingFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set GameKeyMappingFactory.instance_f (GameKeyMappingFactory.new))))
  GameKeyMappingFactory.instance_f)
(fn GameKeyMappingFactory._jinit [self]
  (GameKeyMappingFactory._init_fields self)
  (var gameKeyFactory (GameKeyFactory.getInstance))
  (self:setGameKey gameKeyFactory.NONE)
  (self:setGameKey gameKeyFactory.UP)
  (self:setGameKey gameKeyFactory.DOWN)
  (self:setGameKey gameKeyFactory.LEFT)
  (self:setGameKey gameKeyFactory.RIGHT)
  (self:setGameKey gameKeyFactory.KEY_POUND)
  (self:setGameKey gameKeyFactory.KEY_STAR)
  (self:setGameKey gameKeyFactory.KEY_NUM0)
  (self:setGameKey gameKeyFactory.KEY_NUM1)
  (self:setGameKey gameKeyFactory.KEY_NUM2)
  (self:setGameKey gameKeyFactory.KEY_NUM3)
  (self:setGameKey gameKeyFactory.KEY_NUM4)
  (self:setGameKey gameKeyFactory.KEY_NUM5)
  (self:setGameKey gameKeyFactory.KEY_NUM6)
  (self:setGameKey gameKeyFactory.KEY_NUM7)
  (self:setGameKey gameKeyFactory.KEY_NUM8)
  (self:setGameKey gameKeyFactory.KEY_NUM9)
  (self:setGameKey gameKeyFactory.GAME_A)
  (self:setGameKey gameKeyFactory.GAME_B)
  (self:setGameKey gameKeyFactory.GAME_C)
  (self:setGameKey gameKeyFactory.GAME_D)
  (self:setGameKey gameKeyFactory.FIRE)
  (self:setGameKey gameKeyFactory.LEVEL_DOWN)
  (self:setGameKey gameKeyFactory.LEVEL_UP)
  self)
(fn GameKeyMappingFactory.new [...]
  (var self (setmetatable {} GameKeyMappingFactory))
  (GameKeyMappingFactory._jinit self ...)
  self)
(fn GameKeyMappingFactory.getGameKey [self key]
  (. self.intKeyToGameKey_pGameKeyMappingFactory (+ key 1)))
(fn GameKeyMappingFactory.setGameKey [self gameKey]
  (do
    (var (java_a java_i) (values self.intKeyToGameKey_pGameKeyMappingFactory (gameKey:getId)))
    (tset java_a (+ java_i 1) gameKey)))
(set GameKeyMappingFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
GameKeyMappingFactory

