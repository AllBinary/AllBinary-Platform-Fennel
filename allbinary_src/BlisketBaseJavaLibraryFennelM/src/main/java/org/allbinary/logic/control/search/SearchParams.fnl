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
;; package org.allbinary.logic.control.search
(var SearchParams {})
(tset package.loaded "org.allbinary.logic.control.search.SearchParams" SearchParams)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var Set (java_lazy "java.util.Set"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var ToDomHelper (java_lazy "org.allbinary.data.tree.dom.ToDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var SearchData (java_lazy "org.allbinary.logic.control.search.SearchData"))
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
(set SearchParams.__index SearchParams)
(set SearchParams.className "SearchParams")
(set SearchParams.javaClassName "org.allbinary.logic.control.search.SearchParams")
(fn SearchParams._init_fields [self]
  (if (= self.columnsAndSearchValues nil)
    (do
      (set self.columnsAndSearchValues nil)))
  (if (= self.order nil)
    (do
      (set self.order nil)))
  (if (= self.sortBy nil)
    (do
      (set self.sortBy nil)))
  (if (= self.listLength nil)
    (do
      (set self.listLength nil)))
  (if (= self.startPage nil)
    (do
      (set self.startPage nil)))
  (if (= self.endPage nil)
    (do
      (set self.endPage nil))))
(fn SearchParams._jinit [self request]
  (SearchParams._init_fields self)
  (set self.columnsAndSearchValues (: (StdUtil.getInstance) "createHashMap"))
  (self:setLength (request:getParameter SearchData.LENGTH))
  (self:setOrder (request:getParameter SearchData.ORDER))
  (var page (request:getParameter SearchData.PAGE))
  (self:setStartPage page)
  (self:setEndPage page)
  (self:setSortBy (request:getParameter SearchData.SORTBY))
  (var index 0)
  (var columnName (request:getParameter (.. ((. (require "allbinary_java") "to_string") SearchData.COLUMNNAME) ((. (require "allbinary_java") "to_string") "[0]"))))
  (var columnValue (request:getParameter (.. ((. (require "allbinary_java") "to_string") SearchData.COLUMNVALUE) ((. (require "allbinary_java") "to_string") "[0]"))))
  (while (not (rawequal columnName nil))
    (self:add columnName columnValue)
    (set index (+ index 1))
    (set columnName (request:getParameter (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") SearchData.COLUMNNAME) ((. (require "allbinary_java") "to_string") "["))) ((. (require "allbinary_java") "to_string") index))) ((. (require "allbinary_java") "to_string") "]"))))
    (set columnValue (request:getParameter (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") SearchData.COLUMNVALUE) ((. (require "allbinary_java") "to_string") "["))) ((. (require "allbinary_java") "to_string") index))) ((. (require "allbinary_java") "to_string") "]")))))
  self)
(fn SearchParams.new [...]
  (var self (setmetatable {} SearchParams))
  (SearchParams._jinit self ...)
  self)
(fn SearchParams.add [self column value]
  (self.columnsAndSearchValues:put column value)
  (values))
(fn SearchParams.setOrder [self value]
  (set self.order value))
(fn SearchParams.setSortBy [self value]
  (set self.sortBy value))
(fn SearchParams.setLength [self value]
  (set self.listLength value))
(fn SearchParams.setStartPage [self value]
  (set self.startPage value))
(fn SearchParams.setEndPage [self value]
  (set self.endPage value))
(fn SearchParams.get [self]
  self.columnsAndSearchValues)
(fn SearchParams.getOrder [self]
  self.order)
(fn SearchParams.getSortBy [self]
  self.sortBy)
(fn SearchParams.getLength [self]
  self.listLength)
(fn SearchParams.getLengthInt [self]
  (if (not (rawequal self.listLength nil))
    (do
      self.listLength)
    (do
      0)))
(fn SearchParams.getStartPage [self]
  self.startPage)
(fn SearchParams.getEndPage [self]
  self.endPage)
(fn SearchParams.getStartPageInt [self]
  (if (not (rawequal self.startPage nil))
    (do
      self.startPage)
    (do
      0)))
(fn SearchParams.getEndPageInt [self]
  (if (not (rawequal self.endPage nil))
    (do
      self.endPage)
    (do
      0)))
(fn SearchParams.getParamsNode [self document]
  (var paramsNode (ModDomHelper.createNameValueNodes document SearchData.PARAMS SearchData.PARAMS))
  (paramsNode:appendChild (self:getFieldsNode document))
  (paramsNode:appendChild (self:getOrderNode document))
  (paramsNode:appendChild (self:getSortByNode document))
  (paramsNode:appendChild (self:getLengthNode document))
  paramsNode)
(fn SearchParams.getFieldsNode [self document]
  (var fieldsNode (ModDomHelper.createNameValueNodes document SearchData.FIELDS (tostring (self.columnsAndSearchValues:size))))
  (var set_jf (self.columnsAndSearchValues:keySet))
  (var searchValueArray (set_jf:toArray))
  (var size (or searchValueArray.n (length searchValueArray)))
  (for [index 0 (- size 1)]
    (var key (. searchValueArray (+ index 1)))
    (var searchValue (self.columnsAndSearchValues:get key))
    (fieldsNode:appendChild (ModDomHelper.createNameValueNodes document SearchData.FIELD key (ToDomHelper.convertNull searchValue))))
  fieldsNode)
(fn SearchParams.getOrderNode [self document]
  (ModDomHelper.createNameValueNodes document SearchData.ORDER (ToDomHelper.convertNull (self:getOrder))))
(fn SearchParams.getSortByNode [self document]
  (ModDomHelper.createNameValueNodes document SearchData.SORTBY (ToDomHelper.convertNull (self:getSortBy))))
(fn SearchParams.getLengthNode [self document]
  (ModDomHelper.createNameValueNodes document SearchData.LENGTH (ToDomHelper.convertNull (self:getLength))))
SearchParams

