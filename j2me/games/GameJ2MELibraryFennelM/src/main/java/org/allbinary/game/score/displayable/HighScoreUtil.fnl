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
;; package org.allbinary.game.score.displayable
(var HighScoreUtil {})
(tset package.loaded "org.allbinary.game.score.displayable.HighScoreUtil" HighScoreUtil)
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
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
(var HighScore (java_lazy "org.allbinary.game.score.HighScore"))
(var HighScoreNamePersistanceSingleton (java_lazy "org.allbinary.game.score.HighScoreNamePersistanceSingleton"))
(var HighScores (java_lazy "org.allbinary.game.score.HighScores"))
(var HighScoresFactoryInterface (java_lazy "org.allbinary.game.score.HighScoresFactoryInterface"))
(var HighScoresHelperBaseInterface (java_lazy "org.allbinary.game.score.HighScoresHelperBaseInterface"))
(var HighScoresResultsListener (java_lazy "org.allbinary.game.score.HighScoresResultsListener"))
(var MyCanvas (java_lazy "org.allbinary.graphics.displayable.MyCanvas"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set HighScoreUtil.__index HighScoreUtil)
(set HighScoreUtil.className "HighScoreUtil")
(set HighScoreUtil.javaClassName "org.allbinary.game.score.displayable.HighScoreUtil")
(set HighScoreUtil.java_implements " HighScoresResultsListener ")
(do
  (set HighScoreUtil.java_interfaces (fn []
      [HighScoresResultsListener])))
(fn HighScoreUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.highScoresFactoryInterface nil)
    (do
      (set self.highScoresFactoryInterface nil)))
  (if (= self.highScoresArray nil)
    (do
      (set self.highScoresArray nil)))
  (if (= self.highScore nil)
    (do
      (set self.highScore nil)))
  (if (= self.abeClientInformation nil)
    (do
      (set self.abeClientInformation nil)))
  (if (= self.gameInfo nil)
    (do
      (set self.gameInfo nil)))
  (if (= self.highScoresHelper nil)
    (do
      (set self.highScoresHelper nil)))
  (set self.firstTime true))
(fn HighScoreUtil._jinit [self highScoresFactoryInterface highScoresHelper abeClientInformation gameInfo cmdListener name highScore]
  (HighScoreUtil._init_fields self)
  (set self.highScoresFactoryInterface highScoresFactoryInterface)
  (set self.highScoresHelper highScoresHelper)
  (set self.highScoresArray (self.highScoresHelper:getHighScoresArray))
  (set self.highScore highScore)
  (set self.abeClientInformation abeClientInformation)
  (set self.gameInfo gameInfo)
  self)
(fn HighScoreUtil.new [...]
  (var self (setmetatable {} HighScoreUtil))
  (HighScoreUtil._jinit self ...)
  self)
(fn HighScoreUtil.setHighScoresArray [self highScoresArray]
  (set self.highScoresArray highScoresArray)
  (set self.firstTime false)
  (self:saveHighScore)
  (values))
(fn HighScoreUtil.update [self name]
  (: (HighScoreNamePersistanceSingleton.getInstance) "save" self.abeClientInformation self.gameInfo name)
  (self.highScore:setName name)
  (values))
(fn HighScoreUtil.saveHighScore [self]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.commonStrings.START) "append" (: (StringUtil.getInstance) "toString" self.highScore))) self "saveHighScore")
  (var size (or self.highScoresArray.n (length self.highScoresArray)))
  (if (and self.firstTime (rawequal size 0))
    (do
      (self.logUtil:putF "Games canvas did not give us any HighScores" self "saveHighScore")
      (self.highScoresFactoryInterface:fetchHighScores self.gameInfo self)
      (values))
    (do
      (var highScores nil)
      (var highScoresAsString nil)
      (for [index 0 (- size 1)]
        (set highScores (. self.highScoresArray (+ index 1)))
        (highScores:addHighScore self.highScore)
        (set highScoresAsString (tostring highScores))
        (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Added/Adding Score: ") "append" highScoresAsString)) self "saveHighScore"))
      (self.highScoresHelper:setHighScoresArray self.highScoresArray)
      (values))))
(fn HighScoreUtil.submit [self myCanvas]
  (var commandListener (myCanvas:getCustomCommandListener))
  (commandListener:commandAction HighScoreUtil.SUBMIT_TEXTBOX_COMMAND myCanvas)
  (values))
(set HighScoreUtil.SUBMIT_TEXTBOX_COMMAND (Command.new "Submit" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
HighScoreUtil

