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
;; package org.allbinary.logic.visual.transform.info.objectConfig
(var TransformInfoObjectConfigAndManipulatorFactory {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory" TransformInfoObjectConfigAndManipulatorFactory)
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
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CryptFileReader (java_lazy "org.allbinary.logic.control.crypt.file.CryptFileReader"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformInfoObjectConfigAndManipulatorFactoryBase (require "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryBase"))
(var GenericStoreTransformInfoObjectConfig (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig"))
(var TransformInfoObjectConfig (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig"))
(var TransformInfoObjectConfigData (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData"))
(var TransformInfoObjectConfigInterface (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface"))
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
(set TransformInfoObjectConfigAndManipulatorFactory.__index TransformInfoObjectConfigAndManipulatorFactory)
(set TransformInfoObjectConfigAndManipulatorFactory.className "TransformInfoObjectConfigAndManipulatorFactory")
(set TransformInfoObjectConfigAndManipulatorFactory.javaClassName "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory")
(setmetatable TransformInfoObjectConfigAndManipulatorFactory {"__index" TransformInfoObjectConfigAndManipulatorFactoryBase})
(fn TransformInfoObjectConfigAndManipulatorFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn TransformInfoObjectConfigAndManipulatorFactory.getInstance []
  TransformInfoObjectConfigAndManipulatorFactory.instance_f)
(set TransformInfoObjectConfigAndManipulatorFactory.getInstance__static TransformInfoObjectConfigAndManipulatorFactory.getInstance)
(fn TransformInfoObjectConfigAndManipulatorFactory._jinit [self]
  (java_super_init TransformInfoObjectConfigAndManipulatorFactoryBase self)
  (TransformInfoObjectConfigAndManipulatorFactory._init_fields self)
  self)
(fn TransformInfoObjectConfigAndManipulatorFactory.new [...]
  (var self (setmetatable {} TransformInfoObjectConfigAndManipulatorFactory))
  (TransformInfoObjectConfigAndManipulatorFactory._jinit self ...)
  self)
(fn TransformInfoObjectConfigAndManipulatorFactory.getInstance_j3_1 [self abeClientInformation transformInfoInterface objectConfigFileAbPath]
  (var (try_ok try_error try_value) (pcall (fn []
      (var data (: (CryptFileReader.new (. (TransformInfoObjectConfigData.getInstance) "UNCRYPTED_EXTENSION") (. (TransformInfoObjectConfigData.getInstance) "ENCRYPTED_EXTENSION")) "get" objectConfigFileAbPath))
      (do
        (values "__jreturn" (self:getInstance abeClientInformation transformInfoInterface (DomDocumentHelper.create data)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put "Could Not Load Object Config" (TransformInfoObjectConfigAndManipulatorFactory.getInstance) self.commonStrings.GET_INSTANCE e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn TransformInfoObjectConfigAndManipulatorFactory.getInstance_j2 [self abeClientInformation transformInfoInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringValidationUtil (StringValidationUtil.getInstance))
      (if (and (not (rawequal transformInfoInterface nil)) (not (pick-values 1 (stringValidationUtil:isEmpty (transformInfoInterface:getStoreName)))))
        (do
          (do
            (values "__jreturn" (GenericStoreTransformInfoObjectConfig.new abeClientInformation transformInfoInterface))))
        (do
          (do
            (values "__jreturn" (TransformInfoObjectConfig.new transformInfoInterface))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed To Get Instance: ")
      (if (not (rawequal transformInfoInterface nil))
        (do
          (set error (.. ((. (require "allbinary_java") "to_string") error) ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORYERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION (TransformInfoObjectConfigAndManipulatorFactory.getInstance) self.commonStrings.GET_INSTANCE e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn TransformInfoObjectConfigAndManipulatorFactory.getInstance_j3_2 [self abeClientInformation transformInfoInterface document]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringValidationUtil (StringValidationUtil.getInstance))
      (if (and (not (rawequal transformInfoInterface nil)) (not (pick-values 1 (stringValidationUtil:isEmpty (transformInfoInterface:getStoreName)))))
        (do
          (do
            (values "__jreturn" (GenericStoreTransformInfoObjectConfig.new abeClientInformation transformInfoInterface document))))
        (do
          (do
            (values "__jreturn" (TransformInfoObjectConfig.new transformInfoInterface document))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed To Get Instance: ")
      (if (not (rawequal transformInfoInterface nil))
        (do
          (set error (.. ((. (require "allbinary_java") "to_string") error) ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORYERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION (TransformInfoObjectConfigAndManipulatorFactory.getInstance) "getInstance(document)" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn TransformInfoObjectConfigAndManipulatorFactory.getInstance [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:getInstance_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:getInstance_j2 ...))
        (do
          (var parent (. (getmetatable TransformInfoObjectConfigAndManipulatorFactory) "__index"))
          (if parent.getInstance
            (do
              (parent.getInstance self ...))
            (do
              (error (.. "No method getInstance takes " (.. count " arguments")))
              (values))))))))
(set TransformInfoObjectConfigAndManipulatorFactory.getInstance__jdispatcher TransformInfoObjectConfigAndManipulatorFactory.getInstance)
(fn TransformInfoObjectConfigAndManipulatorFactory.getInstance_j3 [self ...]
  (var (java_a1 java_a2 java_a3) ...)
  (if (and (and (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))) (or (= java_a2 nil) (java_is java_a2 "TransformInfoInterface"))) (or (= java_a3 nil) (java_is java_a3 "AbPath")))
    (do
      (TransformInfoObjectConfigAndManipulatorFactory.getInstance_j3_1 self ...))
    (do
      (TransformInfoObjectConfigAndManipulatorFactory.getInstance_j3_2 self ...))))
(set TransformInfoObjectConfigAndManipulatorFactory.getInstance__instance TransformInfoObjectConfigAndManipulatorFactory.getInstance)
(fn TransformInfoObjectConfigAndManipulatorFactory.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (TransformInfoObjectConfigAndManipulatorFactory.getInstance__static))
    (do
      (TransformInfoObjectConfigAndManipulatorFactory.getInstance__instance ...))))
(set TransformInfoObjectConfigAndManipulatorFactory.instance_f (TransformInfoObjectConfigAndManipulatorFactory.new))
TransformInfoObjectConfigAndManipulatorFactory

