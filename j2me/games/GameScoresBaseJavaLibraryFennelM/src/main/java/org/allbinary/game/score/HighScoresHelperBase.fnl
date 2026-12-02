;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.game.score
(var HighScoresHelperBase {})
(tset package.loaded "org.allbinary.game.score.HighScoresHelperBase" HighScoresHelperBase)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var HighScoresHelperBaseInterface (require "org.allbinary.game.score.HighScoresHelperBaseInterface"))
(var HighScores (java_lazy "org.allbinary.game.score.HighScores"))
(var LastFetchHighScoresFactory (java_lazy "org.allbinary.game.score.LastFetchHighScoresFactory"))
(var NullHighScoresSingletonFactory (java_lazy "org.allbinary.game.score.NullHighScoresSingletonFactory"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set HighScoresHelperBase.__index HighScoresHelperBase)
(set HighScoresHelperBase.className "HighScoresHelperBase")
(set HighScoresHelperBase.javaClassName "org.allbinary.game.score.HighScoresHelperBase")
(set HighScoresHelperBase.java_implements " HighScoresHelperBaseInterface ")
(do
  (set HighScoresHelperBase.java_interfaces (fn []
      [HighScoresHelperBaseInterface])))
(fn HighScoresHelperBase._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.highScoresArrayP (. (LastFetchHighScoresFactory.getInstance) "highScoresArray")))
(fn HighScoresHelperBase._jinit [self]
  (HighScoresHelperBase._init_fields self)
  self)
(fn HighScoresHelperBase.new []
  (HighScoresHelperBase._jinit (setmetatable {} HighScoresHelperBase)))
(fn HighScoresHelperBase.setHighScoresArray [self highScoresArrayP]
  (if (not (rawequal highScoresArrayP nil))
    (do
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" commonStrings.START) "appendint" (or highScoresArrayP.n (length highScoresArrayP)))) self "setHighScoresArray"))
    (do
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:putF commonStrings.START self "setHighScoresArray")))
  (set self.highScoresArrayP highScoresArrayP))
(fn HighScoresHelperBase.getNextHighScores [self]
  (NullHighScoresSingletonFactory.getInstance))
(fn HighScoresHelperBase.isAnyHighScores [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn HighScoresHelperBase.setSelectedHighScores [self selectedHighScores] nil)
(fn HighScoresHelperBase.getSelectedHighScores [self]
  (NullHighScoresSingletonFactory.getInstance))
(fn HighScoresHelperBase.getHighScoresArray [self]
  self.highScoresArrayP)
(fn HighScoresHelperBase.selectHighScores [self] nil)
HighScoresHelperBase

