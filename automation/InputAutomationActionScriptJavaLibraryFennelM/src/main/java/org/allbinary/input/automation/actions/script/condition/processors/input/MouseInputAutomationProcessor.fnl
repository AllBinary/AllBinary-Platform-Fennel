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
(var MouseInputAutomationProcessor {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.MouseInputAutomationProcessor" MouseInputAutomationProcessor)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var MouseActionScriptInputInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputInterface"))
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
(set MouseInputAutomationProcessor.__index MouseInputAutomationProcessor)
(set MouseInputAutomationProcessor.className "MouseInputAutomationProcessor")
(set MouseInputAutomationProcessor.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.MouseInputAutomationProcessor")
(fn MouseInputAutomationProcessor._jinit [self]
  self)
(fn MouseInputAutomationProcessor.new [...]
  (var self (setmetatable {} MouseInputAutomationProcessor))
  (MouseInputAutomationProcessor._jinit self ...)
  self)
(fn MouseInputAutomationProcessor.process [mouseActionScriptInputInterface]
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (logUtil:putF (tostring (: (: (: (: (StringMaker.new) "append" "Start - Processing Mouse Input at: ") "append" (tostring (mouseActionScriptInputInterface:getPoint))) "append" " clicks: ") "appendint" (java_int (mouseActionScriptInputInterface:getButtonClicks)))) "MouseInputAutomationProcessor" commonStrings.PROCESS)
  (var inputRobotInterface (mouseActionScriptInputInterface:getInputRobotInterface))
  (if (and (not (rawequal (. (mouseActionScriptInputInterface:getPoint) "x") (- 1))) (not (rawequal (. (mouseActionScriptInputInterface:getPoint) "y") (- 1))))
    (do
      (inputRobotInterface:mouseMove (mouseActionScriptInputInterface:getPoint))))
  ((. (require "java.lang.Thread") "sleep") (mouseActionScriptInputInterface:getTime))
  (if (not (rawequal (mouseActionScriptInputInterface:getButtonClicks) 0))
    (do
      (inputRobotInterface:mousePress (mouseActionScriptInputInterface:getButtonClicks))
      ((. (require "java.lang.Thread") "sleep") (mouseActionScriptInputInterface:getTime))
      (inputRobotInterface:mouseRelease (mouseActionScriptInputInterface:getButtonClicks))))
  ((. (require "java.lang.Thread") "sleep") (mouseActionScriptInputInterface:getTime))
  (values))
MouseInputAutomationProcessor

