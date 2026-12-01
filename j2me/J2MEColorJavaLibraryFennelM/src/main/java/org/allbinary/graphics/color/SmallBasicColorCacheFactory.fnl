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
;; package org.allbinary.graphics.color
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var SmallBasicColorCacheFactory {})
(tset package.loaded "org.allbinary.graphics.color.SmallBasicColorCacheFactory" SmallBasicColorCacheFactory)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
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
(set SmallBasicColorCacheFactory.__index SmallBasicColorCacheFactory)
(set SmallBasicColorCacheFactory.className "SmallBasicColorCacheFactory")
(set SmallBasicColorCacheFactory.javaClassName "org.allbinary.graphics.color.SmallBasicColorCacheFactory")
(fn SmallBasicColorCacheFactory._init_fields [self]
  (set self.SIZE 255)
  (set self.INDEX_TO_COLOR (java_typed_array "I" (java_new_array 0 self.SIZE)))
  (set self.BASIC_COLOR_ARRAY (java_new_array nil self.SIZE))
  (set self.colorIndex 0))
(fn SmallBasicColorCacheFactory.getInstance []
  SmallBasicColorCacheFactory.instance_f)
(fn SmallBasicColorCacheFactory._jinit [self]
  (SmallBasicColorCacheFactory._init_fields self)
  self)
(fn SmallBasicColorCacheFactory.new [...]
  (var self (setmetatable {} SmallBasicColorCacheFactory))
  (SmallBasicColorCacheFactory._jinit self ...)
  self)
(fn SmallBasicColorCacheFactory.add [self basicDefaultColor]
  (tset self.BASIC_COLOR_ARRAY (+ self.colorIndex 1) basicDefaultColor)
  (tset self.INDEX_TO_COLOR (+ self.colorIndex 1) ((. (require "allbinary_java") "number_value") basicDefaultColor "intValue"))
  (set self.colorIndex (+ self.colorIndex 1)))
(fn SmallBasicColorCacheFactory.getAndOrCreate [self colorAsInt]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (var basicColor nil)
  (for [index 0 (- self.SIZE 1) &until jf_ret_16]
    (if (rawequal (. self.INDEX_TO_COLOR (+ index 1)) colorAsInt)
      (do
        (set jf_ret_16 true) (set jf_val_16 (. self.BASIC_COLOR_ARRAY (+ index 1))))))
  (if jf_ret_16 jf_val_16
    (do
    (var ALPHA_MASK (- 0xFF000000 0x100000000))
    (set basicColor (: (BasicColorFactory.getInstance) "createInstanceAN" (band colorAsInt ALPHA_MASK) (band colorAsInt 0x00FFFFFF) (. (StringUtil.getInstance) "EMPTY_STRING")))
    (self:add basicColor)
    basicColor)))
(set SmallBasicColorCacheFactory.instance_f (SmallBasicColorCacheFactory.new))
SmallBasicColorCacheFactory

