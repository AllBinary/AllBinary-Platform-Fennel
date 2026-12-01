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
      (logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "isInstalled: ") ((. (require "allbinary_java") "to_string") (self.inputAutomationConfiguration:isInstalled)))) ((. (require "allbinary_java") "to_string") " inputAutomationModuleConfigurationList: "))) ((. (require "allbinary_java") "to_string") inputAutomationModuleConfigurationList)) INPUT_AUTOMATION_CONFIGURATION commonStrings.INIT)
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

