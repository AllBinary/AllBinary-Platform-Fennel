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
(var BasicUriResolver {})
(tset package.loaded "org.allbinary.data.tree.dom.BasicUriResolver" BasicUriResolver)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var TransformInfoTemplateData (java_lazy "org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set BasicUriResolver.__index BasicUriResolver)
(set BasicUriResolver.className "BasicUriResolver")
(set BasicUriResolver.javaClassName "org.allbinary.data.tree.dom.BasicUriResolver")
(set BasicUriResolver.java_implements " URIResolver ")
(do
  (set BasicUriResolver.java_interfaces (fn []
      [URIResolver])))
(fn BasicUriResolver._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.uriResolverStrings_pBasicUriResolver (URIResolverStrings.getInstance))
  (if (= self.extension_pBasicUriResolver nil)
    (do
      (set self.extension_pBasicUriResolver nil))))
(fn BasicUriResolver._jinit [self extension]
  (BasicUriResolver._init_fields self)
  (set self.extension_pBasicUriResolver extension)
  self)
(fn BasicUriResolver.new [...]
  (var self (setmetatable {} BasicUriResolver))
  (BasicUriResolver._jinit self ...)
  self)
(fn BasicUriResolver.getExtension [self]
  self.extension_pBasicUriResolver)
(fn BasicUriResolver.resolve [self href base]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (URLGLOBALS.getMainPath))
      (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))
      (stringBuffer:append href)
      (var abPath (AbFilePath.new ((. (require "allbinary_java") "to_string") stringBuffer)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "XMLLOGGING"))
        (do
          (stringBuffer:delete 0 (: stringBuffer "length"))
          (stringBuffer:append self.uriResolverStrings_pBasicUriResolver.ATTEMPT)
          (stringBuffer:append href)
          (stringBuffer:append self.uriResolverStrings_pBasicUriResolver.BASE)
          (stringBuffer:append base)
          (stringBuffer:append self.uriResolverStrings_pBasicUriResolver.NEW_PATH)
          (stringBuffer:append ((. (require "allbinary_java") "to_string") abPath))
          (stringBuffer:append self.uriResolverStrings_pBasicUriResolver.NOTE)
          (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))
          (stringBuffer:append self.uriResolverStrings_pBasicUriResolver.URL_GLOBAL)
          (stringBuffer:append self.uriResolverStrings_pBasicUriResolver.REQUIRED_EXTENSION)
          (stringBuffer:append self.extension_pBasicUriResolver)
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.uriResolverStrings_pBasicUriResolver.RESOLVE)))
      (do
        (values "__jreturn" (StreamSource.new (: (CryptFileReader.new (. (TransformInfoTemplateData.getInstance) "UNCRYPTED_EXTENSION") (. (TransformInfoTemplateData.getInstance) "ENCRYPTED_EXTENSION")) "getInputStream" abPath)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "TransformerException")
        (do
          (set try_ok true)
          (var e try_error)
          (error e 0)) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (error (java_exception "TransformerException" e) 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn BasicUriResolver.toString [self]
  (var jf_ret_28 false)
  (var jf_val_28 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (URLGLOBALS.getMainPath))
      (stringBuffer:append (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))
      (stringBuffer:append self.uriResolverStrings_pBasicUriResolver.IMPORT_URL)
      (do
        (values "__jreturn" ((. (require "allbinary_java") "to_string") stringBuffer))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (set jf_ret_28 true) (set jf_val_28 "BasicUriResolver - Does not work without webapp path should be changed")))))
  (if jf_ret_28 jf_val_28
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(do
  (set BasicUriResolver.__tostring (fn [self]
      (self:toString))))
BasicUriResolver

