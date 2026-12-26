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
(var HashMap (java_lazy "java.util.HashMap"))
(var Set (java_lazy "java.util.Set"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var ToDomHelper (java_lazy "org.allbinary.data.tree.dom.ToDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var SearchData (java_lazy "org.allbinary.logic.control.search.SearchData"))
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
(set SearchParams.__index SearchParams)
(set SearchParams.className "SearchParams")
(set SearchParams.javaClassName "org.allbinary.logic.control.search.SearchParams")
(fn SearchParams._init_fields [self]
  (if (= self.columnsAndSearchValues_pSearchParams nil)
    (do
      (set self.columnsAndSearchValues_pSearchParams nil)))
  (if (= self.order_pSearchParams nil)
    (do
      (set self.order_pSearchParams nil)))
  (if (= self.sortBy_pSearchParams nil)
    (do
      (set self.sortBy_pSearchParams nil)))
  (if (= self.listLength_pSearchParams nil)
    (do
      (set self.listLength_pSearchParams nil)))
  (if (= self.startPage_pSearchParams nil)
    (do
      (set self.startPage_pSearchParams nil)))
  (if (= self.endPage_pSearchParams nil)
    (do
      (set self.endPage_pSearchParams nil))))
(fn SearchParams._jinit [self request]
  (SearchParams._init_fields self)
  (set self.columnsAndSearchValues_pSearchParams (: (StdUtil.getInstance) "createHashMap"))
  (self:setLength (request:getParameter SearchData.LENGTH))
  (self:setOrder (request:getParameter SearchData.ORDER))
  (var page (request:getParameter SearchData.PAGE))
  (self:setStartPage page)
  (self:setEndPage page)
  (self:setSortBy (request:getParameter SearchData.SORTBY))
  (var index 0)
  (var columnName (request:getParameter (.. ((. (require "allbinary_java") "to_string") SearchData.COLUMNNAME) "[0]")))
  (var columnValue (request:getParameter (.. ((. (require "allbinary_java") "to_string") SearchData.COLUMNVALUE) "[0]")))
  (while (not (rawequal columnName nil))
    (self:add columnName columnValue)
    (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (set columnName (request:getParameter (.. ((. (require "allbinary_java") "to_string") SearchData.COLUMNNAME) (.. "[" (.. ((. (require "allbinary_java") "to_string") index) "]")))))
    (set columnValue (request:getParameter (.. ((. (require "allbinary_java") "to_string") SearchData.COLUMNVALUE) (.. "[" (.. ((. (require "allbinary_java") "to_string") index) "]"))))))
  self)
(fn SearchParams.new [...]
  (var self (setmetatable {} SearchParams))
  (SearchParams._jinit self ...)
  self)
(fn SearchParams.add [self column value]
  (self.columnsAndSearchValues_pSearchParams:put column value)
  (values))
(fn SearchParams.setOrder [self value]
  (set self.order_pSearchParams value))
(fn SearchParams.setSortBy [self value]
  (set self.sortBy_pSearchParams value))
(fn SearchParams.setLength [self value]
  (set self.listLength_pSearchParams value))
(fn SearchParams.setStartPage [self value]
  (set self.startPage_pSearchParams value))
(fn SearchParams.setEndPage [self value]
  (set self.endPage_pSearchParams value))
(fn SearchParams.get [self]
  self.columnsAndSearchValues_pSearchParams)
(fn SearchParams.getOrder [self]
  self.order_pSearchParams)
(fn SearchParams.getSortBy [self]
  self.sortBy_pSearchParams)
(fn SearchParams.getLength [self]
  self.listLength_pSearchParams)
(fn SearchParams.getLengthInt [self]
  (if (not (rawequal self.listLength_pSearchParams nil))
    (do
      self.listLength_pSearchParams)
    (do
      0)))
(fn SearchParams.getStartPage [self]
  self.startPage_pSearchParams)
(fn SearchParams.getEndPage [self]
  self.endPage_pSearchParams)
(fn SearchParams.getStartPageInt [self]
  (if (not (rawequal self.startPage_pSearchParams nil))
    (do
      self.startPage_pSearchParams)
    (do
      0)))
(fn SearchParams.getEndPageInt [self]
  (if (not (rawequal self.endPage_pSearchParams nil))
    (do
      self.endPage_pSearchParams)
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
  (var fieldsNode (ModDomHelper.createNameValueNodes document SearchData.FIELDS ((. (require "allbinary_java") "to_string") (self.columnsAndSearchValues_pSearchParams:size))))
  (var set_jf (self.columnsAndSearchValues_pSearchParams:keySet))
  (var searchValueArray (set_jf:toArray))
  (var size (or searchValueArray.n (length searchValueArray)))
  (for [index 0 (- size 1)]
    (var key (. searchValueArray (+ index 1)))
    (var searchValue (self.columnsAndSearchValues_pSearchParams:get key))
    (fieldsNode:appendChild (ModDomHelper.createNameValueNodes document SearchData.FIELD key (ToDomHelper.convertNull searchValue))))
  fieldsNode)
(fn SearchParams.getOrderNode [self document]
  (ModDomHelper.createNameValueNodes document SearchData.ORDER (ToDomHelper.convertNull (self:getOrder))))
(fn SearchParams.getSortByNode [self document]
  (ModDomHelper.createNameValueNodes document SearchData.SORTBY (ToDomHelper.convertNull (self:getSortBy))))
(fn SearchParams.getLengthNode [self document]
  (ModDomHelper.createNameValueNodes document SearchData.LENGTH (ToDomHelper.convertNull (self:getLength))))
SearchParams

