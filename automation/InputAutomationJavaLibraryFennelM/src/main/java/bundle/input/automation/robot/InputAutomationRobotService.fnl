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
;; package bundle.input.automation.robot
(var InputAutomationRobotService {})
(tset package.loaded "bundle.input.automation.robot.InputAutomationRobotService" InputAutomationRobotService)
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
(var InputAutomationRobotServiceInterface (require "bundle.input.automation.robot.InputAutomationRobotServiceInterface"))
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
(set InputAutomationRobotService.__index InputAutomationRobotService)
(set InputAutomationRobotService.className "InputAutomationRobotService")
(set InputAutomationRobotService.javaClassName "bundle.input.automation.robot.InputAutomationRobotService")
(set InputAutomationRobotService.java_implements " InputAutomationRobotServiceInterface ")
(do
  (set InputAutomationRobotService.java_interfaces (fn []
      [InputAutomationRobotServiceInterface])))
(fn InputAutomationRobotService._init_fields [self]
  (if (= self.inputRobotInterfaceArray nil)
    (do
      (set self.inputRobotInterfaceArray nil))))
(fn InputAutomationRobotService._jinit [self inputRobotInterfaceArray]
  (InputAutomationRobotService._init_fields self)
  (self:setInputRobotInterfaceArray inputRobotInterfaceArray)
  self)
(fn InputAutomationRobotService.new [...]
  (var self (setmetatable {} InputAutomationRobotService))
  (InputAutomationRobotService._jinit self ...)
  self)
(fn InputAutomationRobotService.getInputRobotInterfaceArray [self]
  self.inputRobotInterfaceArray)
(fn InputAutomationRobotService.setInputRobotInterfaceArray [self inputRobotInterfaceArray]
  (set self.inputRobotInterfaceArray inputRobotInterfaceArray))
InputAutomationRobotService

