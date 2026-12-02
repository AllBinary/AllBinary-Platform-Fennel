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
;; package views.business.context.modules.storefront.customizer.template.objectConfig
(var NoTemplateTransformInfoObjectConfig {})
(tset package.loaded "views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig" NoTemplateTransformInfoObjectConfig)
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
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var Replace (java_lazy "org.allbinary.logic.string.regex.replace.Replace"))
(var TransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoData"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TransformInfoObjectConfig (require "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig"))
(var TransformInfoObjectConfigData (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData"))
(var TransformTemplateCustomizerUtil (java_lazy "org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set NoTemplateTransformInfoObjectConfig.__index NoTemplateTransformInfoObjectConfig)
(set NoTemplateTransformInfoObjectConfig.className "NoTemplateTransformInfoObjectConfig")
(set NoTemplateTransformInfoObjectConfig.javaClassName "views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig")
(setmetatable NoTemplateTransformInfoObjectConfig {"__index" TransformInfoObjectConfig})
(fn NoTemplateTransformInfoObjectConfig._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn NoTemplateTransformInfoObjectConfig._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (NoTemplateTransformInfoObjectConfig._new1 self ...)) (= count 2)
    (do
      (NoTemplateTransformInfoObjectConfig._new2 self ...)) (= count 3)
    (do
      (NoTemplateTransformInfoObjectConfig._new3 self ...))
    (do
      (error (.. "No constructor of NoTemplateTransformInfoObjectConfig takes " (.. count " arguments")))
      (values))))
(fn NoTemplateTransformInfoObjectConfig.new [...]
  (var self (setmetatable {} NoTemplateTransformInfoObjectConfig))
  (NoTemplateTransformInfoObjectConfig._jinit self ...)
  self)
(fn NoTemplateTransformInfoObjectConfig._new1 [self transformInfoInterface]
  (java_super_init TransformInfoObjectConfig self transformInfoInterface)
  (NoTemplateTransformInfoObjectConfig._init_fields self)
  self)
(fn NoTemplateTransformInfoObjectConfig._new2 [self transformInfoInterface document]
  (java_super_init TransformInfoObjectConfig self transformInfoInterface document)
  (NoTemplateTransformInfoObjectConfig._init_fields self)
  (self:setDocument (self:generate (self:toXmlDoc)))
  self)
(fn NoTemplateTransformInfoObjectConfig._new3 [self transformInfoInterface name type]
  (java_super_init TransformInfoObjectConfig self transformInfoInterface name type)
  (NoTemplateTransformInfoObjectConfig._init_fields self)
  (self:setDocument (self:generate (self:toXmlDoc)))
  self)
(fn NoTemplateTransformInfoObjectConfig.generate [self objectConfigDocument]
  (var docString (XmlDocumentHelper.toString objectConfigDocument))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Initial ObjectConfig: ") ((. (require "allbinary_java") "to_string") docString)) self "generate()")))
  (var storeName (: (self:getTransformInfoInterface) "getStoreName"))
  (var viewName (: (self:getTransformInfoInterface) "getName"))
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (var VARKEY (. (TransformInfoObjectConfigData.getInstance) "VARKEY"))
  (hashMap:put (.. ((. (require "allbinary_java") "to_string") VARKEY) ((. (require "allbinary_java") "to_string") (. (StoreFrontData.getInstance) "NAME"))) storeName)
  (hashMap:put (.. ((. (require "allbinary_java") "to_string") VARKEY) ((. (require "allbinary_java") "to_string") (. (TransformInfoData.getInstance) "OWNER"))) viewName)
  (var pageName (: (TransformTemplateCustomizerUtil.getInstance) "getPageNameHack" (: (self:getTransformInfoInterface) "getName") (: (self:getTransformInfoInterface) "getStoreName")))
  (hashMap:put (.. ((. (require "allbinary_java") "to_string") VARKEY) ((. (require "allbinary_java") "to_string") (. (TransformInfoData.getInstance) "PARTIAL"))) pageName)
  (var replace (Replace.new hashMap))
  (var newObjectConfigDocument (DomDocumentHelper.create (replace:all docString)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Final ObjectConfig: ") ((. (require "allbinary_java") "to_string") (XmlDocumentHelper.toString newObjectConfigDocument))) self "generate()")))
  newObjectConfigDocument)
(do
  (java_overload NoTemplateTransformInfoObjectConfig "generate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
NoTemplateTransformInfoObjectConfig

