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
(var InputRobotInterface (java_lazy "org.allbinary.input.automation.robot.InputRobotInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var KeyboardActionScriptInputInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface"))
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
  (logUtil:putF (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "START")) ((. (require "allbinary_java") "to_string") (tostring keyActionScriptInputInterface))) "KeyInputAutomationProcessor" commonStrings.PROCESS)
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
          (set toLong (+ toLong 1))
          ((. (require "java.lang.Thread") "sleep") 50))))))
KeyboardInputAutomationProcessor

