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
(var ProfileActionScriptInputInterface {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputInterface" ProfileActionScriptInputInterface)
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
(var ProfileActionScriptProcessorInterface (require "org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface"))
(var InputRobotInterface (java_lazy "org.allbinary.input.automation.robot.InputRobotInterface"))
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
(set ProfileActionScriptInputInterface.__index ProfileActionScriptInputInterface)
(set ProfileActionScriptInputInterface.className "ProfileActionScriptInputInterface")
(set ProfileActionScriptInputInterface.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputInterface")
(setmetatable ProfileActionScriptInputInterface {"__index" ProfileActionScriptProcessorInterface})
(do
  (set ProfileActionScriptInputInterface.java_interfaces (fn []
      [ProfileActionScriptProcessorInterface])))
(fn ProfileActionScriptInputInterface.setInputRobotInterface [self inputRobotInterface]
  (error "abstract method setInputRobotInterface")
  (values))
(fn ProfileActionScriptInputInterface.getInputRobotInterface [self]
  (error "abstract method getInputRobotInterface")
  (values))
(fn ProfileActionScriptInputInterface.getTime [self]
  (error "abstract method getTime")
  (values))
(fn ProfileActionScriptInputInterface.setTime [self time]
  (error "abstract method setTime")
  (values))
ProfileActionScriptInputInterface

