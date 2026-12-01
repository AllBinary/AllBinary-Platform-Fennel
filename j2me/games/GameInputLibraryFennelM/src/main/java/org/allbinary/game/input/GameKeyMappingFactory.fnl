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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var GameKey (java_lazy "org.allbinary.game.input.GameKey"))
(var GameKeyFactory (java_lazy "org.allbinary.game.input.GameKeyFactory"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set GameKeyMappingFactory.__index GameKeyMappingFactory)
(set GameKeyMappingFactory.className "GameKeyMappingFactory")
(set GameKeyMappingFactory.javaClassName "org.allbinary.game.input.GameKeyMappingFactory")
(fn GameKeyMappingFactory._init_fields [self]
  (set self.intKeyToGameKey (java_new_array nil (. (InputFactory.getInstance) "MAX"))))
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
  (. self.intKeyToGameKey (+ key 1)))
(fn GameKeyMappingFactory.setGameKey [self gameKey]
  (tset self.intKeyToGameKey (+ (gameKey:getId) 1) gameKey))
(set GameKeyMappingFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
GameKeyMappingFactory

