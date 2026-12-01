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
;; package org.allbinary.logic.io
(var SmallInsert {})
(tset package.loaded "org.allbinary.logic.io.SmallInsert" SmallInsert)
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
(var DataOutputStream (java_lazy "java.io.DataOutputStream"))
(var FileOutputStream (java_lazy "java.io.FileOutputStream"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbFileSystem (java_lazy "org.allbinary.logic.io.file.AbFileSystem"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set SmallInsert.__index SmallInsert)
(set SmallInsert.className "SmallInsert")
(set SmallInsert.javaClassName "org.allbinary.logic.io.SmallInsert")
(fn SmallInsert._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.fileName nil)
    (do
      (set self.fileName nil)))
  (if (= self.string_ nil)
    (do
      (set self.string_ nil))))
(fn SmallInsert._jinit [self fileName]
  (SmallInsert._init_fields self)
  (set self.fileName fileName)
  (set self.string_ (: (AbFileSystem.getInstance) "readAsString" fileName))
  self)
(fn SmallInsert.new [...]
  (var self (setmetatable {} SmallInsert))
  (SmallInsert._jinit self ...)
  self)
(fn SmallInsert.atBeginning [self text]
  (var (try_ok try_error try_value) (pcall (fn []
      (var idFile (FileOutputStream.new self.fileName))
      (var idOutData (DataOutputStream.new idFile))
      (idOutData:writeBytes (.. ((. (require "allbinary_java") "to_string") text) ((. (require "allbinary_java") "to_string") self.string_)))
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "IDLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "insertAtBeginning" e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn SmallInsert.after [self text after]
  (var (try_ok try_error try_value) (pcall (fn []
      (var index (- (or (string.find self.string_ after 1 true) 0) 1))
      (if (< index 0)
        (do
          (print (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "No such start: ") ((. (require "allbinary_java") "to_string") after))) ((. (require "allbinary_java") "to_string") " in: "))) ((. (require "allbinary_java") "to_string") self.string_)))
          (do
            (values "__jreturn" false)))
        (do
          (set index (+ index (length after)))
          (var start (string.sub self.string_ (+ 0 1) index))
          (var end_ (string.sub self.string_ (+ (+ index 1) 1) (length self.string_)))
          (var idFile (FileOutputStream.new self.fileName))
          (var idOutData (DataOutputStream.new idFile))
          (idOutData:writeBytes (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") start) ((. (require "allbinary_java") "to_string") text))) ((. (require "allbinary_java") "to_string") end_)))
          (idOutData:close)
          (idFile:close)
          (do
            (values "__jreturn" true)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "IDLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "after" e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn SmallInsert.atEnd [self text]
  (var (try_ok try_error try_value) (pcall (fn []
      (var idFile (FileOutputStream.new self.fileName))
      (var idOutData (DataOutputStream.new idFile))
      (idOutData:writeBytes (.. ((. (require "allbinary_java") "to_string") self.string_) ((. (require "allbinary_java") "to_string") text)))
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "IDLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "insertAtEnd" e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
SmallInsert

