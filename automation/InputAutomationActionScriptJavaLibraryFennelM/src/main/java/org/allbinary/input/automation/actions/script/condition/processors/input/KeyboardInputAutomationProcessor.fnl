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
;; package org.allbinary.input.automation.actions.script.condition.processors.input
(var KeyboardInputAutomationProcessor {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardInputAutomationProcessor" KeyboardInputAutomationProcessor)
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
(var InputRobotInterface (java_lazy "org.allbinary.input.automation.robot.InputRobotInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var KeyboardActionScriptInputInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface"))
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
(fn java_sleep [milliseconds]
  (var finish (+ (os.clock) (/ milliseconds 1000)))
  (while (< (os.clock) finish) nil))
(set KeyboardInputAutomationProcessor.__index KeyboardInputAutomationProcessor)
(set KeyboardInputAutomationProcessor.className "KeyboardInputAutomationProcessor")
(set KeyboardInputAutomationProcessor.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardInputAutomationProcessor")
(fn KeyboardInputAutomationProcessor._jinit [self]
  self)
(fn KeyboardInputAutomationProcessor.new [...]
  (var self (setmetatable {} KeyboardInputAutomationProcessor))
  (KeyboardInputAutomationProcessor._jinit self ...)
  self)
(fn KeyboardInputAutomationProcessor.process [keyActionScriptInputInterface]
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (logUtil:putF (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "START")) ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") keyActionScriptInputInterface))) "KeyInputAutomationProcessor" commonStrings.PROCESS)
  (var inputRobotInterface (keyActionScriptInputInterface:getInputRobotInterface))
  (var integer (keyActionScriptInputInterface:getKeyArray))
  (if (rawequal (keyActionScriptInputInterface:getDelayBetweenKeys) 0)
    (do
      (for [index 0 (- (or (. (keyActionScriptInputInterface:getKeyArray) "n") (length (keyActionScriptInputInterface:getKeyArray))) 1)]
        (if (keyActionScriptInputInterface:isPress)
          (do
            (inputRobotInterface:keyPress (. integer (+ index 1))))))
      ((. (require "java.lang.Thread") "sleep") (keyActionScriptInputInterface:getTime))
      (for [index (- (or (. (keyActionScriptInputInterface:getKeyArray) "n") (length (keyActionScriptInputInterface:getKeyArray))) 1) 0 (- 1)]
        (if (keyActionScriptInputInterface:isRelease)
          (do
            (inputRobotInterface:keyRelease (. integer (+ index 1)))))))
    (do
      (for [index 0 (- (or (. (keyActionScriptInputInterface:getKeyArray) "n") (length (keyActionScriptInputInterface:getKeyArray))) 1)]
        (if (keyActionScriptInputInterface:isPress)
          (do
            (inputRobotInterface:keyPress (. integer (+ index 1)))))
        ((. (require "java.lang.Thread") "sleep") (keyActionScriptInputInterface:getTime))
        (if (keyActionScriptInputInterface:isRelease)
          (do
            (inputRobotInterface:keyRelease (. integer (+ index 1)))))
        (var timeHelper (TimeDelayHelper.new (keyActionScriptInputInterface:getDelayBetweenKeys)))
        (var toLong 0)
        (while (or (not (pick-values 1 (timeHelper:isTimeTNT))) (> toLong 6000))
          (set toLong (- (band (+ (+ toLong 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
          ((. (require "java.lang.Thread") "sleep") 50))))))
KeyboardInputAutomationProcessor

