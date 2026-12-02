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
(var TransformInfoHttpStore {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.TransformInfoHttpStore" TransformInfoHttpStore)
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
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var FREEBLISKET_PATH_GLOBALS (java_lazy "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformInfoHttp (require "org.allbinary.logic.visual.transform.info.TransformInfoHttp"))
(var TransformInfoHttpStoreInterface (require "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface"))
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
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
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
(set TransformInfoHttpStore.__index TransformInfoHttpStore)
(set TransformInfoHttpStore.className "TransformInfoHttpStore")
(set TransformInfoHttpStore.javaClassName "org.allbinary.logic.visual.transform.info.TransformInfoHttpStore")
(setmetatable TransformInfoHttpStore {"__index" TransformInfoHttp})
(set TransformInfoHttpStore.java_implements " TransformInfoHttpStoreInterface ")
(do
  (set TransformInfoHttpStore.java_interfaces (fn []
      [TransformInfoHttpStoreInterface])))
(fn TransformInfoHttpStore._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn TransformInfoHttpStore._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (TransformInfoHttpStore._new2 self ...)) (= count 3)
    (do
      (TransformInfoHttpStore._new3 self ...))
    (do
      (error (.. "No constructor of TransformInfoHttpStore takes " (.. count " arguments")))
      (values))))
(fn TransformInfoHttpStore.new [...]
  (var self (setmetatable {} TransformInfoHttpStore))
  (TransformInfoHttpStore._jinit self ...)
  self)
(fn TransformInfoHttpStore._new3 [self ...]
  (var (java_a1 java_a2 java_a3) ...)
  (if (and (and (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))) (or (= java_a2 nil) (java_is java_a2 "HashMap"))) (or (= java_a3 nil) (java_is java_a3 "PageContext")))
    (do
      (TransformInfoHttpStore._new3_1 self ...))
    (do
      (TransformInfoHttpStore._new3_2 self ...))))
(fn TransformInfoHttpStore._new2 [self propertiesHashMap pageContext]
  (java_super_init TransformInfoHttp self propertiesHashMap pageContext true)
  (TransformInfoHttpStore._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Properties HashMap: ") ((. (require "allbinary_java") "to_string") (tostring propertiesHashMap))) self self.commonStrings.CONSTRUCTOR)))
  self)
(fn TransformInfoHttpStore._new3_1 [self databaseHashMap propertiesHashMap pageContext]
  (java_super_init TransformInfoHttp self databaseHashMap propertiesHashMap pageContext)
  (TransformInfoHttpStore._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Database HashMap: ")
      (stringBuffer:append (tostring databaseHashMap))
      (stringBuffer:append "\nProperties HashMap: ")
      (stringBuffer:append (tostring propertiesHashMap))
      (self.logUtil:putF (tostring stringBuffer) self "Constructor(HashMap, HashMap , PageContext)")))
  (self:setStoreName (databaseHashMap:get (. (StoreFrontData.getInstance) "NAME")))
  self)
(fn TransformInfoHttpStore._new3_2 [self storeFrontInterface propertiesHashMap pageContext]
  (java_super_init TransformInfoHttp self propertiesHashMap pageContext)
  (TransformInfoHttpStore._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Properties HashMap: ") ((. (require "allbinary_java") "to_string") (tostring propertiesHashMap))) self self.commonStrings.CONSTRUCTOR)))
  (self:setStoreName (storeFrontInterface:getName))
  self)
(fn TransformInfoHttpStore.getPath [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (URLGLOBALS.getMainPath))
  (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))
  (stringBuffer:append (self:getStoreName))
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (tostring stringBuffer))
(java_overload TransformInfoHttpStore "getPath" 0)
(fn TransformInfoHttpStore.getTemplateFilePath [self]
  (AbPath.new (self:getPath) (self:getTemplateFile)))
(java_overload TransformInfoHttpStore "getTemplateFilePath" 0)
(fn TransformInfoHttpStore.getObjectConfigFilePath [self]
  (AbPath.new (self:getPath) (self:getObjectConfigFile)))
(java_overload TransformInfoHttpStore "getObjectConfigFilePath" 0)
(fn TransformInfoHttpStore.getDataFilePath [self]
  (AbPath.new (self:getPath) (self:getDataFile)))
(java_overload TransformInfoHttpStore "getDataFilePath" 0)
(fn TransformInfoHttpStore.setStoreName [self value]
  ((java_super TransformInfoHttp "setStoreName" 1) self value)
  (values))
(do
  (java_overload TransformInfoHttpStore "setStoreName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoHttpStore.getStoreName [self]
  ((java_super TransformInfoHttp "getStoreName" 0) self))
(java_overload TransformInfoHttpStore "getStoreName" 0)
TransformInfoHttpStore

