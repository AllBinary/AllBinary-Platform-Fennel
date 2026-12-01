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
;; package views.business.context.modules.storefront.customizer
(var CustomizerUtil {})
(tset package.loaded "views.business.context.modules.storefront.customizer.CustomizerUtil" CustomizerUtil)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var TransformInfoEntity (java_lazy "org.allbinary.data.tables.transform.info.TransformInfoEntity"))
(var TransformInfoEntityBuilder (java_lazy "org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var TransformInfo (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfo"))
(var TransformInfoHttpInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TransformInfoObjectConfigInterface (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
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
(set CustomizerUtil.__index CustomizerUtil)
(set CustomizerUtil.className "CustomizerUtil")
(set CustomizerUtil.javaClassName "views.business.context.modules.storefront.customizer.CustomizerUtil")
(fn CustomizerUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn CustomizerUtil.getInstance []
  CustomizerUtil.instance_f)
(fn CustomizerUtil._jinit [self]
  (CustomizerUtil._init_fields self)
  self)
(fn CustomizerUtil.new [...]
  (var self (setmetatable {} CustomizerUtil))
  (CustomizerUtil._jinit self ...)
  self)
(fn CustomizerUtil.getTransformInfoInterfaceToCustomize [self customizerTransformInfoInterface transformInfoInterface]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "View Name: ") ((. (require "allbinary_java") "to_string") (customizerTransformInfoInterface:getName))) self "getTransformInfoInterfaceToCustomize()")))
  (var transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
  (var viewName (transformInfoInterface:getName))
  (var httpTransformInfoInterface customizerTransformInfoInterface)
  (var customizedTransformInfoInterface (transformInfoEntityInterface:get viewName (httpTransformInfoInterface:getPropertiesHashMap) (httpTransformInfoInterface:getPageContext)))
  customizedTransformInfoInterface)
(fn CustomizerUtil.getTransformInfoObjectConfigComponentNodesToCustomize [self customizerTransformInfoInterface transformInfoInterface]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "View Name: ") ((. (require "allbinary_java") "to_string") (customizerTransformInfoInterface:getName))) self "getTransformInfoObjectConfigComponentNodesToCustomize()")))
  (var transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
  (var viewName (transformInfoInterface:getName))
  (var httpTransformInfoInterface customizerTransformInfoInterface)
  (var customizedTransformInfoInterface (transformInfoEntityInterface:get viewName (httpTransformInfoInterface:getPropertiesHashMap) (httpTransformInfoInterface:getPageContext)))
  (self:getTransformInfoObjectConfigComponentNodes customizedTransformInfoInterface))
(fn CustomizerUtil.getTransformInfoObjectConfigComponentNodes [self transformInfoInterface]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "View Name: ") ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self "getTransformInfoObjectConfigComponentNodes()")))
  (var transformInfoObjectConfigInterface (transformInfoInterface:getObjectConfigInterface))
  (transformInfoObjectConfigInterface:getTransforms))
(fn CustomizerUtil.getTransformInfoObjectConfigGroupComponentNodes [self transformInfoInterface]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "View Name: ") ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self "getTransformInfoObjectConfigComponentNodes()")))
  (var transformInfoObjectConfigInterface (transformInfoInterface:getObjectConfigInterface))
  (transformInfoObjectConfigInterface:getGroupTransforms))
