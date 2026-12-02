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
;; package views.compound.objectConfig
(var CompoundContextTransformInfoObjectConfig {})
(tset package.loaded "views.compound.objectConfig.CompoundContextTransformInfoObjectConfig" CompoundContextTransformInfoObjectConfig)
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
(var ByteArrayInputStream (java_lazy "java.io.ByteArrayInputStream"))
(var InputStream (java_lazy "java.io.InputStream"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var DocumentToNode (java_lazy "org.allbinary.data.tree.dom.document.DocumentToNode"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Replace (java_lazy "org.allbinary.logic.string.regex.replace.Replace"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var TransformFactory (java_lazy "org.allbinary.logic.visual.transform.TransformFactory"))
(var TransformInterface (java_lazy "org.allbinary.logic.visual.transform.TransformInterface"))
(var RootTransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.RootTransformInfoData"))
(var TransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoData"))
(var TransformInfoDomNode (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoDomNode"))
(var TransformInfoHttpInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var GenericStoreTransformInfoObjectConfig (require "org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set CompoundContextTransformInfoObjectConfig.__index CompoundContextTransformInfoObjectConfig)
(set CompoundContextTransformInfoObjectConfig.className "CompoundContextTransformInfoObjectConfig")
(set CompoundContextTransformInfoObjectConfig.javaClassName "views.compound.objectConfig.CompoundContextTransformInfoObjectConfig")
(setmetatable CompoundContextTransformInfoObjectConfig {"__index" GenericStoreTransformInfoObjectConfig})
(fn CompoundContextTransformInfoObjectConfig._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn CompoundContextTransformInfoObjectConfig._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (CompoundContextTransformInfoObjectConfig._new2 self ...)) (= count 3)
    (do
      (CompoundContextTransformInfoObjectConfig._new3 self ...)) (= count 4)
    (do
      (CompoundContextTransformInfoObjectConfig._new4 self ...))
    (do
      (error (.. "No constructor of CompoundContextTransformInfoObjectConfig takes " (.. count " arguments")))
      (values))))
(fn CompoundContextTransformInfoObjectConfig.new [...]
  (var self (setmetatable {} CompoundContextTransformInfoObjectConfig))
  (CompoundContextTransformInfoObjectConfig._jinit self ...)
  self)
(fn CompoundContextTransformInfoObjectConfig._new2 [self abeClientInformation transformInfoInterface]
  (java_super_init GenericStoreTransformInfoObjectConfig self abeClientInformation transformInfoInterface)
  (CompoundContextTransformInfoObjectConfig._init_fields self)
  self)
(fn CompoundContextTransformInfoObjectConfig._new3 [self abeClientInformation transformInfoInterface document]
  (java_super_init GenericStoreTransformInfoObjectConfig self abeClientInformation transformInfoInterface document)
  (CompoundContextTransformInfoObjectConfig._init_fields self)
  (self:setDocument (self:generate (self:toXmlDoc)))
  self)
(fn CompoundContextTransformInfoObjectConfig._new4 [self abeClientInformation transformInfoInterface name type]
  (java_super_init GenericStoreTransformInfoObjectConfig self abeClientInformation transformInfoInterface name type)
  (CompoundContextTransformInfoObjectConfig._init_fields self)
  (self:setDocument (self:generate (self:toXmlDoc)))
  self)
(fn CompoundContextTransformInfoObjectConfig.get [self]
  (var storeName (: (self:getTransformInfoInterface) "getStoreName"))
  (var httpTransformInfoInterface (self:getTransformInfoInterface))
  (var templateNameOverride (: (StringUtil.getInstance) "getNonNull" (: (httpTransformInfoInterface:getPropertiesHashMap) "get" (. (TransformInfoData.getInstance) "PARTIAL"))))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append storeName)
  (stringBuffer:append templateNameOverride)
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (stringBuffer:append RootTransformInfoData.NAME)
  (var rootComponentInterface (: (TransformFactory.getInstance) "getInstance" self.abeClientInformation (tostring stringBuffer) (self:getTransformInfoInterface)))
  (var viewVector (self:getTransformDomNodes))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Root View Called with: ") ((. (require "allbinary_java") "to_string") (viewVector:size))) self "get(transformInfoInterface)")))
  (var rootView (rootComponentInterface:view))
  (var startXMLHeader "<xsl:text disable-output-escaping=\"yes\" ><![CDATA[")
  (var endXMLHeader "]]></xsl:text>")
  (var size (viewVector:size))
  (for [index 0 (- size 1)]
    (var objectConfigTransformInfoDomNode (viewVector:get index))
    (var templateKey (objectConfigTransformInfoDomNode:getReplaceKey))
    (var componentInterface (: (TransformFactory.getInstance) "getInstance" self.abeClientInformation (: (objectConfigTransformInfoDomNode:getTransformInfoInterface) "getName") (self:getTransformInfoInterface)))
    (var replacementViewString (componentInterface:view))
    (set replacementViewString (DocumentToNode.convertDocumentToNodeString replacementViewString))
    (stringBuffer:delete 0 (: stringBuffer "length"))
    (stringBuffer:append startXMLHeader)
    (stringBuffer:append replacementViewString)
    (stringBuffer:append endXMLHeader)
    (var templateValue (tostring stringBuffer))
    (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
      (do
        (stringBuffer:delete 0 (: stringBuffer "length"))
        (stringBuffer:append "Replacing: ")
        (stringBuffer:append templateKey)
        (stringBuffer:append " with ")
        (stringBuffer:append templateValue)
        (self.logUtil:putF (tostring stringBuffer) self "get()")))
    (var replace (Replace.new templateKey templateValue))
    (set rootView (replace:all rootView)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "End: Result of a compound view: ") ((. (require "allbinary_java") "to_string") rootView)) self "get()")))
  rootView)
(java_overload CompoundContextTransformInfoObjectConfig "get" 0)
(fn CompoundContextTransformInfoObjectConfig.createInputStream [self]
  (var completeTemplateViewBytes (: (self:get) "getBytes"))
  (var bais (ByteArrayInputStream.new completeTemplateViewBytes))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Template: ") ((. (require "allbinary_java") "to_string") (tostring ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) completeTemplateViewBytes)))) self "createInputStream()")))
  bais)
(java_overload CompoundContextTransformInfoObjectConfig "createInputStream" 0)
CompoundContextTransformInfoObjectConfig

