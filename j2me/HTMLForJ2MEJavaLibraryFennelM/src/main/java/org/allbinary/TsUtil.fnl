;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TsUtil {})
(tset package.loaded "org.allbinary.TsUtil" TsUtil)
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
(var Displayable (java_lazy "javax.microedition.lcdui.Displayable"))
(var Form (java_lazy "javax.microedition.lcdui.Form"))
(var InvalidRecordIDException (java_lazy "javax.microedition.rms.InvalidRecordIDException"))
(var RecordStore (java_lazy "javax.microedition.rms.RecordStore"))
(var RecordStoreException (java_lazy "javax.microedition.rms.RecordStoreException"))
(var RecordStoreNotOpenException (java_lazy "javax.microedition.rms.RecordStoreNotOpenException"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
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
(fn java_instanceof [object class]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_14) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_14 true) (set jf_val_14 true)))
    (when (not jf_ret_14)
      (var parent (getmetatable metatable))
      (set metatable (and parent parent.__index))))
  (if jf_ret_14 jf_val_14
    (do
    false)))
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
(set TsUtil.__index TsUtil)
(set TsUtil.className "TsUtil")
(set TsUtil.javaClassName "org.allbinary.TsUtil")
(fn TsUtil._jinit [self]
  self)
(fn TsUtil.new []
  (TsUtil._jinit (setmetatable {} TsUtil)))
(fn TsUtil.getInstance []
  TsUtil.instance_f)
(fn TsUtil.longBitsToDouble [self bits]
  ((. (require "java.lang.Double") "longBitsToDouble") bits))
(fn TsUtil.intBitsToFloat [self bits]
  ((. (require "java.lang.Float") "intBitsToFloat") bits))
(fn TsUtil.hashCode [self anyType]
  ((. (require "allbinary_java") "hash_code") anyType))
(fn TsUtil.waitFor [self any timeoutMillis]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn TsUtil.getRecord [self anyType recordId]
  (var recordStore anyType)
  (var data nil)
  (do
    (set data (java_typed_array "B" (java_new_array 0 (recordStore:getRecordSize recordId))))
    (recordStore:getRecord recordId data 0))
  ((fn []
      (if (< (or data.n (length data)) 1)
        (do
          (. (NullUtil.getInstance) "NULL_BYTE_ARRAY"))
        (do
          data)))))
(fn TsUtil.compareTo [self a b]
  (or (or (and (< a b) (- 1)) (and (> a b) 1)) 0))
(fn TsUtil.equalIgnoreCase [self a b]
  (= (string.lower a) (string.lower b)))
(fn TsUtil.equalsNotstring [self anyType object2]
  ((. (require "allbinary_java") "equals") anyType object2))
(fn TsUtil.toNumberFromChar [self value]
  ((. (require "allbinary_java") "char_code") value))
(fn TsUtil.toNumber [self value]
  value)
(fn TsUtil.getByteArray [self string_]
  [(string.byte string_ 1 (- 1))])
(fn TsUtil.isItemListener [self owner]
  (if (java_instanceof owner Form)
    (do
      true)
    (do
      false)))
(fn TsUtil.gc [self] nil)
(set TsUtil.instance_f (TsUtil.new))
TsUtil

