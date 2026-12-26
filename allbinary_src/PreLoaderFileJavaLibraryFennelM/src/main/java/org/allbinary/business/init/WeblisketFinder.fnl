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
;; package org.allbinary.business.init
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var WeblisketFinder {})
(tset package.loaded "org.allbinary.business.init.WeblisketFinder" WeblisketFinder)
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
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var SubDirectory (java_lazy "org.allbinary.logic.io.file.directory.SubDirectory"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set WeblisketFinder.__index WeblisketFinder)
(set WeblisketFinder.className "WeblisketFinder")
(set WeblisketFinder.javaClassName "org.allbinary.business.init.WeblisketFinder")
(fn WeblisketFinder._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pWeblisketFinder (CommonStrings.getInstance))
  (set self.subDirectory_pWeblisketFinder (SubDirectory.getInstance)))
(fn WeblisketFinder.getInstance []
  WeblisketFinder.instance_f)
(fn WeblisketFinder._jinit [self]
  (WeblisketFinder._init_fields self)
  self)
(fn WeblisketFinder.new [...]
  (var self (setmetatable {} WeblisketFinder))
  (WeblisketFinder._jinit self ...)
  self)
(fn WeblisketFinder.findAll [self path]
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings_pWeblisketFinder.START self "findAll")
      (do
        (values "__jreturn" (self.subDirectory_pWeblisketFinder:search WeblisketFinder.KEY (AbFile.createAbFile path)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pWeblisketFinder.EXCEPTION self "findAll" e)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
            (do
              (self.logUtil:put self.commonStrings_pWeblisketFinder.EXCEPTION self "findAll" e)))
          (set jf_ret_19 true) (set jf_val_19 nil)))))
  (if jf_ret_19 jf_val_19
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn WeblisketFinder.getInstallationPath [self file]
  (var jf_ret_21 false)
  (var jf_val_21 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var filePath (file:getPath))
      (var end_ (- (or (string.find filePath WeblisketFinder.KEY 1 true) 0) 1))
      (if (< end_ 0)
        (do
          (do
            (values "__jreturn" nil)))
        (do
          (do
            (values "__jreturn" (string.sub filePath (+ 0 1) end_))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
            (do
              (self.logUtil:put self.commonStrings_pWeblisketFinder.EXCEPTION self "getInstallationPath" e)))
          (set jf_ret_21 true) (set jf_val_21 nil)))))
  (if jf_ret_21 jf_val_21
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn WeblisketFinder.main [args]
  (var stringUtil (StringUtil.getInstance))
  (var vector (: (WeblisketFinder.getInstance) "findAll" stringUtil.EMPTY_STRING))
  (print (vector:size))
  (values))
(set WeblisketFinder.instance_f (WeblisketFinder.new))
(set WeblisketFinder.KEY "installerdata.dat")
WeblisketFinder

