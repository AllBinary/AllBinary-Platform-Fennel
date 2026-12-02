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
;; package org.allbinary.input.automation.module.osgi
(var InputAutomationModuleOSGIServiceVisitor {})
(tset package.loaded "org.allbinary.input.automation.module.osgi.InputAutomationModuleOSGIServiceVisitor" InputAutomationModuleOSGIServiceVisitor)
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
(var InputAutomationModuleService (java_lazy "bundle.input.automation.module.InputAutomationModuleService"))
(var InputAutomationJFrame (java_lazy "org.allbinary.input.automation.InputAutomationJFrame"))
(var InputAutomationConfigurationUtil (java_lazy "org.allbinary.input.automation.configuration.InputAutomationConfigurationUtil"))
(var InputAutomationModuleFactoryInterface (java_lazy "org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var OSGIServiceInterface (java_lazy "org.allbinary.osgi.OSGIServiceInterface"))
(var OSGIServiceVisitorInterface (java_lazy "org.allbinary.osgi.OSGIServiceVisitorInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
(set InputAutomationModuleOSGIServiceVisitor.__index InputAutomationModuleOSGIServiceVisitor)
(set InputAutomationModuleOSGIServiceVisitor.className "InputAutomationModuleOSGIServiceVisitor")
(set InputAutomationModuleOSGIServiceVisitor.javaClassName "org.allbinary.input.automation.module.osgi.InputAutomationModuleOSGIServiceVisitor")
(set InputAutomationModuleOSGIServiceVisitor.java_implements " OSGIServiceVisitorInterface ")
(do
  (set InputAutomationModuleOSGIServiceVisitor.java_interfaces (fn []
      [OSGIServiceVisitorInterface])))
(fn InputAutomationModuleOSGIServiceVisitor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance)))
(fn InputAutomationModuleOSGIServiceVisitor._jinit [self]
  (InputAutomationModuleOSGIServiceVisitor._init_fields self)
  self)
(fn InputAutomationModuleOSGIServiceVisitor.new [...]
  (var self (setmetatable {} InputAutomationModuleOSGIServiceVisitor))
  (InputAutomationModuleOSGIServiceVisitor._jinit self ...)
  self)
(fn InputAutomationModuleOSGIServiceVisitor.visit_j1_1 [self anyType]
  (self:visit anyType))
(fn InputAutomationModuleOSGIServiceVisitor.visit_j1_2 [self osgiServiceInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (var inputAutomationModuleService osgiServiceInterface)
      (var inputAutomationModuleInterfaceArray (inputAutomationModuleService:getInputAutomationModuleInterfaceArray))
      (for [index 0 (- (or inputAutomationModuleInterfaceArray.n (length inputAutomationModuleInterfaceArray)) 1)]
        (: (InputAutomationJFrame.getInstance) "onAdd" (InputAutomationConfigurationUtil.getChangeEvent (. inputAutomationModuleInterfaceArray (+ index 1)))))
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "visit" e)
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn InputAutomationModuleOSGIServiceVisitor.visit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:visit_j1 ...))
    (do
      (error (.. "No method visit takes " (.. count " arguments")))
      (values))))
(set InputAutomationModuleOSGIServiceVisitor.visit__jdispatcher InputAutomationModuleOSGIServiceVisitor.visit)
(fn InputAutomationModuleOSGIServiceVisitor.visit_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "OSGIServiceInterface")))
    (do
      (InputAutomationModuleOSGIServiceVisitor.visit_j1_2 self ...))
    (do
      (InputAutomationModuleOSGIServiceVisitor.visit_j1_1 self ...))))
InputAutomationModuleOSGIServiceVisitor

