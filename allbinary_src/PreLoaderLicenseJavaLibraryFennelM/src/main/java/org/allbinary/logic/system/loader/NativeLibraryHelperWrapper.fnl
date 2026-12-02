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
;; package org.allbinary.logic.system.loader
(var NativeLibraryHelperWrapper {})
(tset package.loaded "org.allbinary.logic.system.loader.NativeLibraryHelperWrapper" NativeLibraryHelperWrapper)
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
(var Constructor (java_lazy "java.lang.reflect.Constructor"))
(var Method (java_lazy "java.lang.reflect.Method"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var NativeLibraryClassLoader (java_lazy "org.allbinary.logic.system.loader.NativeLibraryClassLoader"))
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
(set NativeLibraryHelperWrapper.__index NativeLibraryHelperWrapper)
(set NativeLibraryHelperWrapper.className "NativeLibraryHelperWrapper")
(set NativeLibraryHelperWrapper.javaClassName "org.allbinary.logic.system.loader.NativeLibraryHelperWrapper")
(fn NativeLibraryHelperWrapper._init_fields [self]
  (if (= self.libraryName nil)
    (do
      (set self.libraryName nil)))
  (if (= self.loader nil)
    (do
      (set self.loader nil)))
  (if (= self.anyType nil)
    (do
      (set self.anyType nil))))
(fn NativeLibraryHelperWrapper._jinit [self libraryName]
  (NativeLibraryHelperWrapper._init_fields self)
  (self:setLibraryName libraryName)
  self)
(fn NativeLibraryHelperWrapper.new [...]
  (var self (setmetatable {} NativeLibraryHelperWrapper))
  (NativeLibraryHelperWrapper._jinit self ...)
  self)
(fn NativeLibraryHelperWrapper.load [self]
  (var params (java_new_array nil 1))
  (tset params 1 (self:getLibraryName))
  (var classes (java_new_array nil 1))
  (tset classes 1 (getmetatable (self:getLibraryName)))
  (set self.loader (NativeLibraryClassLoader.new ((. (require "java.lang.ClassLoader") "getSystemClassLoader"))))
  (var myClass (self.loader:loadClass "dynamic.NativeLibraryHelper"))
  (var constructor (myClass:getConstructor classes))
  (set self.anyType (constructor:newInstance params))
  (var commonStrings (CommonStrings.getInstance))
  (var method (: (getmetatable self.anyType) "getMethod" commonStrings.LOAD nil))
  (method:invoke self.anyType nil)
  (values))
(fn NativeLibraryHelperWrapper.unload [self]
  (set self.anyType nil)
  (set self.loader nil)
  (collectgarbage)
  (collectgarbage)
  (values))
(fn NativeLibraryHelperWrapper.toString [self]
  (.. ((. (require "allbinary_java") "to_string") "Library: ") ((. (require "allbinary_java") "to_string") (self:getLibraryName))))
(do
  (set NativeLibraryHelperWrapper.__tostring (fn [self]
      (self:toString))))
(fn NativeLibraryHelperWrapper.getLibraryName [self]
  self.libraryName)
(fn NativeLibraryHelperWrapper.setLibraryName [self libraryName]
  (set self.libraryName libraryName))
NativeLibraryHelperWrapper

