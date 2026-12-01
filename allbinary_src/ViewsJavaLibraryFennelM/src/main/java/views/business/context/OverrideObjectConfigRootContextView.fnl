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
;; package views.business.context
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var OverrideObjectConfigRootContextView {})
(tset package.loaded "views.business.context.OverrideObjectConfigRootContextView" OverrideObjectConfigRootContextView)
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
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var TransformFactory (java_lazy "org.allbinary.logic.visual.transform.TransformFactory"))
(var TransformInterface (java_lazy "org.allbinary.logic.visual.transform.TransformInterface"))
(var GeneratorTransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.GeneratorTransformInfoData"))
(var RootTransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.RootTransformInfoData"))
(var TransformInfoHttp (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttp"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TransformInfoObjectConfigAndManipulatorFactory (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory"))
(var TransformInfoObjectConfigInterface (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface"))
(var TransformTemplateInterface (java_lazy "org.allbinary.logic.visual.transform.template.TransformTemplateInterface"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var HttpStoreComponentView (require "views.business.context.modules.storefront.HttpStoreComponentView"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set OverrideObjectConfigRootContextView.__index OverrideObjectConfigRootContextView)
(set OverrideObjectConfigRootContextView.className "OverrideObjectConfigRootContextView")
(set OverrideObjectConfigRootContextView.javaClassName "views.business.context.OverrideObjectConfigRootContextView")
(setmetatable OverrideObjectConfigRootContextView {"__index" HttpStoreComponentView})
(fn OverrideObjectConfigRootContextView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn OverrideObjectConfigRootContextView._jinit [self transformInfoInterface]
  (java_super_init HttpStoreComponentView self transformInfoInterface)
  (OverrideObjectConfigRootContextView._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "View Name: ") ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self "OverrideObjectRootContextView()")))
  self)
(fn OverrideObjectConfigRootContextView.new [...]
  (var self (setmetatable {} OverrideObjectConfigRootContextView))
  (OverrideObjectConfigRootContextView._jinit self ...)
  self)
(fn OverrideObjectConfigRootContextView.view [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "View Name: ") ((. (require "allbinary_java") "to_string") (: (self:getTransformInfoInterface) "getName"))) self "view()")))
      (var rootTransformInfoInterface (TransformInfoHttp.new (self:getTransformInfoInterface)))
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (: (self:getTransformInfoInterface) "getStoreName"))
      (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
      (var nameStart (tostring stringBuffer))
      (if (> (: (: (self:getTransformInfoInterface) "getName") "indexOf" GeneratorTransformInfoData.NAME) 0)
        (do
          (rootTransformInfoInterface:setName (.. ((. (require "allbinary_java") "to_string") nameStart) ((. (require "allbinary_java") "to_string") GeneratorTransformInfoData.NAME)))) (> (: (: (self:getTransformInfoInterface) "getName") "indexOf" RootTransformInfoData.NAME) 0)
        (do
          (rootTransformInfoInterface:setName (.. ((. (require "allbinary_java") "to_string") nameStart) ((. (require "allbinary_java") "to_string") RootTransformInfoData.NAME))))
        (do
          (error ((. (require "java.lang.Exception") "new") "Override Currently Not Supported") 0)))
      (var overrideObjectConfigDocument (: (: (self:getTransformInfoInterface) "getObjectConfigInterface") "toXmlDoc"))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Retrieved OverrideObjectConfig: ") ((. (require "allbinary_java") "to_string") (XmlDocumentHelper.toString overrideObjectConfigDocument))) self "view()")))
      (var transformFactory (TransformFactory.getInstance))
      (var rootComponentInterface (transformFactory:getInstance self.abeClientInformation (rootTransformInfoInterface:getName) rootTransformInfoInterface))
      (var transformTemplateInterface rootComponentInterface)
      (var componentInterface (transformFactory:getInstance self.abeClientInformation (transformTemplateInterface:getName) (rootComponentInterface:getTransformInfoInterface)))
      (var transformInfoObjectConfigInterface (: (TransformInfoObjectConfigAndManipulatorFactory.getInstance) "getInstance" self.abeClientInformation (componentInterface:getTransformInfoInterface) overrideObjectConfigDocument))
      (: (componentInterface:getTransformInfoInterface) "setObjectConfigInterface" transformInfoObjectConfigInterface)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Set OverrideObjectConfig: ") ((. (require "allbinary_java") "to_string") (tostring (: (componentInterface:getTransformInfoInterface) "getObjectConfigInterface")))) self "view()")))
      (do
        (values "__jreturn" (componentInterface:view))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "view()" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload OverrideObjectConfigRootContextView "view" 0)
OverrideObjectConfigRootContextView

