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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var HighScoreCommandsBaseFactory {})
(tset package.loaded "org.allbinary.game.score.HighScoreCommandsBaseFactory" HighScoreCommandsBaseFactory)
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
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
(set HighScoreCommandsBaseFactory.__index HighScoreCommandsBaseFactory)
(set HighScoreCommandsBaseFactory.className "HighScoreCommandsBaseFactory")
(set HighScoreCommandsBaseFactory.javaClassName "org.allbinary.game.score.HighScoreCommandsBaseFactory")
(fn HighScoreCommandsBaseFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.HIGH_SCORE_COMMANDS nil)
    (do
      (set self.HIGH_SCORE_COMMANDS nil))))
(fn HighScoreCommandsBaseFactory._jinit [self HIGH_SCORE_COMMANDS]
  (HighScoreCommandsBaseFactory._init_fields self)
  (set self.HIGH_SCORE_COMMANDS HIGH_SCORE_COMMANDS)
  self)
(fn HighScoreCommandsBaseFactory.new [...]
  (var self (setmetatable {} HighScoreCommandsBaseFactory))
  (HighScoreCommandsBaseFactory._jinit self ...)
  self)
(fn HighScoreCommandsBaseFactory.isHighScoreCommand [self command]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (for [index (- (or self.HIGH_SCORE_COMMANDS.n (length self.HIGH_SCORE_COMMANDS)) 1) 0 (- 1) &until jf_ret_16]
    (if (rawequal command (. self.HIGH_SCORE_COMMANDS (+ index 1)))
      (do
        (set jf_ret_16 true) (set jf_val_16 true))))
  (if jf_ret_16 jf_val_16
    (do
    false)))
(fn HighScoreCommandsBaseFactory.getIndex [self command]
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (for [index (- (or self.HIGH_SCORE_COMMANDS.n (length self.HIGH_SCORE_COMMANDS)) 1) 0 (- 1) &until jf_ret_18]
    (if (rawequal command (. self.HIGH_SCORE_COMMANDS (+ index 1)))
      (do
        (set jf_ret_18 true) (set jf_val_18 index))))
  (if jf_ret_18 jf_val_18
    (do
    (error ((. (require "java.lang.Exception") "new") "No Such Command") 0)
    (values))))
HighScoreCommandsBaseFactory

