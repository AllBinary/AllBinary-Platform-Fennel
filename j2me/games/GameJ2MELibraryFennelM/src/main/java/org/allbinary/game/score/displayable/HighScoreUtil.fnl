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
(set HighScoreUtil.__index HighScoreUtil)
(set HighScoreUtil.className "HighScoreUtil")
(set HighScoreUtil.javaClassName "org.allbinary.game.score.displayable.HighScoreUtil")
(set HighScoreUtil.java_implements " HighScoresResultsListener ")
(do
  (set HighScoreUtil.java_interfaces (fn []
      [HighScoresResultsListener])))
(fn HighScoreUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pHighScoreUtil (CommonStrings.getInstance))
  (if (= self.highScoresFactoryInterface_pHighScoreUtil nil)
    (do
      (set self.highScoresFactoryInterface_pHighScoreUtil nil)))
  (if (= self.highScoresArray_pHighScoreUtil nil)
    (do
      (set self.highScoresArray_pHighScoreUtil nil)))
  (if (= self.highScore_pHighScoreUtil nil)
    (do
      (set self.highScore_pHighScoreUtil nil)))
  (if (= self.abeClientInformation_pHighScoreUtil nil)
    (do
      (set self.abeClientInformation_pHighScoreUtil nil)))
  (if (= self.gameInfo_pHighScoreUtil nil)
    (do
      (set self.gameInfo_pHighScoreUtil nil)))
  (if (= self.highScoresHelper_pHighScoreUtil nil)
    (do
      (set self.highScoresHelper_pHighScoreUtil nil)))
  (set self.firstTime_pHighScoreUtil true))
(fn HighScoreUtil._jinit [self highScoresFactoryInterface highScoresHelper abeClientInformation gameInfo cmdListener name highScore]
  (HighScoreUtil._init_fields self)
  (set self.highScoresFactoryInterface_pHighScoreUtil highScoresFactoryInterface)
  (set self.highScoresHelper_pHighScoreUtil highScoresHelper)
  (set self.highScoresArray_pHighScoreUtil (self.highScoresHelper_pHighScoreUtil:getHighScoresArray))
  (set self.highScore_pHighScoreUtil highScore)
  (set self.abeClientInformation_pHighScoreUtil abeClientInformation)
  (set self.gameInfo_pHighScoreUtil gameInfo)
  self)
(fn HighScoreUtil.new [...]
  (var self (setmetatable {} HighScoreUtil))
  (HighScoreUtil._jinit self ...)
  self)
(fn HighScoreUtil.setHighScoresArray [self highScoresArray]
  (set self.highScoresArray_pHighScoreUtil highScoresArray)
  (set self.firstTime_pHighScoreUtil false)
  (self:saveHighScore)
  (values))
(fn HighScoreUtil.update [self name]
  (: (HighScoreNamePersistanceSingleton.getInstance) "save" self.abeClientInformation_pHighScoreUtil self.gameInfo_pHighScoreUtil name)
  (self.highScore_pHighScoreUtil:setName name)
  (values))
(fn HighScoreUtil.saveHighScore [self]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.commonStrings_pHighScoreUtil.START) "append" (: (StringUtil.getInstance) "toString" self.highScore_pHighScoreUtil))) self "saveHighScore")
  (var size (or self.highScoresArray_pHighScoreUtil.n (length self.highScoresArray_pHighScoreUtil)))
  (if (and self.firstTime_pHighScoreUtil (rawequal size 0))
    (do
      (self.logUtil:putF "Games canvas did not give us any HighScores" self "saveHighScore")
      (self.highScoresFactoryInterface_pHighScoreUtil:fetchHighScores self.gameInfo_pHighScoreUtil self)
      (values))
    (do
      (var highScores nil)
      (var highScoresAsString nil)
      (for [index 0 (- size 1)]
        (set highScores (. self.highScoresArray_pHighScoreUtil (+ index 1)))
        (highScores:addHighScore self.highScore_pHighScoreUtil)
        (set highScoresAsString ((. (require "allbinary_java") "to_string") highScores))
        (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Added/Adding Score: ") "append" highScoresAsString)) self "saveHighScore"))
      (self.highScoresHelper_pHighScoreUtil:setHighScoresArray self.highScoresArray_pHighScoreUtil)
      (values))))
(fn HighScoreUtil.submit [self myCanvas]
  (var commandListener (myCanvas:getCustomCommandListener))
  (commandListener:commandAction HighScoreUtil.SUBMIT_TEXTBOX_COMMAND myCanvas)
  (values))
(set HighScoreUtil.SUBMIT_TEXTBOX_COMMAND (Command.new "Submit" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
HighScoreUtil

