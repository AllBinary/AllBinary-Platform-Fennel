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
(set GameInfo.__index GameInfo)
(set GameInfo.className "GameInfo")
(set GameInfo.javaClassName "org.allbinary.game.GameInfo")
(fn GameInfo._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.gameInfoData_pGameInfo (GameInfoData.getInstance))
  (if (= self.gameType_pGameInfo nil)
    (do
      (set self.gameType_pGameInfo nil)))
  (if (= self.gameMode_pGameInfo nil)
    (do
      (set self.gameMode_pGameInfo nil)))
  (if (= self.playerType_pGameInfo nil)
    (do
      (set self.playerType_pGameInfo nil)))
  (if (= self.highestLevel_pGameInfo nil)
    (do
      (set self.highestLevel_pGameInfo 0)))
  (if (= self.currentLevel_pGameInfo nil)
    (do
      (set self.currentLevel_pGameInfo 0)))
  (set self.NEW_LEVEL_pGameInfo "New Level: ")
  (set self.SET_CURRENT_LEVEL_pGameInfo "setCurrentLevel")
  (set self.NEXT_GAME_LEVEL_pGameInfo "nextGameLevel"))
(fn GameInfo._jinit [self gameType gameMode playerType highestLevel currentLevel]
  (GameInfo._init_fields self)
  (set self.gameType_pGameInfo gameType)
  (set self.gameMode_pGameInfo gameMode)
  (self:setHighestLevel highestLevel)
  (set self.currentLevel_pGameInfo currentLevel)
  (set self.playerType_pGameInfo playerType)
  self)
(fn GameInfo.new [...]
  (var self (setmetatable {} GameInfo))
  (GameInfo._jinit self ...)
  self)
(fn GameInfo.getGameType [self]
  self.gameType_pGameInfo)
(fn GameInfo.getGameMode [self]
  self.gameMode_pGameInfo)
(fn GameInfo.getPlayerType [self]
  self.playerType_pGameInfo)
(fn GameInfo.getHighestLevel [self]
  self.highestLevel_pGameInfo)
(fn GameInfo.setHighestLevel [self highestLevel]
  (set self.highestLevel_pGameInfo highestLevel))
(fn GameInfo.getCurrentLevel [self]
  self.currentLevel_pGameInfo)
(fn GameInfo.setCurrentLevel [self currentLevel]
  (set self.currentLevel_pGameInfo currentLevel)
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.NEW_LEVEL_pGameInfo) "appendint" (self:getCurrentLevel))) self self.SET_CURRENT_LEVEL_pGameInfo)
  (values))
(fn GameInfo.nextGameLevel [self]
  (if (< (self:getCurrentLevel) (self:getHighestLevel))
    (do
      (set self.currentLevel_pGameInfo (- (band (+ (+ self.currentLevel_pGameInfo 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "NEXT")) "append" (. (CommonSeps.getInstance) "SPACE")) "append" self.NEW_LEVEL_pGameInfo) "appendint" (self:getCurrentLevel))) self self.NEXT_GAME_LEVEL_pGameInfo)
  (values))
(fn GameInfo.previousGameLevel [self]
  (if (> (self:getCurrentLevel) 1)
    (do
      (set self.currentLevel_pGameInfo (- (band (+ (- self.currentLevel_pGameInfo 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
(fn GameInfo.isLastLevel [self]
  (if (>= (self:getCurrentLevel) (self:getHighestLevel))
    (do
      true)
    (do
      false)))
(fn GameInfo.toHashtable [self]
  (var hashtable (: (StdUtil.getInstance) "createHashtable"))
  (hashtable:put self.gameInfoData_pGameInfo.GAME_TYPE ((. (require "allbinary_java") "to_string") (self:getGameType)))
  (hashtable:put self.gameInfoData_pGameInfo.GAME_MODE ((. (require "allbinary_java") "to_string") self.gameMode_pGameInfo))
  (hashtable:put self.gameInfoData_pGameInfo.PLAYER_TYPE ((. (require "allbinary_java") "to_string") self.playerType_pGameInfo))
  (hashtable:put self.gameInfoData_pGameInfo.HIGHEST_LEVEL ((. (require "java.lang.Integer") "toString") (self:getHighestLevel)))
  (hashtable:put self.gameInfoData_pGameInfo.CURRENT_LEVEL ((. (require "java.lang.Integer") "toString") self.currentLevel_pGameInfo))
  hashtable)
(fn GameInfo.toString [self]
  (var stringBuffer (StringMaker.new))
  (var commonSeps (CommonSeps.getInstance))
  (stringBuffer:append self.gameInfoData_pGameInfo.GAME_TYPE)
  (stringBuffer:append commonSeps.EQUALS)
  (stringBuffer:append ((. (require "allbinary_java") "to_string") (self:getGameType)))
  (stringBuffer:append commonSeps.COMMA_SEP)
  (stringBuffer:append self.gameInfoData_pGameInfo.GAME_MODE)
  (stringBuffer:append commonSeps.EQUALS)
  (stringBuffer:append ((. (require "allbinary_java") "to_string") self.gameMode_pGameInfo))
  (stringBuffer:append commonSeps.COMMA_SEP)
  (stringBuffer:append self.gameInfoData_pGameInfo.PLAYER_TYPE)
  (stringBuffer:append commonSeps.EQUALS)
  (stringBuffer:append (: (StringUtil.getInstance) "toString" self.playerType_pGameInfo))
  (stringBuffer:append commonSeps.COMMA_SEP)
  (stringBuffer:append self.gameInfoData_pGameInfo.HIGHEST_LEVEL)
  (stringBuffer:append commonSeps.EQUALS)
  (stringBuffer:appendint (self:getHighestLevel))
  (stringBuffer:append commonSeps.COMMA_SEP)
  (stringBuffer:append self.gameInfoData_pGameInfo.CURRENT_LEVEL)
  (stringBuffer:append commonSeps.EQUALS)
  (stringBuffer:appendint self.currentLevel_pGameInfo)
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set GameInfo.__tostring (fn [self]
      (self:toString))))
(set GameInfo.NONE (GameInfo.new (. (GameTypeFactory.getInstance) "NONE") GameMode.NONE (. (PlayerTypesFactory.getInstance) "PLAYER_TYPE_ONE") (- 1) (- 1)))
(set GameInfo.LEVEL_NAME "LEVEL")
GameInfo

