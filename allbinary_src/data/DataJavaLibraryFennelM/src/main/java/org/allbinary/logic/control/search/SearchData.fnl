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
(var SearchData {})
(tset package.loaded "org.allbinary.logic.control.search.SearchData" SearchData)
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
(set SearchData.__index SearchData)
(set SearchData.className "SearchData")
(set SearchData.javaClassName "org.allbinary.logic.control.search.SearchData")
(fn SearchData._jinit [self]
  self)
(fn SearchData.new [...]
  (var self (setmetatable {} SearchData))
  (SearchData._jinit self ...)
  self)
(set SearchData.TOTAL_NUMBER_PAGES "SEARCHDATA_TOTALNUMBEROFPAGES")
(set SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE "SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE")
(set SearchData.TOTAL_NUMBER_ITEMS "SEARCHDATA_TOTALNUMBEROFITEMS")
(set SearchData.DEFAULT_PAGE_LENGTH 10)
(set SearchData.GENERATESTATICPAGES "Generate Static Pages")
(set SearchData.SEARCHBYSUMMARY "Search By Summary")
(set SearchData.SEARCHBYDESCRIPTION "Search By Description")
(set SearchData.SEARCHBYCATEGORY "Search By Category")
(set SearchData.SEARCHCATEGORIES "Search Categories")
(set SearchData.FILENAME "SEARCHDATA_BASEFILENAME")
(set SearchData.COLUMNNAME "COLUMN_NAME")
(set SearchData.COLUMNVALUE "COLUMN_VALUE")
(set SearchData.PARAMS "SEARCHDATA_PARAMS")
(set SearchData.LENGTH "SEARCHDATA_LENGTH")
(set SearchData.ORDER "SEARCHDATA_ORDER")
(set SearchData.PAGE "SEARCHDATA_PAGE")
(set SearchData.FIELDS "SEARCHDATA_FIELDS")
(set SearchData.FIELD "SEARCHDATA_FIELD")
(set SearchData.SORTBY "SEARCHDATA_SORTBY")
(set SearchData.TYPE "SEARCHDATA_TYPE")
(set SearchData.PAGE_INFO "pageInfo")
(set SearchData.SEARCH "search")
(set SearchData.MAKEPUBLIC "Make Public")
SearchData

