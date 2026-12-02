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
(var LineReader {})
(tset package.loaded "org.allbinary.logic.io.LineReader" LineReader)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AbFileInputStream (java_lazy "org.allbinary.logic.io.AbFileInputStream"))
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
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set LineReader.__index LineReader)
(set LineReader.className "LineReader")
(set LineReader.javaClassName "org.allbinary.logic.io.LineReader")
(fn LineReader._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.fileName nil)
    (do
      (set self.fileName nil)))
  (if (= self.string_ nil)
    (do
      (set self.string_ nil)))
  (set self.index 0)
  (if (= self.idFile nil)
    (do
      (set self.idFile nil)))
  (if (= self.idData nil)
    (do
      (set self.idData nil))))
(fn LineReader._jinit [self fileName]
  (LineReader._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (var bytes (java_typed_array "B" (java_new_array 0 100000)))
      (set self.fileName fileName)
      (set self.idFile (AbFileInputStream.new fileName))
      (self.idFile:read bytes)
      (set self.string_ ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) bytes)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "File: ") ((. (require "allbinary_java") "to_string") fileName)) self "LineReader" e)))
  self)
(fn LineReader.new [...]
  (var self (setmetatable {} LineReader))
  (LineReader._jinit self ...)
  self)
(fn LineReader.hasNext [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var nextIndex (- (or (string.find self.string_ (. (CommonSeps.getInstance) "NEW_LINE") (+ self.index 1) true) 0) 1))
      (if (rawequal nextIndex (- 1))
        (do
          (do
            (values "__jreturn" false)))
        (do
          (do
            (values "__jreturn" true)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "hasNext" e)
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn LineReader.next [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var nextIndex (- (or (string.find self.string_ (. (CommonSeps.getInstance) "NEW_LINE") (+ self.index 1) true) 0) 1))
      (if (rawequal nextIndex (- 1))
        (do
          (error ((. (require "java.lang.Exception") "new") "next() should have been called first") 0)))
      (var temp (string.sub self.string_ (+ self.index 1) nextIndex))
      (set self.index (+ nextIndex 1))
      (do
        (values "__jreturn" temp)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "next" e)
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
LineReader

