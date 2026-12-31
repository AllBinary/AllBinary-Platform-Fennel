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
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var FREEBLISKET_PATH_GLOBALS (java_lazy "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var SearchData (java_lazy "org.allbinary.logic.control.search.SearchData"))
(var SearchParams (java_lazy "org.allbinary.logic.control.search.SearchParams"))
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
(set TableSearchRequest.__index TableSearchRequest)
(set TableSearchRequest.className "TableSearchRequest")
(set TableSearchRequest.javaClassName "org.allbinary.logic.control.search.TableSearchRequest")
(fn TableSearchRequest._init_fields [self]
  (if (= self.xslFile_pTableSearchRequest nil)
    (do
      (set self.xslFile_pTableSearchRequest nil)))
  (if (= self.pageName_pTableSearchRequest nil)
    (do
      (set self.pageName_pTableSearchRequest nil)))
  (if (= self.contentType_pTableSearchRequest nil)
    (do
      (set self.contentType_pTableSearchRequest nil)))
  (if (= self.keywords_pTableSearchRequest nil)
    (do
      (set self.keywords_pTableSearchRequest nil)))
  (if (= self.searchParams_pTableSearchRequest nil)
    (do
      (set self.searchParams_pTableSearchRequest nil))))
(fn TableSearchRequest._jinit [self keywords searchParams xslFile contentType]
  (TableSearchRequest._init_fields self)
  (set self.keywords_pTableSearchRequest keywords)
  (set self.searchParams_pTableSearchRequest searchParams)
  (set self.xslFile_pTableSearchRequest xslFile)
  (set self.pageName_pTableSearchRequest self.pageName_pTableSearchRequest)
  (set self.contentType_pTableSearchRequest contentType)
  self)
(fn TableSearchRequest.new [...]
  (var self (setmetatable {} TableSearchRequest))
  (TableSearchRequest._jinit self ...)
  self)
(fn TableSearchRequest.setKeywords [self value]
  (set self.keywords_pTableSearchRequest value))
(fn TableSearchRequest.setParams [self searchParams]
  (set self.searchParams_pTableSearchRequest searchParams))
(fn TableSearchRequest.setXslFile [self value]
  (set self.xslFile_pTableSearchRequest value))
(fn TableSearchRequest.setFileBaseName [self value]
  (set self.pageName_pTableSearchRequest value))
(fn TableSearchRequest.setContentType [self value]
  (set self.contentType_pTableSearchRequest value))
(fn TableSearchRequest.getKeywords [self]
  self.keywords_pTableSearchRequest)
(fn TableSearchRequest.getParams [self]
  self.searchParams_pTableSearchRequest)
(fn TableSearchRequest.getXslFile [self]
  (var path (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getMainPath)) (.. ((. (require "allbinary_java") "to_string") (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH")) ((. (require "allbinary_java") "to_string") self.xslFile_pTableSearchRequest))))
  path)
(fn TableSearchRequest.getFileBaseName [self]
  self.pageName_pTableSearchRequest)
(fn TableSearchRequest.getContentType [self]
  self.contentType_pTableSearchRequest)
(fn TableSearchRequest.getFileBaseNameNode [self document]
  (ModDomHelper.createNameValueNodes document SearchData.FILENAME (self:getFileBaseName)))
TableSearchRequest

