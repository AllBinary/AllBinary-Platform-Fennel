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
;; package org.allbinary.logic.visual.transform
(var AbTransformer {})
(tset package.loaded "org.allbinary.logic.visual.transform.AbTransformer" AbTransformer)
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
(var InputStream (java_lazy "java.io.InputStream"))
(var StringBufferInputStream (java_lazy "java.io.StringBufferInputStream"))
(var URIResolver (java_lazy "javax.xml.transform.URIResolver"))
(var StreamSource (java_lazy "javax.xml.transform.stream.StreamSource"))
(var XslHelper (java_lazy "org.allbinary.data.tree.dom.XslHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TransformInfoObjectConfigGenerator (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGenerator"))
(var TransformInfoObjectConfigGeneratorFactory (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var BasicTransformerInterface (require "org.allbinary.logic.visual.transform.BasicTransformerInterface"))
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
(set AbTransformer.__index AbTransformer)
(set AbTransformer.className "AbTransformer")
(set AbTransformer.javaClassName "org.allbinary.logic.visual.transform.AbTransformer")
(set AbTransformer.java_implements " BasicTransformerInterface ")
(do
  (set AbTransformer.java_interfaces (fn []
      [BasicTransformerInterface])))
(fn AbTransformer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.transformInfoInterface nil)
    (do
      (set self.transformInfoInterface nil)))
  (if (= self.inputStream nil)
    (do
      (set self.inputStream nil)))
  (if (= self.uriResolver nil)
    (do
      (set self.uriResolver nil))))
(fn AbTransformer._jinit [self transformInfoInterface]
  (AbTransformer._init_fields self)
  (set self.transformInfoInterface transformInfoInterface)
  self)
(fn AbTransformer.new [...]
  (var self (setmetatable {} AbTransformer))
  (AbTransformer._jinit self ...)
  self)
(fn AbTransformer.getTransformInfoInterface [self]
  self.transformInfoInterface)
(fn AbTransformer.setInputStream [self inputStream]
  (set self.inputStream inputStream))
(fn AbTransformer.setURIResolver [self uriResolver]
  (set self.uriResolver uriResolver))
(fn AbTransformer.getInputStream [self]
  self.inputStream)
(fn AbTransformer.getURIResolver [self]
  self.uriResolver)
(fn AbTransformer.getStreamSource [self]
  (StreamSource.new (self:getInputStream)))
(fn AbTransformer.translate [self xmlDocumentStr]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "XMLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "xml: \n") ((. (require "allbinary_java") "to_string") xmlDocumentStr)) self "translate(String xmlDocumentStr)")))
      (if (rawequal (self:getURIResolver) nil)
        (do
          (error ((. (require "java.lang.Exception") "new") "No URIResolver") 0)))
      (var result (: (XslHelper.getInstance) "translate" (self:getURIResolver) (StreamSource.new (self:getInputStream)) (StreamSource.new (StringBufferInputStream.new xmlDocumentStr))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "XSLLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "translated xml: ") ((. (require "allbinary_java") "to_string") result)) self "translate(String xmlDocumentStr)")))
      (var transformInfoObjectConfigGeneratorInterface (: (TransformInfoObjectConfigGeneratorFactory.getInstance) "getInstance" (self:getTransformInfoInterface)))
      (do
        (values "__jreturn" (transformInfoObjectConfigGeneratorInterface:process result))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put (self.transformInfoInterface:log) self "translate(document)" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
AbTransformer

