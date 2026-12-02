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
;; package org.allbinary.logic.communication.http.request
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MultipartRequestParams {})
(tset package.loaded "org.allbinary.logic.communication.http.request.MultipartRequestParams" MultipartRequestParams)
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
(var List (java_lazy "java.util.List"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var AbFileUploadFactory (java_lazy "org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var FileItem (java_lazy "org.apache.commons.fileupload.FileItem"))
(var InvalidContentTypeException (java_lazy "org.apache.commons.fileupload.FileUploadBase.InvalidContentTypeException"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var RequestParams (require "org.allbinary.logic.communication.http.request.RequestParams"))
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
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set MultipartRequestParams.__index MultipartRequestParams)
(set MultipartRequestParams.className "MultipartRequestParams")
(set MultipartRequestParams.javaClassName "org.allbinary.logic.communication.http.request.MultipartRequestParams")
(setmetatable MultipartRequestParams {"__index" RequestParams})
(fn MultipartRequestParams._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.special false))
(fn MultipartRequestParams._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (MultipartRequestParams._new1 self ...))
    (do
      (error (.. "No constructor of MultipartRequestParams takes " (.. count " arguments")))
      (values))))
(fn MultipartRequestParams.new [...]
  (var self (setmetatable {} MultipartRequestParams))
  (MultipartRequestParams._jinit self ...)
  self)
(fn MultipartRequestParams._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "HttpServletRequest")))
    (do
      (MultipartRequestParams._new1_1 self ...))
    (do
      (MultipartRequestParams._new1_2 self ...))))
(fn MultipartRequestParams._new1_1 [self request]
  (java_super_init RequestParams self)
  (MultipartRequestParams._init_fields self)
  (self:processMultipartRequest request)
  self)
(fn MultipartRequestParams._new1_2 [self pageContext]
  (java_super_init RequestParams self)
  (MultipartRequestParams._init_fields self)
  (self:processMultipartRequest (pageContext:getRequest))
  self)
(fn MultipartRequestParams.setSpecial [self]
  (set self.special true))
(java_overload MultipartRequestParams "setSpecial" 0)
(fn MultipartRequestParams.processMultipartRequest [self request]
  (var (try_ok try_error try_value) (pcall (fn []
      (var specialRequest (: (StdUtil.getInstance) "createHashMap"))
      (var multipartRequestList (: (AbFileUploadFactory.getInstance) "getFileItemStreamList" request))
      (if (not (rawequal multipartRequestList nil))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "FileItem List Size: ") ((. (require "allbinary_java") "to_string") (multipartRequestList:size))) self "processMultipartRequest()")))
          (var fileItemArray (multipartRequestList:toArray))
          (var size (or fileItemArray.n (length fileItemArray)))
          (for [index 0 (- size 1)]
            (var fileItem (. fileItemArray (+ index 1)))
            (var name (fileItem:getName))
            (if (: (StringValidationUtil.getInstance) "isEmpty" name)
              (do
                (specialRequest:put (fileItem:getFieldName) (fileItem:getString)))
              (do
                (specialRequest:put (fileItem:getFieldName) fileItem))))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Special Request Data: ") ((. (require "allbinary_java") "to_string") (tostring specialRequest))) self "processMultipartRequest()")))
          (self:setSpecial)
          (self:setMap specialRequest))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
        (do
          (self.logUtil:putF "Using Normal RequestParams" self "processMultipartRequest()")))
      ((java_super RequestParams "setMap" 1) self (request:getParameterMap)))))
(do
  (java_overload MultipartRequestParams "processMultipartRequest" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HttpServletRequest"))))))
(fn MultipartRequestParams.toHashMap [self]
  (if self.special
    (do
      (self:getMap))
    (do
      ((java_super RequestParams "toHashMap" 0) self))))
(java_overload MultipartRequestParams "toHashMap" 0)
MultipartRequestParams

