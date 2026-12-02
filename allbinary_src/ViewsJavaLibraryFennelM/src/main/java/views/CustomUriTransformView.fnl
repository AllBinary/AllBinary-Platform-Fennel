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
;; package views
(var CustomUriTransformView {})
(tset package.loaded "views.CustomUriTransformView" CustomUriTransformView)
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
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var ServiceClientInformationInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory"))
(var TransformInfoCustomUriTransformer (java_lazy "org.allbinary.logic.visual.transform.TransformInfoCustomUriTransformer"))
(var TransformInterface (java_lazy "org.allbinary.logic.visual.transform.TransformInterface"))
(var TransformDocumentFactory (java_lazy "org.allbinary.logic.visual.transform.data.TransformDocumentFactory"))
(var TransformDocumentInterface (java_lazy "org.allbinary.logic.visual.transform.data.TransformDocumentInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set CustomUriTransformView.__index CustomUriTransformView)
(set CustomUriTransformView.className "CustomUriTransformView")
(set CustomUriTransformView.javaClassName "views.CustomUriTransformView")
(set CustomUriTransformView.java_implements " TransformInterface ")
(do
  (set CustomUriTransformView.java_interfaces (fn []
      [TransformInterface])))
(fn CustomUriTransformView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
  (if (= self.transformInfoInterface nil)
    (do
      (set self.transformInfoInterface nil)))
  (if (= self.transformDocumentInterface nil)
    (do
      (set self.transformDocumentInterface nil)))
  (set self.NO_TYPE 0))
(fn CustomUriTransformView._jinit [self transformInfoInterface]
  (CustomUriTransformView._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "View Name: ") ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self self.commonStrings.CONSTRUCTOR)))
  (self:setTransformInfoInterface transformInfoInterface)
  (self:setTransformDocumentInterface (TransformDocumentFactory.getInstance))
  self)
(fn CustomUriTransformView.new [...]
  (var self (setmetatable {} CustomUriTransformView))
  (CustomUriTransformView._jinit self ...)
  self)
(fn CustomUriTransformView.getTypeId [self]
  self.NO_TYPE)
(fn CustomUriTransformView.getTransformInfoInterface [self]
  self.transformInfoInterface)
(fn CustomUriTransformView.setTransformInfoInterface [self transformInfoInterface]
  (set self.transformInfoInterface transformInfoInterface))
(fn CustomUriTransformView.getTransformDocumentInterface [self]
  self.transformDocumentInterface)
(fn CustomUriTransformView.setTransformDocumentInterface [self transformDocumentInterface]
  (set self.transformDocumentInterface transformDocumentInterface))
(fn CustomUriTransformView.toXmlDoc [self]
  (self.transformDocumentInterface:getDoc))
(fn CustomUriTransformView.getDoc [self]
  (var document (: (self:getTransformInfoInterface) "getDataDocument"))
  (var dataNode (: (: (self:getTransformDocumentInterface) "getDoc") "importNode" (document:getFirstChild) true))
  (if (not (rawequal dataNode nil))
    (do
      (: (: (self:getTransformDocumentInterface) "getBaseNode") "appendChild" dataNode)))
  (: (self:getTransformDocumentInterface) "getDoc"))
(fn CustomUriTransformView.view [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var success (XmlDocumentHelper.toString (self:getDoc)))
      (var result (: (TransformInfoCustomUriTransformer.new self.abeClientInformation (self:getTransformInfoInterface)) "translate" success))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "view()" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
CustomUriTransformView

