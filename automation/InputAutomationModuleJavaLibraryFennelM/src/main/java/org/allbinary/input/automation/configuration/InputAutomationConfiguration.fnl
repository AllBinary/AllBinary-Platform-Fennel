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
(var InputAutomationConfiguration {})
(tset package.loaded "org.allbinary.input.automation.configuration.InputAutomationConfiguration" InputAutomationConfiguration)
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
(var List (java_lazy "java.util.List"))
(var JAXBContext (java_lazy "javax.xml.bind.JAXBContext"))
(var Marshaller (java_lazy "javax.xml.bind.Marshaller"))
(var XmlAccessType (java_lazy "javax.xml.bind.annotation.XmlAccessType"))
(var XmlAccessorType (java_lazy "javax.xml.bind.annotation.XmlAccessorType"))
(var XmlElement (java_lazy "javax.xml.bind.annotation.XmlElement"))
(var XmlRootElement (java_lazy "javax.xml.bind.annotation.XmlRootElement"))
(var XmlType (java_lazy "javax.xml.bind.annotation.XmlType"))
(var DomDocumentFileHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentFileHelper"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var InputAutomationModuleConfiguration (java_lazy "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var FileUtil (java_lazy "org.allbinary.logic.io.file.FileUtil"))
(var FileWrapperUtil (java_lazy "org.allbinary.logic.io.file.FileWrapperUtil"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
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
(set InputAutomationConfiguration.__index InputAutomationConfiguration)
(set InputAutomationConfiguration.className "InputAutomationConfiguration")
(set InputAutomationConfiguration.javaClassName "org.allbinary.input.automation.configuration.InputAutomationConfiguration")
(fn InputAutomationConfiguration._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.installed nil)
    (do
      (set self.installed false)))
  (if (= self.inputAutomationModuleConfigurationList nil)
    (do
      (set self.inputAutomationModuleConfigurationList nil))))
(fn InputAutomationConfiguration._jinit [self]
  (InputAutomationConfiguration._init_fields self)
  self)
(fn InputAutomationConfiguration.new [...]
  (var self (setmetatable {} InputAutomationConfiguration))
  (InputAutomationConfiguration._jinit self ...)
  self)
(fn InputAutomationConfiguration.getFile []
  (File.new InputAutomationConfiguration.FILENAME))
(fn InputAutomationConfiguration.isInstalled [self]
  self.installed)
(fn InputAutomationConfiguration.setInstalled [self installed]
  (set self.installed installed)
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Installed: ") ((. (require "allbinary_java") "to_string") installed)) self "setIntalled")
  (values))
(fn InputAutomationConfiguration.getInputAutomationModuleConfigurationList [self]
  self.inputAutomationModuleConfigurationList)
(fn InputAutomationConfiguration.save [self]
  (var document (DomDocumentHelper.create))
  (var file (File.new InputAutomationConfiguration.FILENAME))
  (: (FileUtil.getInstance) "copy" (AbPath.new (file:getAbsolutePath) (. (StringUtil.getInstance) "EMPTY_STRING")) (AbPath.new (.. ((. (require "allbinary_java") "to_string") (file:getAbsolutePath)) ((. (require "allbinary_java") "to_string") ".bak.xml")) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (var jaxbContext (JAXBContext.newInstance InputAutomationConfiguration))
  (var marshaller (jaxbContext:createMarshaller))
  (marshaller:setProperty Marshaller.JAXB_FORMATTED_OUTPUT true)
  (marshaller:marshal self document)
  (DomDocumentFileHelper.save (FileWrapperUtil.wrapFile file) document)
  (values))
(set InputAutomationConfiguration.FILENAME "InputAutomationConfig.xml")
InputAutomationConfiguration

