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
(var TableSearchRequest {})
(tset package.loaded "org.allbinary.logic.control.search.TableSearchRequest" TableSearchRequest)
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
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var FREEBLISKET_PATH_GLOBALS (java_lazy "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var SearchData (java_lazy "org.allbinary.logic.control.search.SearchData"))
(var SearchParams (java_lazy "org.allbinary.logic.control.search.SearchParams"))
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
(set TableSearchRequest.__index TableSearchRequest)
(set TableSearchRequest.className "TableSearchRequest")
(set TableSearchRequest.javaClassName "org.allbinary.logic.control.search.TableSearchRequest")
(fn TableSearchRequest._init_fields [self]
  (if (= self.xslFile nil)
    (do
      (set self.xslFile nil)))
  (if (= self.pageName nil)
    (do
      (set self.pageName nil)))
  (if (= self.contentType nil)
    (do
      (set self.contentType nil)))
  (if (= self.keywords nil)
    (do
      (set self.keywords nil)))
  (if (= self.searchParams nil)
    (do
      (set self.searchParams nil))))
(fn TableSearchRequest._jinit [self keywords searchParams xslFile contentType]
  (TableSearchRequest._init_fields self)
  (set self.keywords keywords)
  (set self.searchParams searchParams)
  (set self.xslFile xslFile)
  (set self.pageName self.pageName)
  (set self.contentType contentType)
  self)
(fn TableSearchRequest.new [...]
  (var self (setmetatable {} TableSearchRequest))
  (TableSearchRequest._jinit self ...)
  self)
(fn TableSearchRequest.setKeywords [self value]
  (set self.keywords value))
(fn TableSearchRequest.setParams [self searchParams]
  (set self.searchParams searchParams))
(fn TableSearchRequest.setXslFile [self value]
  (set self.xslFile value))
(fn TableSearchRequest.setFileBaseName [self value]
  (set self.pageName value))
(fn TableSearchRequest.setContentType [self value]
  (set self.contentType value))
(fn TableSearchRequest.getKeywords [self]
  self.keywords)
(fn TableSearchRequest.getParams [self]
  self.searchParams)
(fn TableSearchRequest.getXslFile [self]
  (var path (.. ((. (require "allbinary_java") "to_string") (+ (URLGLOBALS.getMainPath) (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))) ((. (require "allbinary_java") "to_string") self.xslFile)))
  path)
(fn TableSearchRequest.getFileBaseName [self]
  self.pageName)
(fn TableSearchRequest.getContentType [self]
  self.contentType)
(fn TableSearchRequest.getFileBaseNameNode [self document]
  (ModDomHelper.createNameValueNodes document SearchData.FILENAME (self:getFileBaseName)))
TableSearchRequest

