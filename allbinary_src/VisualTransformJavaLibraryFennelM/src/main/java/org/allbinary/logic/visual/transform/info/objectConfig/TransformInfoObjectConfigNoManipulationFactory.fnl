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
(var TransformInfoObjectConfigNoManipulationFactory {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigNoManipulationFactory" TransformInfoObjectConfigNoManipulationFactory)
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
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set TransformInfoObjectConfigNoManipulationFactory.__index TransformInfoObjectConfigNoManipulationFactory)
(set TransformInfoObjectConfigNoManipulationFactory.className "TransformInfoObjectConfigNoManipulationFactory")
(set TransformInfoObjectConfigNoManipulationFactory.javaClassName "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigNoManipulationFactory")
(fn TransformInfoObjectConfigNoManipulationFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn TransformInfoObjectConfigNoManipulationFactory.getInstance []
  TransformInfoObjectConfigNoManipulationFactory.instance_f)
(set TransformInfoObjectConfigNoManipulationFactory.getInstance__static TransformInfoObjectConfigNoManipulationFactory.getInstance)
(fn TransformInfoObjectConfigNoManipulationFactory._jinit [self]
  (TransformInfoObjectConfigNoManipulationFactory._init_fields self)
  self)
(fn TransformInfoObjectConfigNoManipulationFactory.new [...]
  (var self (setmetatable {} TransformInfoObjectConfigNoManipulationFactory))
  (TransformInfoObjectConfigNoManipulationFactory._jinit self ...)
  self)
(fn TransformInfoObjectConfigNoManipulationFactory.getInstance [self transformInfoInterface objectConfigFileAbPath]
  (var (try_ok try_error try_value) (pcall (fn []
      (var transformInfoObjectConfigData (TransformInfoObjectConfigData.getInstance))
      (var data (: (CryptFileReader.new transformInfoObjectConfigData.UNCRYPTED_EXTENSION (. (transformInfoObjectConfigData:getInstance) "ENCRYPTED_EXTENSION")) "get" objectConfigFileAbPath))
      (do
        (values "__jreturn" (TransformInfoObjectConfig.new transformInfoInterface (DomDocumentHelper.create data)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put "Could Not Load Object Config" self commonStrings.GET_INSTANCE e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(set TransformInfoObjectConfigNoManipulationFactory.getInstance__instance TransformInfoObjectConfigNoManipulationFactory.getInstance)
(fn TransformInfoObjectConfigNoManipulationFactory.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (TransformInfoObjectConfigNoManipulationFactory.getInstance__static))
    (do
      (TransformInfoObjectConfigNoManipulationFactory.getInstance__instance ...))))
(set TransformInfoObjectConfigNoManipulationFactory.instance_f (TransformInfoObjectConfigNoManipulationFactory.new))
TransformInfoObjectConfigNoManipulationFactory

