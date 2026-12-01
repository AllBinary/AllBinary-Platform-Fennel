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
(var SmallDelete {})
(tset package.loaded "org.allbinary.logic.io.SmallDelete" SmallDelete)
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
(set SmallDelete.__index SmallDelete)
(set SmallDelete.className "SmallDelete")
(set SmallDelete.javaClassName "org.allbinary.logic.io.SmallDelete")
(fn SmallDelete._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.fileName nil)
    (do
      (set self.fileName nil)))
  (if (= self.string_ nil)
    (do
      (set self.string_ nil))))
(fn SmallDelete._jinit [self fileName]
  (SmallDelete._init_fields self)
  (set self.fileName fileName)
  (set self.string_ (: (AbFileSystem.getInstance) "readAsString" fileName))
  self)
(fn SmallDelete.new [...]
  (var self (setmetatable {} SmallDelete))
  (SmallDelete._jinit self ...)
  self)
(fn SmallDelete.deleteAtStart [self start end_]
  (var (try_ok try_error try_value) (pcall (fn []
      (var beginIndex 0)
      (var endIndex 0)
      (set beginIndex (- (or (string.find self.string_ start 1 true) 0) 1))
      (set endIndex (- (or (string.find self.string_ end_ 1 true) 0) 1))
      (if (and (and (and (and (> endIndex beginIndex) (>= beginIndex 0)) (>= endIndex 0)) (< beginIndex 10)) (< endIndex 525))
        (do
          (var text (string.sub self.string_ (+ endIndex 1) (length self.string_)))
          (var idFile (FileOutputStream.new self.fileName))
          (var idOutData (DataOutputStream.new idFile))
          (idOutData:writeBytes text)
          (do
            (values "__jreturn" true)))
        (do
          (do
            (values "__jreturn" false)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "IDLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "deleteAtStart" e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn SmallDelete.deleteBetween [self start end_ newText]
  (var (try_ok try_error try_value) (pcall (fn []
      (var beginIndex 0)
      (var endIndex 0)
      (set beginIndex (- (or (string.find self.string_ start 1 true) 0) 1))
      (set endIndex (- (or (string.find self.string_ end_ 1 true) 0) 1))
      (if (and (and (and (and (> endIndex beginIndex) (>= beginIndex 0)) (>= endIndex 0)) (< beginIndex 50)) (< endIndex 425))
        (do
          (var newStart (string.sub self.string_ (+ 0 1) beginIndex))
          (var text (string.sub self.string_ (+ (+ endIndex (length end_)) 1) (length self.string_)))
          (var idFile (FileOutputStream.new self.fileName))
          (var idOutData (DataOutputStream.new idFile))
          (idOutData:writeBytes (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") newStart) ((. (require "allbinary_java") "to_string") newText))) ((. (require "allbinary_java") "to_string") text)))
          (do
            (values "__jreturn" true)))
        (do
          (do
            (values "__jreturn" false)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "IDLOGGING"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "deleteAtStart" e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
SmallDelete

