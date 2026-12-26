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
;; package org.allbinary.logic.system.security.licensing.registration
(var RegistrationConfiguration {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration" RegistrationConfiguration)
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
(var DataInputStream (java_lazy "java.io.DataInputStream"))
(var InputStream (java_lazy "java.io.InputStream"))
(var OutputStream (java_lazy "java.io.OutputStream"))
(var AbDataOutputStream (java_lazy "org.allbinary.logic.io.AbDataOutputStream"))
(var FileStreamFactory (java_lazy "org.allbinary.logic.io.FileStreamFactory"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var FileFactory (java_lazy "org.allbinary.logic.io.file.FileFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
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
(set RegistrationConfiguration.__index RegistrationConfiguration)
(set RegistrationConfiguration.className "RegistrationConfiguration")
(set RegistrationConfiguration.javaClassName "org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration")
(fn RegistrationConfiguration._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.registrationCode_pRegistrationConfiguration "No Registration Code")
  (set self.NAME "registrationid")
  (set self.FILE_pRegistrationConfiguration "Registration.dat"))
(fn RegistrationConfiguration._jinit [self]
  (RegistrationConfiguration._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (: (FileFactory.getInstance) "isFile" self.FILE_pRegistrationConfiguration)
        (do
          (self:read))
        (do
          (self:write))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn RegistrationConfiguration.new [...]
  (var self (setmetatable {} RegistrationConfiguration))
  (RegistrationConfiguration._jinit self ...)
  self)
(fn RegistrationConfiguration.getInstance []
  RegistrationConfiguration.SINGLETON)
(fn RegistrationConfiguration.read [self]
  (var fileInputStreamFactory (FileStreamFactory.getInstance))
  (var fileInputStream (fileInputStreamFactory:getFileInputStreamInstance (. (StringUtil.getInstance) "EMPTY_STRING") self.FILE_pRegistrationConfiguration))
  (var dataInputStream (DataInputStream.new fileInputStream))
  (self:setRegistrationCode (dataInputStream:readUTF))
  (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Read Configuration: ") "append" ((. (require "allbinary_java") "to_string") self))) self "read")
  (values))
(fn RegistrationConfiguration.write [self]
  (var dataOutputStream nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Write Configuration: ") "append" ((. (require "allbinary_java") "to_string") self))) self "write")
      (var fileInputStreamFactory (FileStreamFactory.getInstance))
      (var fileOutputStream (fileInputStreamFactory:getFileOutputStreamInstance (. (StringUtil.getInstance) "EMPTY_STRING") self.FILE_pRegistrationConfiguration))
      (set dataOutputStream (AbDataOutputStream.new fileOutputStream))
      (dataOutputStream:writeUTF (self:getRegistrationCode))
      (dataOutputStream:flush)
      (values))))
  (do
    (: (StreamUtil.getInstance) "close" dataOutputStream))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn RegistrationConfiguration.toString [self]
  ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Registration Code: ") "append" (self:getRegistrationCode))))
(do
  (set RegistrationConfiguration.__tostring (fn [self]
      (self:toString))))
(fn RegistrationConfiguration.setRegistrationCode [self registrationCode]
  (set self.registrationCode_pRegistrationConfiguration registrationCode))
(fn RegistrationConfiguration.getRegistrationCode [self]
  self.registrationCode_pRegistrationConfiguration)
(set RegistrationConfiguration.SINGLETON (RegistrationConfiguration.new))
RegistrationConfiguration

