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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CategoryUtil {})
(tset package.loaded "org.allbinary.business.category.CategoryUtil" CategoryUtil)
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
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringUtils (java_lazy "org.apache.commons.lang3.StringUtils"))
(var Attr (java_lazy "org.w3c.dom.Attr"))
(var NamedNodeMap (java_lazy "org.w3c.dom.NamedNodeMap"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var CategoryData (java_lazy "org.allbinary.business.category.CategoryData"))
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
(set CategoryUtil.__index CategoryUtil)
(set CategoryUtil.className "CategoryUtil")
(set CategoryUtil.javaClassName "org.allbinary.business.category.CategoryUtil")
(fn CategoryUtil._jinit [self]
  self)
(fn CategoryUtil.new [...]
  (var self (setmetatable {} CategoryUtil))
  (CategoryUtil._jinit self ...)
  self)
(fn CategoryUtil.getPathLevel [categoryPath]
  (var count (StringUtils.countMatches (tostring categoryPath) (. (AbPathData.getInstance) "SEPARATOR")))
  count)
(fn CategoryUtil.getNameFromNode [node]
  (var jf_ret_11 false)
  (var jf_pack_11 nil)
  (var attributes (node:getAttributes))
  (var attrNode (attributes:getNamedItem (. (CategoryData.getInstance) "LABEL")))
  (if (not (rawequal attrNode nil))
    (do
      (set jf_ret_11 true) (set jf_pack_11 (table.pack (attrNode:getValue))))
    (do
      (var labelNode (DomSearchHelper.getNodeNoThrow (. (CategoryData.getInstance) "LABEL") (node:getChildNodes)))
      (if (not (rawequal labelNode nil))
        (do
          (set jf_ret_11 true) (set jf_pack_11 (table.pack (DomNodeHelper.getTextNodeValue labelNode)))))))
  (if jf_ret_11 (if jf_pack_11 (table.unpack jf_pack_11 1 jf_pack_11.n))
    (do
    (. (StringUtil.getInstance) "EMPTY_STRING"))))
CategoryUtil

