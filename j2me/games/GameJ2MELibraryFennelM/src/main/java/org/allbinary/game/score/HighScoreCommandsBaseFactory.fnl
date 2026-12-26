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
(var HighScoreCommandsBaseFactory {})
(tset package.loaded "org.allbinary.game.score.HighScoreCommandsBaseFactory" HighScoreCommandsBaseFactory)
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
  (var jf_ret_23 false)
  (var jf_val_23 nil)
  (for [index (- (or self.HIGH_SCORE_COMMANDS.n (length self.HIGH_SCORE_COMMANDS)) 1) 0 (- 1) &until jf_ret_23]
    (if (rawequal command (. self.HIGH_SCORE_COMMANDS (+ index 1)))
      (do
        (set jf_ret_23 true) (set jf_val_23 true))))
  (if jf_ret_23 jf_val_23
    (do
    false)))
(fn HighScoreCommandsBaseFactory.getIndex [self command]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (for [index (- (or self.HIGH_SCORE_COMMANDS.n (length self.HIGH_SCORE_COMMANDS)) 1) 0 (- 1) &until jf_ret_25]
    (if (rawequal command (. self.HIGH_SCORE_COMMANDS (+ index 1)))
      (do
        (set jf_ret_25 true) (set jf_val_25 index))))
  (if jf_ret_25 jf_val_25
    (do
    (error ((. (require "java.lang.Exception") "new") "No Such Command") 0)
    (values))))
HighScoreCommandsBaseFactory

