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
(set InputAutomationModuleFactoryFactory.__index InputAutomationModuleFactoryFactory)
(set InputAutomationModuleFactoryFactory.className "InputAutomationModuleFactoryFactory")
(set InputAutomationModuleFactoryFactory.javaClassName "org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory")
(fn InputAutomationModuleFactoryFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.hashMap_pInputAutomationModuleFactoryFactory nil)
    (do
      (set self.hashMap_pInputAutomationModuleFactoryFactory nil)))
  (if (= self.defaultListModelHelper_pInputAutomationModuleFactoryFactory nil)
    (do
      (set self.defaultListModelHelper_pInputAutomationModuleFactoryFactory nil)))
  (if (= self.helpSetListenerInterface_pInputAutomationModuleFactoryFactory nil)
    (do
      (set self.helpSetListenerInterface_pInputAutomationModuleFactoryFactory nil))))
(fn InputAutomationModuleFactoryFactory._jinit [self inputAutomationModuleConfigurations helpSetListenerInterface]
  (InputAutomationModuleFactoryFactory._init_fields self)
  (set self.helpSetListenerInterface_pInputAutomationModuleFactoryFactory helpSetListenerInterface)
  (set self.defaultListModelHelper_pInputAutomationModuleFactoryFactory (DefaultListModelHelper.new))
  (set self.hashMap_pInputAutomationModuleFactoryFactory (: (StdUtil.getInstance) "createHashMap"))
  (var collection (: (inputAutomationModuleConfigurations:getHashMap) "values"))
  (var iterator (collection:iterator))
  (var inputAutomationModuleConfiguration nil)
  (while (iterator:hasNext)
    (set inputAutomationModuleConfiguration (iterator:next))
    (self:add inputAutomationModuleConfiguration))
  (self.defaultListModelHelper_pInputAutomationModuleFactoryFactory:initDefaultModelList)
  (self.logUtil:putF (.. "Loaded " (.. ((. (require "allbinary_java") "to_string") (self.hashMap_pInputAutomationModuleFactoryFactory:size)) (.. "/" (.. ((. (require "allbinary_java") "to_string") (: (self.defaultListModelHelper_pInputAutomationModuleFactoryFactory:getListModel) "getSize")) " Input Automation Modules")))) self "Contructor")
  self)
(fn InputAutomationModuleFactoryFactory.new [...]
  (var self (setmetatable {} InputAutomationModuleFactoryFactory))
  (InputAutomationModuleFactoryFactory._jinit self ...)
  self)
(fn InputAutomationModuleFactoryFactory.add [self inputAutomationModuleConfiguration]
  (var inputAutomationModuleInterface (inputAutomationModuleConfiguration:getInputAutomationModuleInterface))
  (self.hashMap_pInputAutomationModuleFactoryFactory:put (inputAutomationModuleConfiguration:getName) inputAutomationModuleInterface)
  (self.defaultListModelHelper_pInputAutomationModuleFactoryFactory:add (inputAutomationModuleConfiguration:getName))
  (var helpSet (inputAutomationModuleInterface:getHelpSet))
  (if (not (pick-values 1 (JavaHelpSetNotifier.isNotified helpSet)))
    (do
      (var helpSetEvent (HelpSetEvent.new self helpSet HelpSetEvent.HELPSET_ADDED))
      (self.helpSetListenerInterface_pInputAutomationModuleFactoryFactory:helpSetAdded helpSetEvent))))
(fn InputAutomationModuleFactoryFactory.getListModel [self]
  (self.defaultListModelHelper_pInputAutomationModuleFactoryFactory:getListModel))
(fn InputAutomationModuleFactoryFactory.getInstance [self moduleName]
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF (.. "Getting Module: " ((. (require "allbinary_java") "to_string") moduleName)) self commonStrings.GET_INSTANCE)
  (var inputAutomationModuleFactoryInterface (self.hashMap_pInputAutomationModuleFactoryFactory:get moduleName))
  (if (rawequal inputAutomationModuleFactoryInterface nil)
    (do
      (self.logUtil:putF (.. "Module: " (.. ((. (require "allbinary_java") "to_string") moduleName) " was null")) self commonStrings.GET_INSTANCE)))
  inputAutomationModuleFactoryInterface)
InputAutomationModuleFactoryFactory

