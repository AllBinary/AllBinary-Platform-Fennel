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
;; package org.allbinary.data.tree.dom
(var StoreUriResolver {})
(tset package.loaded "org.allbinary.data.tree.dom.StoreUriResolver" StoreUriResolver)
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
(var Source (java_lazy "javax.xml.transform.Source"))
(var TransformerException (java_lazy "javax.xml.transform.TransformerException"))
(var URIResolver (java_lazy "javax.xml.transform.URIResolver"))
(var StreamSource (java_lazy "javax.xml.transform.stream.StreamSource"))
(var FREEBLISKET_PATH_GLOBALS (java_lazy "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CryptFileReader (java_lazy "org.allbinary.logic.control.crypt.file.CryptFileReader"))
(var AbFilePath (java_lazy "org.allbinary.logic.io.path.AbFilePath"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var TransformInfoHttpStoreInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TransformInfoTemplateData (java_lazy "org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var BasicUriResolver (java_lazy "org.allbinary.data.tree.dom.BasicUriResolver"))
(var URIResolverStrings (java_lazy "org.allbinary.data.tree.dom.URIResolverStrings"))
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
(set StoreUriResolver.__index StoreUriResolver)
(set StoreUriResolver.className "StoreUriResolver")
(set StoreUriResolver.javaClassName "org.allbinary.data.tree.dom.StoreUriResolver")
(set StoreUriResolver.java_implements " URIResolver ")
(do
  (set StoreUriResolver.java_interfaces (fn []
      [URIResolver])))
(fn StoreUriResolver._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.uriResolverStrings (URIResolverStrings.getInstance))
  (if (= self.basicURIResolver nil)
    (do
      (set self.basicURIResolver nil)))
  (if (= self.parentTransformInfoInterface nil)
    (do
      (set self.parentTransformInfoInterface nil))))
(fn StoreUriResolver._jinit [self parentTransformInfoInterface basicURIResolver]
  (StoreUriResolver._init_fields self)
  (set self.parentTransformInfoInterface parentTransformInfoInterface)
  (set self.basicURIResolver basicURIResolver)
  self)
(fn StoreUriResolver.new [...]
  (var self (setmetatable {} StoreUriResolver))
  (StoreUriResolver._jinit self ...)
  self)
(fn StoreUriResolver.resolve [self href base]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (var transformInfoHttpStoreInterface self.parentTransformInfoInterface)
      (: (: (: (: (stringBuffer:append (URLGLOBALS.getMainPath)) "append" (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH")) "append" (transformInfoHttpStoreInterface:getStoreName)) "append" (. (AbPathData.getInstance) "SEPARATOR")) "append" href)
      (var fileAbPath (AbFilePath.new (tostring stringBuffer)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "XMLLOGGING"))
        (do
          (stringBuffer:delete 0 (: stringBuffer "length"))
          (stringBuffer:append self.uriResolverStrings.ATTEMPT)
          (stringBuffer:append href)
          (stringBuffer:append self.uriResolverStrings.BASE)
          (stringBuffer:append base)
          (stringBuffer:append self.uriResolverStrings.NEW_PATH)
          (stringBuffer:append (tostring fileAbPath))
          (stringBuffer:append self.uriResolverStrings.NOTE)
          (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))
          (stringBuffer:append self.uriResolverStrings.URL_GLOBAL)
          (stringBuffer:append self.uriResolverStrings.REQUIRED_EXTENSION)
          (stringBuffer:append (self.basicURIResolver:getExtension))
          (self.logUtil:putF (tostring stringBuffer) self self.uriResolverStrings.RESOLVE)))
      (do
        (values "__jreturn" (StreamSource.new (: (CryptFileReader.new (. (TransformInfoTemplateData.getInstance) "UNCRYPTED_EXTENSION") (. (TransformInfoTemplateData.getInstance) "ENCRYPTED_EXTENSION")) "getInputStream" fileAbPath)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn StoreUriResolver.toString [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (.. ((. (require "allbinary_java") "to_string") (+ (URLGLOBALS.getMainPath) (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))) ((. (require "allbinary_java") "to_string") "{Store Name if Any}/{import url}")))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      "StoreUriResolver - Does not work without webapp path should be changed")
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (set StoreUriResolver.__tostring (fn [self]
      (self:toString))))
StoreUriResolver

