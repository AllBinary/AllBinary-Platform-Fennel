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
(var GameInfo {})
(tset package.loaded "org.allbinary.game.GameInfo" GameInfo)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var GameInfoData (java_lazy "org.allbinary.game.GameInfoData"))
(var GameMode (java_lazy "org.allbinary.game.GameMode"))
(var GameType (java_lazy "org.allbinary.game.GameType"))
(var GameTypeFactory (java_lazy "org.allbinary.game.GameTypeFactory"))
(var PlayerType (java_lazy "org.allbinary.game.PlayerType"))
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
(set GameInfo.__index GameInfo)
(set GameInfo.className "GameInfo")
(set GameInfo.javaClassName "org.allbinary.game.GameInfo")
(fn GameInfo._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.gameInfoData (GameInfoData.getInstance))
  (if (= self.gameType nil)
    (do
      (set self.gameType nil)))
  (if (= self.gameMode nil)
    (do
      (set self.gameMode nil)))
  (if (= self.playerType nil)
    (do
      (set self.playerType nil)))
  (if (= self.highestLevel nil)
    (do
      (set self.highestLevel 0)))
  (if (= self.currentLevel nil)
    (do
      (set self.currentLevel 0)))
  (set self.NEW_LEVEL "New Level: ")
  (set self.SET_CURRENT_LEVEL "setCurrentLevel")
  (set self.NEXT_GAME_LEVEL "nextGameLevel"))
(fn GameInfo._jinit [self gameType gameMode playerType highestLevel currentLevel]
  (GameInfo._init_fields self)
  (set self.gameType gameType)
  (set self.gameMode gameMode)
  (self:setHighestLevel highestLevel)
  (set self.currentLevel currentLevel)
  (set self.playerType playerType)
  self)
(fn GameInfo.new [...]
  (var self (setmetatable {} GameInfo))
  (GameInfo._jinit self ...)
  self)
(fn GameInfo.getGameType [self]
  self.gameType)
(fn GameInfo.getGameMode [self]
  self.gameMode)
(fn GameInfo.getPlayerType [self]
  self.playerType)
(fn GameInfo.getHighestLevel [self]
  self.highestLevel)
(fn GameInfo.setHighestLevel [self highestLevel]
  (set self.highestLevel highestLevel))
(fn GameInfo.getCurrentLevel [self]
  self.currentLevel)
(fn GameInfo.setCurrentLevel [self currentLevel]
  (set self.currentLevel currentLevel)
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.NEW_LEVEL) "appendint" (self:getCurrentLevel))) self self.SET_CURRENT_LEVEL)
  (values))
(fn GameInfo.nextGameLevel [self]
  (if (< (self:getCurrentLevel) (self:getHighestLevel))
    (do
      (set self.currentLevel (+ self.currentLevel 1))))
  (self.logUtil:putF (tostring (: (: (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "NEXT")) "append" (. (CommonSeps.getInstance) "SPACE")) "append" self.NEW_LEVEL) "appendint" (self:getCurrentLevel))) self self.NEXT_GAME_LEVEL)
  (values))
(fn GameInfo.previousGameLevel [self]
  (if (> (self:getCurrentLevel) 1)
    (do
      (set self.currentLevel (- self.currentLevel 1)))))
(fn GameInfo.isLastLevel [self]
  (if (>= (self:getCurrentLevel) (self:getHighestLevel))
    (do
      true)
    (do
      false)))
(fn GameInfo.toHashtable [self]
  (var hashtable (: (StdUtil.getInstance) "createHashtable"))
  (hashtable:put self.gameInfoData.GAME_TYPE (tostring (self:getGameType)))
  (hashtable:put self.gameInfoData.GAME_MODE (tostring self.gameMode))
  (hashtable:put self.gameInfoData.PLAYER_TYPE (tostring self.playerType))
  (hashtable:put self.gameInfoData.HIGHEST_LEVEL (tostring (self:getHighestLevel)))
  (hashtable:put self.gameInfoData.CURRENT_LEVEL (tostring self.currentLevel))
  hashtable)
(fn GameInfo.toString [self]
  (var stringBuffer (StringMaker.new))
  (var commonSeps (CommonSeps.getInstance))
  (stringBuffer:append self.gameInfoData.GAME_TYPE)
  (stringBuffer:append commonSeps.EQUALS)
  (stringBuffer:append (tostring (self:getGameType)))
  (stringBuffer:append commonSeps.COMMA_SEP)
  (stringBuffer:append self.gameInfoData.GAME_MODE)
  (stringBuffer:append commonSeps.EQUALS)
  (stringBuffer:append (tostring self.gameMode))
  (stringBuffer:append commonSeps.COMMA_SEP)
  (stringBuffer:append self.gameInfoData.PLAYER_TYPE)
  (stringBuffer:append commonSeps.EQUALS)
  (stringBuffer:append (: (StringUtil.getInstance) "toString" self.playerType))
  (stringBuffer:append commonSeps.COMMA_SEP)
  (stringBuffer:append self.gameInfoData.HIGHEST_LEVEL)
  (stringBuffer:append commonSeps.EQUALS)
  (stringBuffer:appendint (self:getHighestLevel))
  (stringBuffer:append commonSeps.COMMA_SEP)
  (stringBuffer:append self.gameInfoData.CURRENT_LEVEL)
  (stringBuffer:append commonSeps.EQUALS)
  (stringBuffer:appendint self.currentLevel)
  (tostring stringBuffer))
(do
  (set GameInfo.__tostring (fn [self]
      (self:toString))))
(set GameInfo.NONE (GameInfo.new (. (GameTypeFactory.getInstance) "NONE") GameMode.NONE (. (PlayerTypesFactory.getInstance) "PLAYER_TYPE_ONE") (- 1) (- 1)))
(set GameInfo.LEVEL_NAME "LEVEL")
GameInfo

