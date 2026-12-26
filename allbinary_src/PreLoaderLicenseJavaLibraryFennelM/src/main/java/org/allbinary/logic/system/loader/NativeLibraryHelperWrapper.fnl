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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set NativeLibraryHelperWrapper.__index NativeLibraryHelperWrapper)
(set NativeLibraryHelperWrapper.className "NativeLibraryHelperWrapper")
(set NativeLibraryHelperWrapper.javaClassName "org.allbinary.logic.system.loader.NativeLibraryHelperWrapper")
(fn NativeLibraryHelperWrapper._init_fields [self]
  (if (= self.libraryName_pNativeLibraryHelperWrapper nil)
    (do
      (set self.libraryName_pNativeLibraryHelperWrapper nil)))
  (if (= self.loader_pNativeLibraryHelperWrapper nil)
    (do
      (set self.loader_pNativeLibraryHelperWrapper nil)))
  (if (= self.anyType_pNativeLibraryHelperWrapper nil)
    (do
      (set self.anyType_pNativeLibraryHelperWrapper nil))))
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
  (tset classes 1 ((. (require "allbinary_java") "get_class") (self:getLibraryName)))
  (set self.loader_pNativeLibraryHelperWrapper (NativeLibraryClassLoader.new ((. (require "java.lang.ClassLoader") "getSystemClassLoader"))))
  (var myClass (self.loader_pNativeLibraryHelperWrapper:loadClass "dynamic.NativeLibraryHelper"))
  (var constructor (myClass:getConstructor classes))
  (set self.anyType_pNativeLibraryHelperWrapper (constructor:newInstance params))
  (var commonStrings (CommonStrings.getInstance))
  (var method (: ((. (require "allbinary_java") "get_class") self.anyType_pNativeLibraryHelperWrapper) "getMethod" commonStrings.LOAD nil))
  (method:invoke self.anyType_pNativeLibraryHelperWrapper nil)
  (values))
(fn NativeLibraryHelperWrapper.unload [self]
  (set self.anyType_pNativeLibraryHelperWrapper nil)
  (set self.loader_pNativeLibraryHelperWrapper nil)
  (collectgarbage)
  (collectgarbage)
  (values))
(fn NativeLibraryHelperWrapper.toString [self]
  (.. "Library: " ((. (require "allbinary_java") "to_string") (self:getLibraryName))))
(do
  (set NativeLibraryHelperWrapper.__tostring (fn [self]
      (self:toString))))
(fn NativeLibraryHelperWrapper.getLibraryName [self]
  self.libraryName_pNativeLibraryHelperWrapper)
(fn NativeLibraryHelperWrapper.setLibraryName [self libraryName]
  (set self.libraryName_pNativeLibraryHelperWrapper libraryName))
NativeLibraryHelperWrapper

