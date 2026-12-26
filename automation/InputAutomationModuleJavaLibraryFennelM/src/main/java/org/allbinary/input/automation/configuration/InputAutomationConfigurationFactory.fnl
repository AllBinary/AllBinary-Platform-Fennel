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
;; package org.allbinary.input.automation.configuration
(var InputAutomationConfigurationFactory {})
(tset package.loaded "org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory" InputAutomationConfigurationFactory)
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
(var File (java_lazy "java.io.File"))
(var FileInputStream (java_lazy "java.io.FileInputStream"))
(var List (java_lazy "java.util.List"))
(var JAXBContext (java_lazy "javax.xml.bind.JAXBContext"))
(var JAXBElement (java_lazy "javax.xml.bind.JAXBElement"))
(var Unmarshaller (java_lazy "javax.xml.bind.Unmarshaller"))
(var StreamSource (java_lazy "javax.xml.transform.stream.StreamSource"))
(var InputAutomationModuleConfiguration (java_lazy "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var InputAutomationConfiguration (java_lazy "org.allbinary.input.automation.configuration.InputAutomationConfiguration"))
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
(set InputAutomationConfigurationFactory.__index InputAutomationConfigurationFactory)
(set InputAutomationConfigurationFactory.className "InputAutomationConfigurationFactory")
(set InputAutomationConfigurationFactory.javaClassName "org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory")
(fn InputAutomationConfigurationFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.inputAutomationConfiguration nil))
(fn InputAutomationConfigurationFactory.getInstance []
  InputAutomationConfigurationFactory.instance_f)
(fn InputAutomationConfigurationFactory._jinit [self]
  (InputAutomationConfigurationFactory._init_fields self)
  self)
(fn InputAutomationConfigurationFactory.new [...]
  (var self (setmetatable {} InputAutomationConfigurationFactory))
  (InputAutomationConfigurationFactory._jinit self ...)
  self)
(fn InputAutomationConfigurationFactory.init [self abeClientInformation]
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (var INPUT_AUTOMATION_CONFIGURATION "InputAutomationConfiguration")
  (var file (InputAutomationConfiguration.getFile))
  (if (file:isFile)
    (do
      (logUtil:putF "LoadingConfiguration" INPUT_AUTOMATION_CONFIGURATION commonStrings.INIT)
      (var jaxbContext (JAXBContext.newInstance InputAutomationConfiguration))
      (var unmarshaller (jaxbContext:createUnmarshaller))
      (var root (unmarshaller:unmarshal (StreamSource.new (FileInputStream.new file)) InputAutomationConfiguration))
      (set self.inputAutomationConfiguration (root:getValue))
      (var inputAutomationModuleConfigurationList (self.inputAutomationConfiguration:getInputAutomationModuleConfigurationList))
      (logUtil:putF (.. "isInstalled: " (.. ((. (require "allbinary_java") "to_string") (self.inputAutomationConfiguration:isInstalled)) (.. " inputAutomationModuleConfigurationList: " ((. (require "allbinary_java") "to_string") inputAutomationModuleConfigurationList)))) INPUT_AUTOMATION_CONFIGURATION commonStrings.INIT)
      (if (not (rawequal inputAutomationModuleConfigurationList nil))
        (do
          (var size (inputAutomationModuleConfigurationList:size))
          (var inputAutomationModuleConfiguration nil)
          (for [index 0 (- size 1)]
            (set inputAutomationModuleConfiguration (inputAutomationModuleConfigurationList:get index))
            (inputAutomationModuleConfiguration:init abeClientInformation))))
      (logUtil:putF "LoadedConfiguration" INPUT_AUTOMATION_CONFIGURATION commonStrings.INIT))
    (do
      (logUtil:putF "New Configuration" INPUT_AUTOMATION_CONFIGURATION commonStrings.INIT)
      (set self.inputAutomationConfiguration (InputAutomationConfiguration.new)))))
(set InputAutomationConfigurationFactory.instance_f (InputAutomationConfigurationFactory.new))
InputAutomationConfigurationFactory

