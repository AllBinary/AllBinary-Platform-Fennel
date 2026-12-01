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
;; package org.allbinary.game.displayable.canvas
(var EndGameInfo {})
(tset package.loaded "org.allbinary.game.displayable.canvas.EndGameInfo" EndGameInfo)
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
(var MyCanvas (java_lazy "org.allbinary.graphics.displayable.MyCanvas"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set EndGameInfo.__index EndGameInfo)
(set EndGameInfo.className "EndGameInfo")
(set EndGameInfo.javaClassName "org.allbinary.game.displayable.canvas.EndGameInfo")
(fn EndGameInfo._init_fields [self]
  (set self.NORMAL_GAME_OVER_WIN "You Won")
  (set self.TEASER_DEMO_GAME_END_LAST_LEVEL "End of Demo.")
  (set self.TEASER_DEMO_GAME_END "Demo Game Over.")
  (set self.gameOverStr (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.winStr self.gameOverStr))
(fn EndGameInfo._jinit [self]
  (EndGameInfo._init_fields self)
  self)
(fn EndGameInfo.new []
  (EndGameInfo._jinit (setmetatable {} EndGameInfo)))
(fn EndGameInfo.update [self gameInfo myCanvas]
  (if (gameInfo:isLastLevel)
    (do
      (self:setWinStr self.TEASER_DEMO_GAME_END_LAST_LEVEL)
      (self:setGameOverStr self.TEASER_DEMO_GAME_END_LAST_LEVEL))
    (do
      (self:setWinStr self.NORMAL_GAME_OVER_WIN)
      (self:setGameOverStr self.TEASER_DEMO_GAME_END))))
(fn EndGameInfo.getGameOverStr [self]
  self.gameOverStr)
(fn EndGameInfo.setGameOverStr [self gameOverStr]
  (set self.gameOverStr gameOverStr))
(fn EndGameInfo.getWinStr [self]
  self.winStr)
(fn EndGameInfo.setWinStr [self winStr]
  (set self.winStr winStr))
EndGameInfo

