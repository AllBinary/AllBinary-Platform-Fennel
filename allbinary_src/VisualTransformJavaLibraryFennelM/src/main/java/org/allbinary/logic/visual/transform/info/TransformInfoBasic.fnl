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
;; package org.allbinary.logic.visual.transform.info
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TransformInfoBasic {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.TransformInfoBasic" TransformInfoBasic)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var AbContext (require "org.allbinary.business.context.AbContext"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var TransformInfoObjectConfigInterface (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var WeblisketSessionInterface (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface"))
(var TransformInfoHttpInterface (require "org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface"))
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
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_22) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_22 true) (set jf_val_22 method)))
    (when (not jf_ret_22)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_22 true) (set jf_val_22 method)))
      (when (not jf_ret_22)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_22 jf_val_22
    (do
    (. class name))))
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
(set TransformInfoBasic.__index TransformInfoBasic)
(set TransformInfoBasic.className "TransformInfoBasic")
(set TransformInfoBasic.javaClassName "org.allbinary.logic.visual.transform.info.TransformInfoBasic")
(setmetatable TransformInfoBasic {"__index" AbContext})
(set TransformInfoBasic.java_implements " TransformInfoHttpInterface ")
(do
  (set TransformInfoBasic.java_interfaces (fn []
      [TransformInfoHttpInterface])))
(fn TransformInfoBasic._init_fields [self]
  (if (= self.storeFrontInterface nil)
    (do
      (set self.storeFrontInterface nil))))
(fn TransformInfoBasic._jinit [self storeFrontInterface propertiesHashMap pageContext]
  (java_super_init AbContext self propertiesHashMap pageContext)
  (TransformInfoBasic._init_fields self)
  (set self.storeFrontInterface storeFrontInterface)
  self)
(fn TransformInfoBasic.new [...]
  (var self (setmetatable {} TransformInfoBasic))
  (TransformInfoBasic._jinit self ...)
  self)
(fn TransformInfoBasic.getStoreName [self]
  (self.storeFrontInterface:getName))
(java_overload TransformInfoBasic "getStoreName" 0)
(fn TransformInfoBasic.log [self]
  self.commonStrings.NOT_IMPLEMENTED)
(java_overload TransformInfoBasic "log" 0)
(fn TransformInfoBasic.override [self hashMap] nil)
(do
  (java_overload TransformInfoBasic "override" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))))))
(fn TransformInfoBasic.getName [self]
  nil)
(java_overload TransformInfoBasic "getName" 0)
(fn TransformInfoBasic.getObjectFile [self]
  nil)
(java_overload TransformInfoBasic "getObjectFile" 0)
(fn TransformInfoBasic.getObject [self]
  nil)
(java_overload TransformInfoBasic "getObject" 0)
(fn TransformInfoBasic.getObjectConfigInterface [self]
  nil)
(java_overload TransformInfoBasic "getObjectConfigInterface" 0)
(fn TransformInfoBasic.setObjectConfigInterface [self transformInfoObjectConfigInterface] nil)
(do
  (java_overload TransformInfoBasic "setObjectConfigInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TransformInfoObjectConfigInterface"))))))
(fn TransformInfoBasic.getTemplateFilePath [self]
  nil)
(java_overload TransformInfoBasic "getTemplateFilePath" 0)
(fn TransformInfoBasic.getTemplateFile [self]
  nil)
(java_overload TransformInfoBasic "getTemplateFile" 0)
(fn TransformInfoBasic.getTemplate [self]
  nil)
(java_overload TransformInfoBasic "getTemplate" 0)
(fn TransformInfoBasic.getDataFilePath [self]
  nil)
(java_overload TransformInfoBasic "getDataFilePath" 0)
(fn TransformInfoBasic.getDataFile [self]
  nil)
(java_overload TransformInfoBasic "getDataFile" 0)
(fn TransformInfoBasic.getDataDocument [self]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(java_overload TransformInfoBasic "getDataDocument" 0)
(fn TransformInfoBasic.setName [self value] nil)
(do
  (java_overload TransformInfoBasic "setName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoBasic.setStoreName [self value] nil)
(do
  (java_overload TransformInfoBasic "setStoreName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoBasic.setObjectFile [self value] nil)
(do
  (java_overload TransformInfoBasic "setObjectFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoBasic.setObject [self anyType] nil)
(java_overload TransformInfoBasic "setObject" 1)
(fn TransformInfoBasic.setObjectConfigFile [self value] nil)
(do
  (java_overload TransformInfoBasic "setObjectConfigFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoBasic.setTemplateFile [self value] nil)
(do
  (java_overload TransformInfoBasic "setTemplateFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoBasic.setTemplate [self value] nil)
(do
  (java_overload TransformInfoBasic "setTemplate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoBasic.setDataFile [self value] nil)
(do
  (java_overload TransformInfoBasic "setDataFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoBasic.setData [self value] nil)
(do
  (java_overload TransformInfoBasic "setData" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoBasic.setChild [self] nil)
(java_overload TransformInfoBasic "setChild" 0)
(fn TransformInfoBasic.isChild [self]
  true)
(java_overload TransformInfoBasic "isChild" 0)
(fn TransformInfoBasic.getImportUriPath [self]
  nil)
(java_overload TransformInfoBasic "getImportUriPath" 0)
(fn TransformInfoBasic.setImportUriPath [self importUriPath] nil)
(do
  (java_overload TransformInfoBasic "setImportUriPath" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoBasic.getKey [self]
  nil)
(java_overload TransformInfoBasic "getKey" 0)
(fn TransformInfoBasic.toVector [self]
  nil)
(java_overload TransformInfoBasic "toVector" 0)
(fn TransformInfoBasic.toHashMap [self]
  nil)
(java_overload TransformInfoBasic "toHashMap" 0)
(fn TransformInfoBasic.getWeblisketSession [self]
  ((java_super AbContext "getWeblisketSession" 0) self))
(java_overload TransformInfoBasic "getWeblisketSession" 0)
(fn TransformInfoBasic.getPageContext [self]
  ((java_super AbContext "getPageContext" 0) self))
(java_overload TransformInfoBasic "getPageContext" 0)
(fn TransformInfoBasic.getPropertiesHashMap [self]
  ((java_super AbContext "getPropertiesHashMap" 0) self))
(java_overload TransformInfoBasic "getPropertiesHashMap" 0)
TransformInfoBasic

