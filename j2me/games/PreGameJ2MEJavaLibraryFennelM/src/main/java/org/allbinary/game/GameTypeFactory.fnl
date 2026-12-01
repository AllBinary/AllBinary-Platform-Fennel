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
;; package org.allbinary.game
(var GameTypeFactory {})
(tset package.loaded "org.allbinary.game.GameTypeFactory" GameTypeFactory)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var GameType (java_lazy "org.allbinary.game.GameType"))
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
(set GameTypeFactory.__index GameTypeFactory)
(set GameTypeFactory.className "GameTypeFactory")
(set GameTypeFactory.javaClassName "org.allbinary.game.GameTypeFactory")
(fn GameTypeFactory._init_fields [self]
  (set self.NULL_GAME_TYPE_ARRAY (java_new_array nil 0))
  (set self.NONE (GameType.new (. (StringUtil.getInstance) "NULL_STRING")))
  (set self.SINGLE_PLAYER (GameType.new "Single Player"))
  (set self.MULTI_PLAYER (GameType.new "Multi Player"))
  (set self.BOT (GameType.new "Artificial Player")))
(fn GameTypeFactory._jinit [self]
  (GameTypeFactory._init_fields self)
  self)
(fn GameTypeFactory.new []
  (GameTypeFactory._jinit (setmetatable {} GameTypeFactory)))
(fn GameTypeFactory.getInstance []
  GameTypeFactory.instance_f)
(set GameTypeFactory.instance_f (GameTypeFactory.new))
GameTypeFactory

