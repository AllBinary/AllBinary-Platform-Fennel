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
      (self.logUtil:putF (.. "View Name: " ((. (require "allbinary_java") "to_string") (customizerTransformInfoInterface:getName))) self "getTransformInfoInterfaceToCustomize()")))
  (var transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
  (var viewName (transformInfoInterface:getName))
  (var httpTransformInfoInterface customizerTransformInfoInterface)
  (var customizedTransformInfoInterface (transformInfoEntityInterface:get viewName (httpTransformInfoInterface:getPropertiesHashMap) (httpTransformInfoInterface:getPageContext)))
  customizedTransformInfoInterface)
(fn CustomizerUtil.getTransformInfoObjectConfigComponentNodesToCustomize [self customizerTransformInfoInterface transformInfoInterface]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "View Name: " ((. (require "allbinary_java") "to_string") (customizerTransformInfoInterface:getName))) self "getTransformInfoObjectConfigComponentNodesToCustomize()")))
  (var transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
  (var viewName (transformInfoInterface:getName))
  (var httpTransformInfoInterface customizerTransformInfoInterface)
  (var customizedTransformInfoInterface (transformInfoEntityInterface:get viewName (httpTransformInfoInterface:getPropertiesHashMap) (httpTransformInfoInterface:getPageContext)))
  (self:getTransformInfoObjectConfigComponentNodes customizedTransformInfoInterface))
(fn CustomizerUtil.getTransformInfoObjectConfigComponentNodes [self transformInfoInterface]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "View Name: " ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self "getTransformInfoObjectConfigComponentNodes()")))
  (var transformInfoObjectConfigInterface (transformInfoInterface:getObjectConfigInterface))
  (transformInfoObjectConfigInterface:getTransforms))
(fn CustomizerUtil.getTransformInfoObjectConfigGroupComponentNodes [self transformInfoInterface]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "View Name: " ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self "getTransformInfoObjectConfigComponentNodes()")))
  (var transformInfoObjectConfigInterface (transformInfoInterface:getObjectConfigInterface))
  (transformInfoObjectConfigInterface:getGroupTransforms))
(fn CustomizerUtil.insert [self transformInfoInterface domNodeInterface]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "View Name: " ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self "insert()")))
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
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "insert()")))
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
        (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "insert()")))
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
            (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "insert()"))))
      (do
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
          (do
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName)) (.. " is adding data to view: " ((. (require "allbinary_java") "to_string") viewNameOfViewToBeModified))) self "insert()")))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
          (do
            (stringBuffer:delete 0 (: stringBuffer "length"))
            (stringBuffer:append viewNameOfViewToBeModified)
            (stringBuffer:append " is changing data in ")
            (stringBuffer:append ((. (require "allbinary_java") "to_string") (specifiedTransformInfoInterface:getDataFilePath)))
            (stringBuffer:append " to the following data:\n")
            (stringBuffer:append documentString)
            (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "insert()")))
        (self:write specifiedTransformInfoInterface documentString)))))
(fn CustomizerUtil.write [self specifiedTransformInfoInterface documentString]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "View Name: " ((. (require "allbinary_java") "to_string") (specifiedTransformInfoInterface:getName))) self "write()")))
  (var transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
  (specifiedTransformInfoInterface:setData documentString)
  (transformInfoEntityInterface:update (specifiedTransformInfoInterface:toHashMap))
  (values))
(fn CustomizerUtil.getViewDataForComponentsInObjectConfig [self transformInfoInterface]
  (var jf_ret_31 false)
  (var jf_pack_31 nil)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "View Name: " ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self "getViewDataForComponentsInObjectConfig()")))
  (var transformInfoObjectConfigInterface (transformInfoInterface:getObjectConfigInterface))
  (var allViewsToBeModified (transformInfoObjectConfigInterface:getGroupTransforms))
  (var transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
  (var size (allViewsToBeModified:size))
  (for [index 0 (- size 1) &until jf_ret_31]
    (var nextTransformInfoInterface (allViewsToBeModified:get index))
    (var viewNameOfViewToBeModified (nextTransformInfoInterface:getName))
    (var httpTransformInfoInterface transformInfoInterface)
    (var specifiedTransformInfoInterface (transformInfoEntityInterface:get viewNameOfViewToBeModified (httpTransformInfoInterface:getPropertiesHashMap) (httpTransformInfoInterface:getPageContext)))
    (set jf_ret_31 true) (set jf_pack_31 (table.pack (specifiedTransformInfoInterface:getDataDocument))))
  (if jf_ret_31 (if jf_pack_31 (table.unpack jf_pack_31 1 jf_pack_31.n))
    (do
    (error ((. (require "java.lang.Exception") "new") "No Components Specified in ObjectConfig") 0)
    (values))))
(set CustomizerUtil.instance_f (CustomizerUtil.new))
CustomizerUtil

