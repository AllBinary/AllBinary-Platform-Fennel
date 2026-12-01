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
;; package org.allbinary.business.user.commerce.inventory.item.option
(var XmlOptionItemData {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.option.XmlOptionItemData" XmlOptionItemData)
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
(set XmlOptionItemData.__index XmlOptionItemData)
(set XmlOptionItemData.className "XmlOptionItemData")
(set XmlOptionItemData.javaClassName "org.allbinary.business.user.commerce.inventory.item.option.XmlOptionItemData")
(fn XmlOptionItemData._jinit [self]
  self)
(fn XmlOptionItemData.new []
  (XmlOptionItemData._jinit (setmetatable {} XmlOptionItemData)))
(set XmlOptionItemData.XML_FILE_STATUS "XMLOPTIONITEM_XML_FILE_STATUS")
(set XmlOptionItemData.OPTION_XML_FILE "XMLOPTIONITEM_OPTION_XML_FILE")
XmlOptionItemData

