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
;; package org.allbinary.logic.system.os
(var SystemProperties {})
(tset package.loaded "org.allbinary.logic.system.os.SystemProperties" SystemProperties)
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
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set SystemProperties.__index SystemProperties)
(set SystemProperties.className "SystemProperties")
(set SystemProperties.javaClassName "org.allbinary.logic.system.os.SystemProperties")
(fn SystemProperties._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.OS_NAME_pSystemProperties "os.name")
  (set self.OS_ARCH_pSystemProperties "os.arch")
  (set self.OS_VERSION_pSystemProperties "os.version")
  (set self.USER_HOME_pSystemProperties "user.home"))
(fn SystemProperties.getInstance []
  SystemProperties.instance_f)
(fn SystemProperties._jinit [self]
  (SystemProperties._init_fields self)
  self)
(fn SystemProperties.new [...]
  (var self (setmetatable {} SystemProperties))
  (SystemProperties._jinit self ...)
  self)
(fn SystemProperties.getName [self]
  ((. (require "java.lang.System") "getProperty") self.OS_NAME_pSystemProperties))
(fn SystemProperties.getArch [self]
  ((. (require "java.lang.System") "getProperty") self.OS_ARCH_pSystemProperties))
(fn SystemProperties.getVersion [self]
  ((. (require "java.lang.System") "getProperty") self.OS_VERSION_pSystemProperties))
(fn SystemProperties.getUserHomePath [self]
  ((. (require "java.lang.System") "getProperty") self.USER_HOME_pSystemProperties))
(fn SystemProperties.getJavaHome [self]
  (var jf_ret_23 false)
  (var jf_val_23 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "java.java.home"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self "getJavaHome()" e)
          (set jf_ret_23 true) (set jf_val_23 (. (StringUtil.getInstance) "NULL_STRING"))))))
  (if jf_ret_23 jf_val_23
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn SystemProperties.getTempDir [self]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "java.io.tmpdir"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self "getTempDir()" e)
          (set jf_ret_25 true) (set jf_val_25 (. (StringUtil.getInstance) "NULL_STRING"))))))
  (if jf_ret_25 jf_val_25
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn SystemProperties.getLibraryPath [self]
  (var jf_ret_27 false)
  (var jf_val_27 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "java.library.path"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self "getLibraryPath()" e)
          (set jf_ret_27 true) (set jf_val_27 (. (StringUtil.getInstance) "NULL_STRING"))))))
  (if jf_ret_27 jf_val_27
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn SystemProperties.getClassPath [self]
  (var jf_ret_29 false)
  (var jf_val_29 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "java.class.path"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self "getClassPath()" e)
          (set jf_ret_29 true) (set jf_val_29 (. (StringUtil.getInstance) "NULL_STRING"))))))
  (if jf_ret_29 jf_val_29
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn SystemProperties.getUserHome [self]
  (var jf_ret_31 false)
  (var jf_val_31 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "user.home"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self "getUserHome()" e)
          (set jf_ret_31 true) (set jf_val_31 (. (StringUtil.getInstance) "NULL_STRING"))))))
  (if jf_ret_31 jf_val_31
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn SystemProperties.getUserDir [self]
  (var jf_ret_33 false)
  (var jf_val_33 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((. (require "java.lang.System") "getProperty") "user.dir"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self "getUserDir()" e)
          (set jf_ret_33 true) (set jf_val_33 (. (StringUtil.getInstance) "NULL_STRING"))))))
  (if jf_ret_33 jf_val_33
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn SystemProperties.printUsage [self anyType]
  (print ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" "Usage: java -cp ") "append" (self:getClassPath)) "append" (. (CommonSeps.getInstance) "SPACE")) "append" (or (. ((. (require "allbinary_java") "get_class") anyType) "javaClassName") (. ((. (require "allbinary_java") "get_class") anyType) "className")))))
  (values))
(set SystemProperties.instance_f (SystemProperties.new))
SystemProperties

