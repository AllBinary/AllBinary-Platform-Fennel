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
;; package org.allbinary.input.automation.module.configuration
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var InputAutomationModuleConfiguration {})
(tset package.loaded "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration" InputAutomationModuleConfiguration)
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
(var XmlAccessType (java_lazy "javax.xml.bind.annotation.XmlAccessType"))
(var XmlAccessorType (java_lazy "javax.xml.bind.annotation.XmlAccessorType"))
(var XmlElement (java_lazy "javax.xml.bind.annotation.XmlElement"))
(var XmlRootElement (java_lazy "javax.xml.bind.annotation.XmlRootElement"))
(var XmlType (java_lazy "javax.xml.bind.annotation.XmlType"))
(var DynamicObjectData (java_lazy "org.allbinary.business.DynamicObjectData"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var InputAutomationData (java_lazy "org.allbinary.input.automation.InputAutomationData"))
(var InputAutomationModuleData (java_lazy "org.allbinary.input.automation.module.InputAutomationModuleData"))
(var InputAutomationModuleFactoryInterface (java_lazy "org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbeFactory (java_lazy "org.allbinary.logic.system.loader.AbeFactory"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_13 jf_val_13
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(set InputAutomationModuleConfiguration.__index InputAutomationModuleConfiguration)
(set InputAutomationModuleConfiguration.className "InputAutomationModuleConfiguration")
(set InputAutomationModuleConfiguration.javaClassName "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration")
(fn InputAutomationModuleConfiguration._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pInputAutomationModuleConfiguration (CommonStrings.getInstance))
  (if (= self.className_pInputAutomationModuleConfiguration nil)
    (do
      (set self.className_pInputAutomationModuleConfiguration nil)))
  (if (= self.name_f_pInputAutomationModuleConfiguration nil)
    (do
      (set self.name_f_pInputAutomationModuleConfiguration nil)))
  (if (= self.inputAutomationModuleInterface_pInputAutomationModuleConfiguration nil)
    (do
      (set self.inputAutomationModuleInterface_pInputAutomationModuleConfiguration nil))))
(fn InputAutomationModuleConfiguration._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (InputAutomationModuleConfiguration._new0 self ...)) (= count 2)
    (do
      (InputAutomationModuleConfiguration._new2 self ...)) (= count 3)
    (do
      (InputAutomationModuleConfiguration._new3 self ...)) (= count 1)
    (do
      (InputAutomationModuleConfiguration._new1 self ...))
    (do
      (error (.. "No constructor of InputAutomationModuleConfiguration takes " (.. count " arguments")))
      (values))))
(fn InputAutomationModuleConfiguration.new [...]
  (var self (setmetatable {} InputAutomationModuleConfiguration))
  (InputAutomationModuleConfiguration._jinit self ...)
  self)
(fn InputAutomationModuleConfiguration._new0 [self]
  (InputAutomationModuleConfiguration._init_fields self)
  self)
(fn InputAutomationModuleConfiguration._new2 [self abeClientInformation node]
  (InputAutomationModuleConfiguration._init_fields self)
  (self:init abeClientInformation node)
  self)
(fn InputAutomationModuleConfiguration._new3 [self abeClientInformation name className]
  (InputAutomationModuleConfiguration._init_fields self)
  (self:setName name)
  (self:setClassName className)
  (self:init abeClientInformation)
  self)
(fn InputAutomationModuleConfiguration._new1 [self inputAutomationModuleInterface]
  (InputAutomationModuleConfiguration._init_fields self)
  (self:setInputAutomationModuleInterface inputAutomationModuleInterface)
  (self:setClassName (or (. ((. (require "allbinary_java") "get_class") self.inputAutomationModuleInterface_pInputAutomationModuleConfiguration) "javaClassName") (. ((. (require "allbinary_java") "get_class") self.inputAutomationModuleInterface_pInputAutomationModuleConfiguration) "className")))
  self)
(fn InputAutomationModuleConfiguration.init_j2 [self abeClientInformation node]
  (var nodeList (node:getChildNodes))
  (if (not (rawequal nodeList nil))
    (do
      (var classNameNode (DomSearchHelper.getNode DynamicObjectData.NAME nodeList))
      (if (not (rawequal classNameNode nil))
        (do
          (self:setClassName (DomNodeHelper.getTextNodeValue classNameNode))
          (self:init abeClientInformation))
        (do
          (self.logUtil:putF "Class Node Null" self self.commonStrings_pInputAutomationModuleConfiguration.INIT))))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") InputAutomationData.NAME) " Node Has No Children") self "Contructor"))))
(fn InputAutomationModuleConfiguration.init_j1 [self abeClientInformation]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (.. "Name: " ((. (require "allbinary_java") "to_string") (self:getName))) self self.commonStrings_pInputAutomationModuleConfiguration.INIT)
      (self.logUtil:putF (.. "ClassName: " ((. (require "allbinary_java") "to_string") self.className_pInputAutomationModuleConfiguration)) self self.commonStrings_pInputAutomationModuleConfiguration.INIT)
      (self:setInputAutomationModuleInterface (: (: (AbeFactory.getInstance) "getInstance") "getInstance" abeClientInformation (self:getClassName)))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pInputAutomationModuleConfiguration.EXCEPTION self self.commonStrings_pInputAutomationModuleConfiguration.INIT e)
          (error ((. (require "java.lang.RuntimeException") "new")) 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn InputAutomationModuleConfiguration.init [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:init_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:init_j1 ...))
        (do
          (error (.. "No method init takes " (.. count " arguments")))
          (values))))))
(set InputAutomationModuleConfiguration.init__jdispatcher InputAutomationModuleConfiguration.init)
(fn InputAutomationModuleConfiguration.toDomNode [self document]
  (var node (document:createElement InputAutomationModuleData.NAME))
  (var classNameNode (ModDomHelper.createTextNode document DynamicObjectData.NAME (self:getClassName)))
  (node:appendChild classNameNode)
  node)
(fn InputAutomationModuleConfiguration.getName [self]
  self.name_f_pInputAutomationModuleConfiguration)
(fn InputAutomationModuleConfiguration.setName [self name]
  (self.logUtil:putF (.. "Name: " ((. (require "allbinary_java") "to_string") name)) self "setName")
  (set self.name_f_pInputAutomationModuleConfiguration name))
(fn InputAutomationModuleConfiguration.getClassName [self]
  self.className_pInputAutomationModuleConfiguration)
(fn InputAutomationModuleConfiguration.setClassName [self className]
  (self.logUtil:putF (.. "ClassName : " ((. (require "allbinary_java") "to_string") className)) self "setClassName")
  (set self.className_pInputAutomationModuleConfiguration className))
(fn InputAutomationModuleConfiguration.getInputAutomationModuleInterface [self]
  self.inputAutomationModuleInterface_pInputAutomationModuleConfiguration)
(fn InputAutomationModuleConfiguration.setInputAutomationModuleInterface [self inputAutomationModuleInterface]
  (self.logUtil:putF (.. "InputAutomationModuleFactoryInterface : " ((. (require "allbinary_java") "to_string") inputAutomationModuleInterface)) self "setInputAutomationModuleInterface")
  (set self.inputAutomationModuleInterface_pInputAutomationModuleConfiguration inputAutomationModuleInterface)
  (self:setName (self.inputAutomationModuleInterface_pInputAutomationModuleConfiguration:getName))
  (values))
InputAutomationModuleConfiguration

