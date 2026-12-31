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
(var RequestParams {})
(tset package.loaded "org.allbinary.logic.communication.http.request.RequestParams" RequestParams)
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
(var Map (java_lazy "java.util.Map"))
(var Set (java_lazy "java.util.Set"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var RequestData (java_lazy "org.allbinary.logic.communication.http.request.RequestData"))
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
(set RequestParams.__index RequestParams)
(set RequestParams.className "RequestParams")
(set RequestParams.javaClassName "org.allbinary.logic.communication.http.request.RequestParams")
(fn RequestParams._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.map_pRequestParams nil)
    (do
      (set self.map_pRequestParams nil)))
  (set self.KEY_pRequestParams "Key: ")
  (set self.VALUE_pRequestParams " Value: "))
(fn RequestParams._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (RequestParams._new0 self ...)) (= count 1)
    (do
      (RequestParams._new1 self ...))
    (do
      (error (.. "No constructor of RequestParams takes " (.. count " arguments")))
      (values))))
(fn RequestParams.new [...]
  (var self (setmetatable {} RequestParams))
  (RequestParams._jinit self ...)
  self)
(fn RequestParams._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "HttpServletRequest")))
    (do
      (RequestParams._new1_1 self ...))
    (do
      (RequestParams._new1_2 self ...))))
(fn RequestParams._new0 [self]
  (RequestParams._init_fields self)
  (self.logUtil:putF "New RequestParams Size: 0" self self.commonStrings.CONSTRUCTOR)
  self)
(fn RequestParams._new1_1 [self request]
  (RequestParams._init_fields self)
  (set self.map_pRequestParams (request:getParameterMap))
  (self.logUtil:putF (.. "RequestParams Size: " ((. (require "allbinary_java") "to_string") (: (: (self:getMap) "keySet") "size"))) self self.commonStrings.CONSTRUCTOR)
  self)
(fn RequestParams._new1_2 [self pageContext]
  (RequestParams._init_fields self)
  (set self.map_pRequestParams (: (pageContext:getRequest) "getParameterMap"))
  (self.logUtil:putF (.. "Request Params Size: " ((. (require "allbinary_java") "to_string") (: (: (self:getMap) "keySet") "size"))) self self.commonStrings.CONSTRUCTOR)
  self)
(fn RequestParams.setMap [self map]
  (set self.map_pRequestParams map))
(fn RequestParams.getMap [self]
  self.map_pRequestParams)
(fn RequestParams.toXmlNode [self document]
  (var jf_ret_30 false)
  (var jf_val_30 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var node (document:createElement RequestData.REQUEST))
      (var stringBuffer (StringMaker.new))
      (var keys (self.map_pRequestParams:keySet))
      (var keyArray (keys:toArray))
      (var size (or keyArray.n (length keyArray)))
      (for [i 0 (- size 1)]
        (var key (. keyArray (+ i 1)))
        (var values_jf (self.map_pRequestParams:get key))
        (stringBuffer:delete 0 (: stringBuffer "length"))
        (stringBuffer:append self.KEY_pRequestParams)
        (stringBuffer:append key)
        (stringBuffer:append self.VALUE_pRequestParams)
        (stringBuffer:append (. values_jf 1))
        (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "toXmlNode(document)")
        (node:appendChild (ModDomHelper.createNameValueNodes document RequestData.PARAMETER ((. (require "allbinary_java") "new_string") key) ((. (require "allbinary_java") "new_string") (. values_jf 1)))))
      (do
        (values "__jreturn" node)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "toXmlNode(document)" e)
          (set jf_ret_30 true) (set jf_val_30 nil)))))
  (if jf_ret_30 jf_val_30
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn RequestParams.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (var keys (self.map_pRequestParams:keySet))
  (var keyArray (keys:toArray))
  (var size (or keyArray.n (length keyArray)))
  (var stringBuffer (StringMaker.new))
  (for [i 0 (- size 1)]
    (var key (. keyArray (+ i 1)))
    (var values_jf (self.map_pRequestParams:get key))
    (hashMap:put ((. (require "allbinary_java") "new_string") key) ((. (require "allbinary_java") "new_string") (. values_jf 1))))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append "RequestParams: ")
  (stringBuffer:append ((. (require "allbinary_java") "to_string") self.map_pRequestParams))
  (stringBuffer:append "\ntoHashMap: ")
  (stringBuffer:append ((. (require "allbinary_java") "to_string") hashMap))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "toHashMap()")
  hashMap)
RequestParams

