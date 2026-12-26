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
;; package org.allbinary.business.installer
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var InitializeCloud {})
(tset package.loaded "org.allbinary.business.installer.InitializeCloud" InitializeCloud)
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
(var PATH_GLOBALS (java_lazy "org.allbinary.globals.PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbIOSystem (java_lazy "org.allbinary.logic.io.AbIOSystem"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FileUtil (java_lazy "org.allbinary.logic.io.file.FileUtil"))
(var Directory (java_lazy "org.allbinary.logic.io.file.directory.Directory"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set InitializeCloud.__index InitializeCloud)
(set InitializeCloud.className "InitializeCloud")
(set InitializeCloud.javaClassName "org.allbinary.business.installer.InitializeCloud")
(fn InitializeCloud._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn InitializeCloud._jinit [self]
  (InitializeCloud._init_fields self)
  self)
(fn InitializeCloud.new [...]
  (var self (setmetatable {} InitializeCloud))
  (InitializeCloud._jinit self ...)
  self)
(fn InitializeCloud.initialize [self cloud overwriteNewer overwriteAll current total]
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (: (AbIOSystem.getInstance) "isType" "com.vobject.appengine.java.io")
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append (URLGLOBALS.getWebappPath))
          (stringBuffer:append cloud)
          (stringBuffer:append (. (PATH_GLOBALS.getInstance) "DATA_PATH"))
          (var path (AbPath.new ((. (require "allbinary_java") "to_string") stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
          (stringBuffer:delete 0 (: stringBuffer "length"))
          (stringBuffer:append (URLGLOBALS.getWebappPath))
          (var realPath (AbPath.new ((. (require "allbinary_java") "to_string") stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
          (var file (AbFile.createAbFileFromAbPath path))
          (var fileBasicArrayList (: (Directory.getInstance) "search" file true))
          (var size (fileBasicArrayList:size))
          (stringBuffer:delete 0 (: stringBuffer "length"))
          (stringBuffer:append "Searched: ")
          (stringBuffer:append (path:toFileSystemString))
          (stringBuffer:append " BasicArrayList: ")
          (stringBuffer:appendint size)
          (var portion (- (band (+ (+ (java_idiv size total) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (var start (- (band (+ (* portion current) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (var end_ (- (band (+ (+ start portion) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (if (> end_ size)
            (do
              (set end_ size)))
          (stringBuffer:append " Section: ")
          (stringBuffer:appendint start)
          (stringBuffer:append " - ")
          (stringBuffer:appendint end_)
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "initialize()")
          (var nextFile nil)
          (for [index start (- end_ 1)]
            (set nextFile (fileBasicArrayList:get index))
            (if (nextFile:isDirectory)
              nil
              (do
                (: (FileUtil.getInstance) "copyToCloud" nextFile path realPath cloud overwriteNewer overwriteAll))))
          (self.logUtil:putF "Copied Files To Cloud" self "initialize()")))
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put "Unable to copy installer files into cloud" self "initialize()" e)
          (set jf_ret_18 true) (set jf_val_18 false)))))
  (if jf_ret_18 jf_val_18
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(set InitializeCloud.CLOUD "cloud/")
(set InitializeCloud.CLOUD_UPDATE "cloudupdate/")
InitializeCloud

