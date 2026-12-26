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
;; package org.allbinary.globals
(var Globals {})
(tset package.loaded "org.allbinary.globals.Globals" Globals)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var WebappClassLoaderInfo (java_lazy "org.allbinary.logic.system.loader.WebappClassLoaderInfo"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AppUrlGlobals (java_lazy "org.allbinary.globals.AppUrlGlobals"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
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
(set Globals.__index Globals)
(set Globals.className "Globals")
(set Globals.javaClassName "org.allbinary.globals.Globals")
(fn Globals._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn Globals.getInstance []
  Globals.instance_f)
(fn Globals._jinit [self]
  (Globals._init_fields self)
  self)
(fn Globals.new [...]
  (var self (setmetatable {} Globals))
  (Globals._jinit self ...)
  self)
(fn Globals.init [self classLoader pathString]
  (var commonStrings (CommonStrings.getInstance))
  (var appUrlGlobals (AppUrlGlobals.new))
  (appUrlGlobals:setWebappPath pathString)
  (URLGLOBALS.init appUrlGlobals)
  (WebappClassLoaderInfo.setLoader classLoader)
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Setting Up AllBinary System Configuration Args: ")
  (stringBuffer:append pathString)
  (stringBuffer:append " ClassLoader: ")
  (stringBuffer:append (or (. ((. (require "allbinary_java") "get_class") classLoader) "javaClassName") (. ((. (require "allbinary_java") "get_class") classLoader) "className")))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self commonStrings.INIT)
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (stringValidationUtil:isEmpty pathString)
    (do
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append "No Path Provided. Using Process Path: ")
      (stringBuffer:append pathString)
      (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
      (stringBuffer:append (. (CommonSeps.getInstance) "EQUALS"))
      (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
      (stringBuffer:append (URLGLOBALS.getWebappPath))
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self commonStrings.INIT)))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append "Webapp Path Set To: ")
  (stringBuffer:append (URLGLOBALS.getWebappPath))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self commonStrings.INIT)
  (values))
(set Globals.instance_f (Globals.new))
Globals

