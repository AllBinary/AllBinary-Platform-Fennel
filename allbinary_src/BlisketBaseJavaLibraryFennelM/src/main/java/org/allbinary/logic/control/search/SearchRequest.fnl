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
(var SearchRequest {})
(tset package.loaded "org.allbinary.logic.control.search.SearchRequest" SearchRequest)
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
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var AbContext (require "org.allbinary.business.context.AbContext"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var SearchData (java_lazy "org.allbinary.logic.control.search.SearchData"))
(var SearchParams (java_lazy "org.allbinary.logic.control.search.SearchParams"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set SearchRequest.__index SearchRequest)
(set SearchRequest.className "SearchRequest")
(set SearchRequest.javaClassName "org.allbinary.logic.control.search.SearchRequest")
(setmetatable SearchRequest {"__index" AbContext})
(fn SearchRequest._init_fields [self]
  (if (= self.xslFile nil)
    (do
      (set self.xslFile nil)))
  (if (= self.pageName nil)
    (do
      (set self.pageName nil)))
  (if (= self.contentType nil)
    (do
      (set self.contentType nil)))
  (if (= self.searchParams nil)
    (do
      (set self.searchParams nil)))
  (if (= self.storeFront nil)
    (do
      (set self.storeFront nil))))
(fn SearchRequest._jinit [self storeFront searchParams xslFile contentType propertiesHashMap pageContext]
  (java_super_init AbContext self propertiesHashMap pageContext)
  (SearchRequest._init_fields self)
  (set self.storeFront storeFront)
  (set self.searchParams searchParams)
  (set self.xslFile xslFile)
  (set self.pageName self.pageName)
  (set self.contentType contentType)
  self)
(fn SearchRequest.new [...]
  (var self (setmetatable {} SearchRequest))
  (SearchRequest._jinit self ...)
  self)
(fn SearchRequest.setStoreFront [self storeFront]
  (set self.storeFront storeFront))
(do
  (java_overload SearchRequest "setStoreFront" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "StoreFrontInterface"))))))
(fn SearchRequest.setParams [self searchParams]
  (set self.searchParams searchParams))
(do
  (java_overload SearchRequest "setParams" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "SearchParams"))))))
(fn SearchRequest.setXslFile [self value]
  (set self.xslFile value))
(do
  (java_overload SearchRequest "setXslFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn SearchRequest.setFileBaseName [self value]
  (set self.pageName value))
(do
  (java_overload SearchRequest "setFileBaseName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn SearchRequest.setContentType [self value]
  (set self.contentType value))
(do
  (java_overload SearchRequest "setContentType" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn SearchRequest.getStoreFront [self]
  self.storeFront)
(java_overload SearchRequest "getStoreFront" 0)
(fn SearchRequest.getParams [self]
  self.searchParams)
(java_overload SearchRequest "getParams" 0)
(fn SearchRequest.getXslFile [self]
  self.xslFile)
(java_overload SearchRequest "getXslFile" 0)
(fn SearchRequest.getFileBaseName [self]
  self.pageName)
(java_overload SearchRequest "getFileBaseName" 0)
(fn SearchRequest.getContentType [self]
  self.contentType)
(java_overload SearchRequest "getContentType" 0)
(fn SearchRequest.getFileBaseNameNode [self document]
  (ModDomHelper.createNameValueNodes document SearchData.FILENAME (self:getFileBaseName)))
(do
  (java_overload SearchRequest "getFileBaseNameNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
SearchRequest

