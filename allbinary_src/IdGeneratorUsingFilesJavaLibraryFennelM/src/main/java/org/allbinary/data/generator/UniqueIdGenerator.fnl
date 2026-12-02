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
;; package org.allbinary.data.generator
(var UniqueIdGenerator {})
(tset package.loaded "org.allbinary.data.generator.UniqueIdGenerator" UniqueIdGenerator)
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
(var IOException (java_lazy "java.io.IOException"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbDataInputStream (java_lazy "org.allbinary.logic.io.AbDataInputStream"))
(var AbDataOutputStream (java_lazy "org.allbinary.logic.io.AbDataOutputStream"))
(var AbFileInputStream (java_lazy "org.allbinary.logic.io.AbFileInputStream"))
(var AbFileOutputStream (java_lazy "org.allbinary.logic.io.AbFileOutputStream"))
(var DataOutputStreamFactory (java_lazy "org.allbinary.logic.io.DataOutputStreamFactory"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var IdGeneratorInterface (require "org.allbinary.data.generator.IdGeneratorInterface"))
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
(set UniqueIdGenerator.__index UniqueIdGenerator)
(set UniqueIdGenerator.className "UniqueIdGenerator")
(set UniqueIdGenerator.javaClassName "org.allbinary.data.generator.UniqueIdGenerator")
(set UniqueIdGenerator.java_implements " IdGeneratorInterface ")
(do
  (set UniqueIdGenerator.java_interfaces (fn []
      [IdGeneratorInterface])))
(fn UniqueIdGenerator._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.newFile nil)
    (do
      (set self.newFile nil)))
  (set self.id 0))
(fn UniqueIdGenerator._jinit [self]
  (UniqueIdGenerator._init_fields self)
  self)
(fn UniqueIdGenerator.new [...]
  (var self (setmetatable {} UniqueIdGenerator))
  (UniqueIdGenerator._jinit self ...)
  self)
(fn UniqueIdGenerator.initialize [self value]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.newFile:createNewFile)
      (var idData (: (DataOutputStreamFactory.getInstance) "getInstanceForAbFile" self.newFile))
      (idData:writeLong value)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "IDLOGGING"))
        (do
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self "initialize" e))))))
(fn UniqueIdGenerator.setFile [self filePathName name]
  (set self.newFile (AbFile.createAbFile filePathName)))
(fn UniqueIdGenerator.getNext [self]
  (var idData nil)
  (var idOutData nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var idFile (AbFileInputStream.createFromAbFile self.newFile))
      (set idData (AbDataInputStream.new idFile))
      (set self.id (idData:readLong))
      (var idOutFile (AbFileOutputStream.createFromAbFile self.newFile))
      (set idOutData (AbDataOutputStream.new idOutFile))
      (idOutData:writeLong (+ self.id 1))
      (var idLong self.id)
      (do
        (values "__jreturn" (tostring idLong))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "IDLOGGING"))
        (do
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self "getNext" e)))
      "Error")
    (do
      (do
        (: (StreamUtil.getInstance) "close" idData)
        (: (StreamUtil.getInstance) "close" idOutData))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(set UniqueIdGenerator.EXT ".unq")
UniqueIdGenerator

