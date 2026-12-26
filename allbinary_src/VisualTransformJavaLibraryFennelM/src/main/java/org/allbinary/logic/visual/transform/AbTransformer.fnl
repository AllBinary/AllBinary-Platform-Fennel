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
  (if (= self.transformInfoInterface_pAbTransformer nil)
    (do
      (set self.transformInfoInterface_pAbTransformer nil)))
  (if (= self.inputStream_pAbTransformer nil)
    (do
      (set self.inputStream_pAbTransformer nil)))
  (if (= self.uriResolver_pAbTransformer nil)
    (do
      (set self.uriResolver_pAbTransformer nil))))
(fn AbTransformer._jinit [self transformInfoInterface]
  (AbTransformer._init_fields self)
  (set self.transformInfoInterface_pAbTransformer transformInfoInterface)
  self)
(fn AbTransformer.new [...]
  (var self (setmetatable {} AbTransformer))
  (AbTransformer._jinit self ...)
  self)
(fn AbTransformer.getTransformInfoInterface [self]
  self.transformInfoInterface_pAbTransformer)
(fn AbTransformer.setInputStream [self inputStream]
  (set self.inputStream_pAbTransformer inputStream))
(fn AbTransformer.setURIResolver [self uriResolver]
  (set self.uriResolver_pAbTransformer uriResolver))
(fn AbTransformer.getInputStream [self]
  self.inputStream_pAbTransformer)
(fn AbTransformer.getURIResolver [self]
  self.uriResolver_pAbTransformer)
(fn AbTransformer.getStreamSource [self]
  (StreamSource.new (self:getInputStream)))
(fn AbTransformer.translate [self xmlDocumentStr]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "XMLLOGGING"))
        (do
          (self.logUtil:putF (.. "xml: \n" ((. (require "allbinary_java") "to_string") xmlDocumentStr)) self "translate(String xmlDocumentStr)")))
      (if (rawequal (self:getURIResolver) nil)
        (do
          (error ((. (require "java.lang.Exception") "new") "No URIResolver") 0)))
      (var result (: (XslHelper.getInstance) "translate" (self:getURIResolver) (StreamSource.new (self:getInputStream)) (StreamSource.new (StringBufferInputStream.new xmlDocumentStr))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "XSLLOGGING"))
        (do
          (self.logUtil:putF (.. "translated xml: " ((. (require "allbinary_java") "to_string") result)) self "translate(String xmlDocumentStr)")))
      (var transformInfoObjectConfigGeneratorInterface (: (TransformInfoObjectConfigGeneratorFactory.getInstance) "getInstance" (self:getTransformInfoInterface)))
      (do
        (values "__jreturn" (transformInfoObjectConfigGeneratorInterface:process result))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
            (do
              (self.logUtil:put (self.transformInfoInterface_pAbTransformer:log) self "translate(document)" e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
AbTransformer

