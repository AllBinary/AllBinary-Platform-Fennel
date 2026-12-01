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
;; package org.allbinary.business.category
(var CategoryData {})
(tset package.loaded "org.allbinary.business.category.CategoryData" CategoryData)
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
(var CommonDataFileStrings (java_lazy "org.allbinary.logic.io.file.CommonDataFileStrings"))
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
(set CategoryData.__index CategoryData)
(set CategoryData.className "CategoryData")
(set CategoryData.javaClassName "org.allbinary.business.category.CategoryData")
(fn CategoryData._init_fields [self]
  (set self.PARENT "CATEGORY_PARENT")
  (set self.NAME "CATEGORY_NAME")
  (set self.PATH "CATEGORY_PATH")
  (set self.LABEL "CATEGORY_LABEL")
  (set self.VIEW "CATEGORY_VIEW_CATEGORY")
  (set self.LEVEL "CATEGORY_LEVEL")
  (set self.REQUEST "request")
  (set self.ROOTCATEGORY "Category")
  (set self.UNCRYPTED_EXTENSION (. (CommonDataFileStrings.getInstance) "UNCRYPTED_EXTENSION"))
  (set self.ENCRYPTED_EXTENSION (. (CommonDataFileStrings.getInstance) "ENCRYPTED_EXTENSION")))
(fn CategoryData.getInstance []
  CategoryData.instance_f)
(fn CategoryData._jinit [self]
  (CategoryData._init_fields self)
  self)
(fn CategoryData.new [...]
  (var self (setmetatable {} CategoryData))
  (CategoryData._jinit self ...)
  self)
(set CategoryData.instance_f (CategoryData.new))
CategoryData

