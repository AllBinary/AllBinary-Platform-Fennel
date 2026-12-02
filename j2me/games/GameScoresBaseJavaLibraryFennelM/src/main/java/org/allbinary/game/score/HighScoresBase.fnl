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
;; package org.allbinary.game.score
(var HighScoresBase {})
(tset package.loaded "org.allbinary.game.score.HighScoresBase" HighScoresBase)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var HighScoresFactoryInterface (require "org.allbinary.game.score.HighScoresFactoryInterface"))
(var HighScoresHelperBaseInterface (java_lazy "org.allbinary.game.score.HighScoresHelperBaseInterface"))
(var HighScoresResultsListener (java_lazy "org.allbinary.game.score.HighScoresResultsListener"))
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
(set HighScoresBase.__index HighScoresBase)
(set HighScoresBase.className "HighScoresBase")
(set HighScoresBase.javaClassName "org.allbinary.game.score.HighScoresBase")
(set HighScoresBase.java_implements " HighScoresFactoryInterface ")
(do
  (set HighScoresBase.java_interfaces (fn []
      [HighScoresFactoryInterface])))
(fn HighScoresBase._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance)))
(fn HighScoresBase._jinit [self]
  (HighScoresBase._init_fields self)
  self)
(fn HighScoresBase.new [...]
  (var self (setmetatable {} HighScoresBase))
  (HighScoresBase._jinit self ...)
  self)
(fn HighScoresBase.fetchHighScores [self gameInfo highScoresResultsListener]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn HighScoresBase.fetchHighScoresPreload [self gameInfo highScoresResultsListener preload]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn HighScoresBase.createHighScoresHelper [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
HighScoresBase