(fn CustomizerUtil.insert [self transformInfoInterface domNodeInterface]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "View Name: ") ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self "insert()")))
  (var transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
  (var allViewsToBeModified (self:getTransformInfoObjectConfigGroupComponentNodes transformInfoInterface))
  (var document (DomDocumentHelper.create))
  (document:appendChild (domNodeInterface:toXmlNode document))
  (var documentString (XmlDocumentHelper.toString document))
  (var stringBuffer (StringMaker.new))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (stringBuffer:append "Total Views For Modification: ")
      (stringBuffer:appendint (allViewsToBeModified:size))
      (stringBuffer:append " New Xml/Data: ")
      (stringBuffer:append documentString)
      (self.logUtil:putF (tostring stringBuffer) self "insert()")))
  (transformInfoInterface:setData documentString)
  (var size (allViewsToBeModified:size))
  (for [index 0 (- size 1)]
    (var transformInfo (allViewsToBeModified:get index))
    (var viewNameOfViewToBeModified (transformInfo:getName))
    (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
      (do
        (stringBuffer:delete 0 (: stringBuffer "length"))
        (stringBuffer:append (transformInfoInterface:getName))
        (stringBuffer:append " is modifying view: ")
        (stringBuffer:append viewNameOfViewToBeModified)
        (self.logUtil:putF (tostring stringBuffer) self "insert()")))
    (var httpTransformInfoInterface transformInfoInterface)
    (var specifiedTransformInfoInterface (transformInfoEntityInterface:get viewNameOfViewToBeModified (httpTransformInfoInterface:getPropertiesHashMap) (httpTransformInfoInterface:getPageContext)))
    (if (rawequal specifiedTransformInfoInterface nil)
      (do
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
          (do
            (stringBuffer:delete 0 (: stringBuffer "length"))
            (stringBuffer:append (transformInfoInterface:getName))
            (stringBuffer:append " is unable to add data to view: ")
            (stringBuffer:append viewNameOfViewToBeModified)
            (stringBuffer:append " since it does not exist")
            (self.logUtil:putF (tostring stringBuffer) self "insert()"))))
      (do
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
          (do
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName)) ((. (require "allbinary_java") "to_string") " is adding data to view: "))) ((. (require "allbinary_java") "to_string") viewNameOfViewToBeModified)) self "insert()")))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
          (do
            (stringBuffer:delete 0 (: stringBuffer "length"))
            (stringBuffer:append viewNameOfViewToBeModified)
            (stringBuffer:append " is changing data in ")
            (stringBuffer:append (tostring (specifiedTransformInfoInterface:getDataFilePath)))
            (stringBuffer:append " to the following data:\n")
            (stringBuffer:append documentString)
            (self.logUtil:putF (tostring stringBuffer) self "insert()")))
        (self:write specifiedTransformInfoInterface documentString)))))
(fn CustomizerUtil.write [self specifiedTransformInfoInterface documentString]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "View Name: ") ((. (require "allbinary_java") "to_string") (specifiedTransformInfoInterface:getName))) self "write()")))
  (var transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
  (specifiedTransformInfoInterface:setData documentString)
  (transformInfoEntityInterface:update (specifiedTransformInfoInterface:toHashMap))
  (values))
(fn CustomizerUtil.getViewDataForComponentsInObjectConfig [self transformInfoInterface]
  (var jf_ret_24 false)
  (var jf_pack_24 nil)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "View Name: ") ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self "getViewDataForComponentsInObjectConfig()")))
  (var transformInfoObjectConfigInterface (transformInfoInterface:getObjectConfigInterface))
  (var allViewsToBeModified (transformInfoObjectConfigInterface:getGroupTransforms))
  (var transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
  (var size (allViewsToBeModified:size))
  (for [index 0 (- size 1) &until jf_ret_24]
    (var nextTransformInfoInterface (allViewsToBeModified:get index))
    (var viewNameOfViewToBeModified (nextTransformInfoInterface:getName))
    (var httpTransformInfoInterface transformInfoInterface)
    (var specifiedTransformInfoInterface (transformInfoEntityInterface:get viewNameOfViewToBeModified (httpTransformInfoInterface:getPropertiesHashMap) (httpTransformInfoInterface:getPageContext)))
    (set jf_ret_24 true) (set jf_pack_24 (table.pack (specifiedTransformInfoInterface:getDataDocument))))
  (if jf_ret_24 (if jf_pack_24 (table.unpack jf_pack_24 1 jf_pack_24.n))
    (do
    (error ((. (require "java.lang.Exception") "new") "No Components Specified in ObjectConfig") 0)
    (values))))
(set CustomizerUtil.instance_f (CustomizerUtil.new))
CustomizerUtil

