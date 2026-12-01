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
;; package org.allbinary.util
(var HashtableUtil {})
(tset package.loaded "org.allbinary.util.HashtableUtil" HashtableUtil)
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
(var Enumeration (java_lazy "java.util.Enumeration"))
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListS (java_lazy "org.allbinary.util.BasicArrayListS"))
(var EnumerationUtil (java_lazy "org.allbinary.util.EnumerationUtil"))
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
(set HashtableUtil.__index HashtableUtil)
(set HashtableUtil.className "HashtableUtil")
(set HashtableUtil.javaClassName "org.allbinary.util.HashtableUtil")
(fn HashtableUtil._init_fields [self]
  (set self.enumerationUtil (EnumerationUtil.getInstance)))
(fn HashtableUtil._jinit [self]
  (HashtableUtil._init_fields self)
  self)
(fn HashtableUtil.new []
  (HashtableUtil._jinit (setmetatable {} HashtableUtil)))
(fn HashtableUtil.getInstance []
  HashtableUtil.instance_f)
(fn HashtableUtil.putAll [self fromHashtable hashtable]
  (var enumeration (fromHashtable:keys))
  (var keyCanBeNull nil)
  (var valueCanBeNull nil)
  (while (self.enumerationUtil:hasMoreElements enumeration)
    (set keyCanBeNull (self.enumerationUtil:nextElement enumeration))
    (set valueCanBeNull (hashtable:get keyCanBeNull))
    (if (rawequal valueCanBeNull nil)
      nil
      (do
        (hashtable:put keyCanBeNull valueCanBeNull)))))
(fn HashtableUtil.getKeysAsArray [self hashtable]
  (var objectArray (java_new_array nil (hashtable:size)))
  (var index 0)
  (var enumeration (hashtable:keys))
  (while (self.enumerationUtil:hasMoreElements enumeration)
    (tset objectArray (+ ((fn []
      (var value index)
      (set index (+ value 1))
      value)) 1) (self.enumerationUtil:nextElement enumeration)))
  objectArray)
(fn HashtableUtil.getKeysAsList [self hashtable]
  (var list_jf (BasicArrayListS.new (hashtable:size)))
  (var enumeration (hashtable:keys))
  (while (self.enumerationUtil:hasMoreElements enumeration)
    (list_jf:add (self.enumerationUtil:nextElement enumeration)))
  list_jf)
(set HashtableUtil.instance_f (HashtableUtil.new))
HashtableUtil

