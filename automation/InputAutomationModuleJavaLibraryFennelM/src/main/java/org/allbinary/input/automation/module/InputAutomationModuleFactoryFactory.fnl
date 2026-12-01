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
;; package org.allbinary.input.automation.module
(var InputAutomationModuleFactoryFactory {})
(tset package.loaded "org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory" InputAutomationModuleFactoryFactory)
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
(var Collection (java_lazy "java.util.Collection"))
(var HashMap (java_lazy "java.util.HashMap"))
(var Iterator (java_lazy "java.util.Iterator"))
(var HelpSet (java_lazy "javax.help.HelpSet"))
(var HelpSetEvent (java_lazy "javax.help.event.HelpSetEvent"))
(var HelpSetListener (java_lazy "javax.help.event.HelpSetListener"))
(var ListModel (java_lazy "javax.swing.ListModel"))
(var InputAutomationModuleConfiguration (java_lazy "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration"))
(var InputAutomationModuleConfigurations (java_lazy "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var JavaHelpSetNotifier (java_lazy "org.allbinary.logic.java.help.JavaHelpSetNotifier"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var DefaultListModelHelper (java_lazy "org.allbinary.input.automation.module.DefaultListModelHelper"))
(var InputAutomationModuleFactoryInterface (java_lazy "org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface"))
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
(set InputAutomationModuleFactoryFactory.__index InputAutomationModuleFactoryFactory)
(set InputAutomationModuleFactoryFactory.className "InputAutomationModuleFactoryFactory")
(set InputAutomationModuleFactoryFactory.javaClassName "org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory")
(fn InputAutomationModuleFactoryFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.hashMap nil)
    (do
      (set self.hashMap nil)))
  (if (= self.defaultListModelHelper nil)
    (do
      (set self.defaultListModelHelper nil)))
  (if (= self.helpSetListenerInterface nil)
    (do
      (set self.helpSetListenerInterface nil))))
(fn InputAutomationModuleFactoryFactory._jinit [self inputAutomationModuleConfigurations helpSetListenerInterface]
  (InputAutomationModuleFactoryFactory._init_fields self)
  (set self.helpSetListenerInterface helpSetListenerInterface)
  (set self.defaultListModelHelper (DefaultListModelHelper.new))
  (set self.hashMap (: (StdUtil.getInstance) "createHashMap"))
  (var collection (: (inputAutomationModuleConfigurations:getHashMap) "values"))
  (var iterator (collection:iterator))
  (var inputAutomationModuleConfiguration nil)
  (while (iterator:hasNext)
    (set inputAutomationModuleConfiguration (iterator:next))
    (self:add inputAutomationModuleConfiguration))
  (self.defaultListModelHelper:initDefaultModelList)
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Loaded ") ((. (require "allbinary_java") "to_string") (self.hashMap:size)))) ((. (require "allbinary_java") "to_string") "/"))) ((. (require "allbinary_java") "to_string") (: (self.defaultListModelHelper:getListModel) "getSize")))) ((. (require "allbinary_java") "to_string") " Input Automation Modules")) self "Contructor")
  self)
(fn InputAutomationModuleFactoryFactory.new [...]
  (var self (setmetatable {} InputAutomationModuleFactoryFactory))
  (InputAutomationModuleFactoryFactory._jinit self ...)
  self)
(fn InputAutomationModuleFactoryFactory.add [self inputAutomationModuleConfiguration]
  (var inputAutomationModuleInterface (inputAutomationModuleConfiguration:getInputAutomationModuleInterface))
  (self.hashMap:put (inputAutomationModuleConfiguration:getName) inputAutomationModuleInterface)
  (self.defaultListModelHelper:add (inputAutomationModuleConfiguration:getName))
  (var helpSet (inputAutomationModuleInterface:getHelpSet))
  (if (not (pick-values 1 (JavaHelpSetNotifier.isNotified helpSet)))
    (do
      (var helpSetEvent (HelpSetEvent.new self helpSet HelpSetEvent.HELPSET_ADDED))
      (self.helpSetListenerInterface:helpSetAdded helpSetEvent))))
(fn InputAutomationModuleFactoryFactory.getListModel [self]
  (self.defaultListModelHelper:getListModel))
(fn InputAutomationModuleFactoryFactory.getInstance [self moduleName]
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Getting Module: ") ((. (require "allbinary_java") "to_string") moduleName)) self commonStrings.GET_INSTANCE)
  (var inputAutomationModuleFactoryInterface (self.hashMap:get moduleName))
  (if (rawequal inputAutomationModuleFactoryInterface nil)
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Module: ") ((. (require "allbinary_java") "to_string") moduleName))) ((. (require "allbinary_java") "to_string") " was null")) self commonStrings.GET_INSTANCE)))
  inputAutomationModuleFactoryInterface)
InputAutomationModuleFactoryFactory

