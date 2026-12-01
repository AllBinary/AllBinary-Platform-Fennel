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
;; package org.allbinary.resources
(var KeyValueFactory {})
(tset package.loaded "org.allbinary.resources.KeyValueFactory" KeyValueFactory)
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
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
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
(set KeyValueFactory.__index KeyValueFactory)
(set KeyValueFactory.className "KeyValueFactory")
(set KeyValueFactory.javaClassName "org.allbinary.resources.KeyValueFactory")
(fn KeyValueFactory._init_fields [self]
  (set self.MAP (: (StdUtil.getInstance) "createHashtable")))
(fn KeyValueFactory._jinit [self]
  (KeyValueFactory._init_fields self)
  self)
(fn KeyValueFactory.new []
  (KeyValueFactory._jinit (setmetatable {} KeyValueFactory)))
(fn KeyValueFactory.getInstance []
  KeyValueFactory.instance_f)
(fn KeyValueFactory.get [self key]
  (if (not (pick-values 1 (self.MAP:containsKey key)))
    (do
      key)
    (do
      (self.MAP:get key))))
(set KeyValueFactory.instance_f (KeyValueFactory.new))
KeyValueFactory

