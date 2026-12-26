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
(set InputAutomationConfiguration.__index InputAutomationConfiguration)
(set InputAutomationConfiguration.className "InputAutomationConfiguration")
(set InputAutomationConfiguration.javaClassName "org.allbinary.input.automation.configuration.InputAutomationConfiguration")
(fn InputAutomationConfiguration._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.installed_pInputAutomationConfiguration nil)
    (do
      (set self.installed_pInputAutomationConfiguration false)))
  (if (= self.inputAutomationModuleConfigurationList_pInputAutomationConfiguration nil)
    (do
      (set self.inputAutomationModuleConfigurationList_pInputAutomationConfiguration nil))))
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
  self.installed_pInputAutomationConfiguration)
(fn InputAutomationConfiguration.setInstalled [self installed]
  (set self.installed_pInputAutomationConfiguration installed)
  (self.logUtil:putF (.. "Installed: " ((. (require "allbinary_java") "to_string") installed)) self "setIntalled")
  (values))
(fn InputAutomationConfiguration.getInputAutomationModuleConfigurationList [self]
  self.inputAutomationModuleConfigurationList_pInputAutomationConfiguration)
(fn InputAutomationConfiguration.save [self]
  (var document (DomDocumentHelper.create))
  (var file (File.new InputAutomationConfiguration.FILENAME))
  (: (FileUtil.getInstance) "copy" (AbPath.new (file:getAbsolutePath) (. (StringUtil.getInstance) "EMPTY_STRING")) (AbPath.new (.. ((. (require "allbinary_java") "to_string") (file:getAbsolutePath)) ".bak.xml") (. (StringUtil.getInstance) "EMPTY_STRING")))
  (var jaxbContext (JAXBContext.newInstance InputAutomationConfiguration))
  (var marshaller (jaxbContext:createMarshaller))
  (marshaller:setProperty Marshaller.JAXB_FORMATTED_OUTPUT true)
  (marshaller:marshal self document)
  (DomDocumentFileHelper.save (FileWrapperUtil.wrapFile file) document)
  (values))
(set InputAutomationConfiguration.FILENAME "InputAutomationConfig.xml")
InputAutomationConfiguration

