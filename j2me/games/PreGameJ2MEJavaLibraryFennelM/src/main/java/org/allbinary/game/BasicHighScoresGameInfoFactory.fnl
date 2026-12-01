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
(var BasicHighScoresGameInfoFactory {})
(tset package.loaded "org.allbinary.game.BasicHighScoresGameInfoFactory" BasicHighScoresGameInfoFactory)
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
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
(var GameMode (java_lazy "org.allbinary.game.GameMode"))
(var GameTypeFactory (java_lazy "org.allbinary.game.GameTypeFactory"))
(var PlayerTypesFactory (java_lazy "org.allbinary.game.PlayerTypesFactory"))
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
(set BasicHighScoresGameInfoFactory.__index BasicHighScoresGameInfoFactory)
(set BasicHighScoresGameInfoFactory.className "BasicHighScoresGameInfoFactory")
(set BasicHighScoresGameInfoFactory.javaClassName "org.allbinary.game.BasicHighScoresGameInfoFactory")
(fn BasicHighScoresGameInfoFactory._init_fields [self]
  (set self.MULTI_PLAYER_SERVER (GameInfo.new (. (GameTypeFactory.getInstance) "MULTI_PLAYER") GameMode.SERVER (. (PlayerTypesFactory.getInstance) "PLAYER_TYPE_ONE") 0 0))
  (set self.SINGLE_PLAYER_SERVER (GameInfo.new (. (GameTypeFactory.getInstance) "SINGLE_PLAYER") GameMode.SERVER (. (PlayerTypesFactory.getInstance) "PLAYER_TYPE_ONE") 0 0)))
(fn BasicHighScoresGameInfoFactory._jinit [self]
  (BasicHighScoresGameInfoFactory._init_fields self)
  self)
(fn BasicHighScoresGameInfoFactory.new []
  (BasicHighScoresGameInfoFactory._jinit (setmetatable {} BasicHighScoresGameInfoFactory)))
(fn BasicHighScoresGameInfoFactory.getInstance []
  BasicHighScoresGameInfoFactory.SINGLETON)
(set BasicHighScoresGameInfoFactory.SINGLETON (BasicHighScoresGameInfoFactory.new))
BasicHighScoresGameInfoFactory

