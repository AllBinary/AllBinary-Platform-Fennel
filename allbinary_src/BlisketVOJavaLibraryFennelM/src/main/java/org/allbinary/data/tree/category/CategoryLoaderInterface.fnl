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
;; package org.allbinary.data.tree.category
(var CategoryLoaderInterface {})
(tset package.loaded "org.allbinary.data.tree.category.CategoryLoaderInterface" CategoryLoaderInterface)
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
(var CategoryInterface (java_lazy "org.allbinary.business.category.CategoryInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var CategoryModifierTreeInterface (require "org.allbinary.data.tree.category.CategoryModifierTreeInterface"))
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
(set CategoryLoaderInterface.__index CategoryLoaderInterface)
(set CategoryLoaderInterface.className "CategoryLoaderInterface")
(set CategoryLoaderInterface.javaClassName "org.allbinary.data.tree.category.CategoryLoaderInterface")
(setmetatable CategoryLoaderInterface {"__index" CategoryModifierTreeInterface})
(do
  (set CategoryLoaderInterface.java_interfaces (fn []
      [CategoryModifierTreeInterface])))
(fn CategoryLoaderInterface.getDoc [self categoryInterface]
  (error "abstract method getDoc")
  (values))
(fn CategoryLoaderInterface.get [self categoryInterface]
  (error "abstract method get")
  (values))
(fn CategoryLoaderInterface.getAll [self categoryInterface]
  (error "abstract method getAll")
  (values))
CategoryLoaderInterface

