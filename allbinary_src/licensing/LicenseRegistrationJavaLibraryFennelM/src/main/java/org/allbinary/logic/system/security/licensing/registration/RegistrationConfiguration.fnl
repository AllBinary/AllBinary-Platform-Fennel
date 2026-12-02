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
(set RegistrationConfiguration.__index RegistrationConfiguration)
(set RegistrationConfiguration.className "RegistrationConfiguration")
(set RegistrationConfiguration.javaClassName "org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration")
(fn RegistrationConfiguration._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.registrationCode "No Registration Code")
  (set self.NAME "registrationid")
  (set self.FILE "Registration.dat"))
(fn RegistrationConfiguration._jinit [self]
  (RegistrationConfiguration._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (: (FileFactory.getInstance) "isFile" self.FILE)
        (do
          (self:read))
        (do
          (self:write))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
  self)
(fn RegistrationConfiguration.new [...]
  (var self (setmetatable {} RegistrationConfiguration))
  (RegistrationConfiguration._jinit self ...)
  self)
(fn RegistrationConfiguration.getInstance []
  RegistrationConfiguration.SINGLETON)
(fn RegistrationConfiguration.read [self]
  (var fileInputStreamFactory (FileStreamFactory.getInstance))
  (var fileInputStream (fileInputStreamFactory:getFileInputStreamInstance (. (StringUtil.getInstance) "EMPTY_STRING") self.FILE))
  (var dataInputStream (DataInputStream.new fileInputStream))
  (self:setRegistrationCode (dataInputStream:readUTF))
  (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" "Read Configuration: ") "append" (tostring self))) self "read")
  (values))
(fn RegistrationConfiguration.write [self]
  (var dataOutputStream nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Write Configuration: ") "append" (tostring self))) self "write")
      (var fileInputStreamFactory (FileStreamFactory.getInstance))
      (var fileOutputStream (fileInputStreamFactory:getFileOutputStreamInstance (. (StringUtil.getInstance) "EMPTY_STRING") self.FILE))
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
  (tostring (: (: (StringMaker.new) "append" "Registration Code: ") "append" (self:getRegistrationCode))))
(do
  (set RegistrationConfiguration.__tostring (fn [self]
      (self:toString))))
(fn RegistrationConfiguration.setRegistrationCode [self registrationCode]
  (set self.registrationCode registrationCode))
(fn RegistrationConfiguration.getRegistrationCode [self]
  self.registrationCode)
(set RegistrationConfiguration.SINGLETON (RegistrationConfiguration.new))
RegistrationConfiguration

