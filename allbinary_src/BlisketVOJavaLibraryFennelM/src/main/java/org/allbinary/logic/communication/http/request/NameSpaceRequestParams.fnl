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
(var NameSpaceRequestParams {})
(tset package.loaded "org.allbinary.logic.communication.http.request.NameSpaceRequestParams" NameSpaceRequestParams)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var DomData (java_lazy "org.allbinary.data.tree.dom.DomData"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var RequestParams (require "org.allbinary.logic.communication.http.request.RequestParams"))
(var NameSpaceRequestParam (java_lazy "org.allbinary.logic.communication.http.request.NameSpaceRequestParam"))
(var NameSpaceRequestParamData (java_lazy "org.allbinary.logic.communication.http.request.NameSpaceRequestParamData"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_instanceof_interface [interface wanted depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (= interface wanted)
    (do
      true)
    (do
      (if (or (not= (type interface) "table") (> depth 32))
        (do
          false)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_instanceof_interface each_jf wanted (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            false)))))))
(fn java_instanceof [object class]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_13) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var interfaces (rawget metatable "java_interfaces"))
      (if (not= interfaces nil)
        (do
          (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
            (if (java_instanceof_interface each_jf class 0)
              (do
                (set jf_ret_13 true) (set jf_val_13 true))))))
      (when (not jf_ret_13)
        (var parent (getmetatable metatable))
        (set metatable (and parent (java_real parent.__index))))))
  (if jf_ret_13 jf_val_13
    (do
    false)))
(fn java_is_interface [interface name depth]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_16 true) (set jf_val_16 true))))))
          (if jf_ret_16 jf_val_16
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (var class class)
  (while (and (not jf_ret_18) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_18 true) (set jf_val_18 true)))
    (when (not jf_ret_18)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_18 true) (set jf_val_18 true)))
      (when (not jf_ret_18)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_18]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_18 true) (set jf_val_18 true))))))
        (when (not jf_ret_18)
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
  (if jf_ret_18 jf_val_18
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_25 false)
        (var jf_val_25 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_26 false)
                (while (and (not (or jf_brk_26 jf_ret_25)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_25 true) (set jf_val_25 false)))
                      (when (not jf_ret_25)
                        (set jf_brk_26 true))))
                  (when (not (or jf_brk_26 jf_ret_25))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_25 jf_val_25
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(set NameSpaceRequestParams.__index NameSpaceRequestParams)
(set NameSpaceRequestParams.className "NameSpaceRequestParams")
(set NameSpaceRequestParams.javaClassName "org.allbinary.logic.communication.http.request.NameSpaceRequestParams")
(setmetatable NameSpaceRequestParams {"__index" RequestParams})
(fn NameSpaceRequestParams._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn NameSpaceRequestParams._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (NameSpaceRequestParams._new0 self ...)) (= count 1)
    (do
      (NameSpaceRequestParams._new1 self ...))
    (do
      (error (.. "No constructor of NameSpaceRequestParams takes " (.. count " arguments")))
      (values))))
(fn NameSpaceRequestParams.new [...]
  (var self (setmetatable {} NameSpaceRequestParams))
  (NameSpaceRequestParams._jinit self ...)
  self)
(fn NameSpaceRequestParams._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "HttpServletRequest")))
    (do
      (NameSpaceRequestParams._new1_1 self ...))
    (do
      (NameSpaceRequestParams._new1_2 self ...))))
(fn NameSpaceRequestParams._new0 [self]
  (java_super_init RequestParams self)
  (NameSpaceRequestParams._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF "Constructing empty" self self.commonStrings.CONSTRUCTOR)))
  self)
(fn NameSpaceRequestParams._new1_1 [self httpServletRequest]
  (java_super_init RequestParams self httpServletRequest)
  (NameSpaceRequestParams._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF "Constructing from HttpServletRequest" self self.commonStrings.CONSTRUCTOR)))
  self)
(fn NameSpaceRequestParams._new1_2 [self pageContext]
  (java_super_init RequestParams self pageContext)
  (NameSpaceRequestParams._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF "Constructing from PageContext" self self.commonStrings.CONSTRUCTOR)))
  self)
(fn NameSpaceRequestParams.createPackageNode [self document packageName packagePropertiesHashMap]
  (var node (document:createElement packageName))
  (var propertyKeySet (packagePropertiesHashMap:keySet))
  (var propertyKeySetArray (propertyKeySet:toArray))
  (var size (or propertyKeySetArray.n (length propertyKeySetArray)))
  (for [index 0 (- size 1)]
    (var propertyName (. propertyKeySetArray (+ index 1)))
    (var propertyValue (packagePropertiesHashMap:get propertyName))
    (var propertyNode (ModDomHelper.createTextNode document propertyName propertyValue))
    (node:appendChild propertyNode))
  node)
(do
  (java_overload NameSpaceRequestParams "createPackageNode" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Document"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (java_is java_a3 "HashMap")))) "ClassOrInterfaceType:Document,ClassOrInterfaceType:String,ClassOrInterfaceType:HashMap"))
(fn NameSpaceRequestParams.createPackageMultiNode [self document nameSpaceRequestParam packageName packagePropertiesHashMap]
  (var beginIndex (- (or (string.find packageName "[" 1 true) 0) 1))
  (var indexValue (string.sub packageName (+ (- (band (+ (+ beginIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1) (- (length packageName) 1)))
  (var multiElementPackage (string.sub packageName (+ 0 1) beginIndex))
  (var selectedValue (nameSpaceRequestParam:getValue))
  (var propertyValue (packagePropertiesHashMap:get DomData.VALUE))
  (if (not (rawequal (or (or (and (< propertyValue NameSpaceRequestParamData.VALUE) (- 1)) (and (> propertyValue NameSpaceRequestParamData.VALUE) 1)) 0) 0))
    (do
      (set selectedValue propertyValue)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF (.. "\nAppending Multinode Element: " (.. ((. (require "allbinary_java") "to_string") multiElementPackage) (.. "[" (.. ((. (require "allbinary_java") "to_string") indexValue) (.. "] " ((. (require "allbinary_java") "to_string") selectedValue)))))) self "createPackageMultiNode")))
  (var nextNode (ModDomHelper.createNameValueNodes document multiElementPackage selectedValue))
  (var indexNode (ModDomHelper.createTextNode document DomData.INDEX indexValue))
  (nextNode:appendChild indexNode)
  nextNode)
(do
  (java_overload NameSpaceRequestParams "createPackageMultiNode" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Document"))) (or (= java_a2 nil) (java_is java_a2 "NameSpaceRequestParam"))) (or (= java_a3 nil) (= (type java_a3) "string"))) (or (= java_a4 nil) (java_is java_a4 "HashMap")))) "ClassOrInterfaceType:Document,ClassOrInterfaceType:NameSpaceRequestParam,ClassOrInterfaceType:String,ClassOrInterfaceType:HashMap"))
(fn NameSpaceRequestParams.getRootNode [self rootElementPackage packagePropertiesHashMap document]
  (var rootNode (DomSearchHelper.getNodeNoThrow rootElementPackage (document:getChildNodes)))
  (if (rawequal rootNode nil)
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
        (do
          (self.logUtil:putF (.. "\nAppending Document Root: " (.. "\nElementName: " (.. ((. (require "allbinary_java") "to_string") rootElementPackage) (.. "\nProperties: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") packagePropertiesHashMap)))))) self "getRootNode")))
      (var node (self:createPackageNode document rootElementPackage packagePropertiesHashMap))
      (document:appendChild node)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
        (do
          (self.logUtil:putF (.. "\nAppended Document Created: " ((. (require "allbinary_java") "to_string") (XmlDocumentHelper.toString document))) self "getRootNode")))
      node)
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
        (do
          (self.logUtil:putF "\nUsing Existing Root Node" self "getRootNode")))
      rootNode)))
(do
  (java_overload NameSpaceRequestParams "getRootNode" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (java_is java_a2 "HashMap"))) (or (= java_a3 nil) (java_is java_a3 "Document")))) "ClassOrInterfaceType:String,ClassOrInterfaceType:HashMap,ClassOrInterfaceType:Document"))
(fn NameSpaceRequestParams.addNewProperties [self document node nextPackagePropertiesHashMap]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" "\nAdding Any New Properties: ") "append" ((. (require "allbinary_java") "to_string") nextPackagePropertiesHashMap)) "append" "\nto node: ") "append" (node:getNodeName))) self "addNewProperties")))
  (var propertyNameSet (nextPackagePropertiesHashMap:keySet))
  (var propertyNameSetArray (propertyNameSet:toArray))
  (var size (or propertyNameSetArray.n (length propertyNameSetArray)))
  (for [index 0 (- size 1)]
    (var nextPropertyName (. propertyNameSetArray (+ index 1)))
    (var propertyValue (: (StringUtil.getInstance) "getNonNull" (nextPackagePropertiesHashMap:get nextPropertyName)))
    (var valueNode (DomSearchHelper.getNodeNoThrow nextPropertyName (node:getChildNodes)))
    (if (not (rawequal valueNode nil))
      (do
        (var existingElementNodeTextNodeValue (DomNodeHelper.getTextNodeValue valueNode))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
          (do
            (self.logUtil:putF (.. "\nIf property: \"" (.. ((. (require "allbinary_java") "to_string") nextPropertyName) (.. " is the same as:\n" (.. "Node: " (.. ((. (require "allbinary_java") "to_string") (node:getNodeName)) (.. " then: " (.. ((. (require "allbinary_java") "to_string") propertyValue) (.. "==" ((. (require "allbinary_java") "to_string") existingElementNodeTextNodeValue))))))))) self "addNewProperties")))
        (if (not (rawequal (or (or (and (< propertyValue existingElementNodeTextNodeValue) (- 1)) (and (> propertyValue existingElementNodeTextNodeValue) 1)) 0) 0))
          (do
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
              (do
                (self.logUtil:putF "At least one Property from NameSpaceRequest Package was different from Node" self "addNewProperties")))
            (error ((. (require "java.lang.Exception") "new") "Property Modifications Should Not Occur") 0))))
      (do
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
          (do
            (self.logUtil:putF (.. "Adding a new Property: " (.. ((. (require "allbinary_java") "to_string") nextPropertyName) (.. "=" ((. (require "allbinary_java") "to_string") propertyValue)))) self "addNewProperties")))
        (var newPropertyNode (ModDomHelper.createTextNode document nextPropertyName propertyValue))
        (node:appendChild newPropertyNode))))
  node)
(do
  (java_overload NameSpaceRequestParams "addNewProperties" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Document"))) (or (= java_a2 nil) (java_is java_a2 "Node"))) (or (= java_a3 nil) (java_is java_a3 "HashMap")))) "ClassOrInterfaceType:Document,ClassOrInterfaceType:Node,ClassOrInterfaceType:HashMap"))
(fn NameSpaceRequestParams.isElementValueTextNodeEqual [self nextPackagePropertiesHashMap node]
  (var jf_ret_59 false)
  (var jf_val_59 nil)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF (.. "\nComparing the value property in: " (.. ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") nextPackagePropertiesHashMap)) (.. "\nto node child leaves of node: " ((. (require "allbinary_java") "to_string") (node:getNodeName))))) self "isElementValueTextNodeEqual")))
  (var propertyValue (nextPackagePropertiesHashMap:get DomData.VALUE))
  (var valueNode (DomSearchHelper.getNodeNoThrow DomData.VALUE (node:getChildNodes)))
  (if (not (rawequal valueNode nil))
    (do
      (var existingElementNodeTextNodeValue (DomNodeHelper.getTextNodeValue valueNode))
      (if (rawequal (or (or (and (< propertyValue existingElementNodeTextNodeValue) (- 1)) (and (> propertyValue existingElementNodeTextNodeValue) 1)) 0) 0)
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
            (do
              (self.logUtil:putF "Value Node is the same" self "isElementValueTextNodeEqual")))
          (set jf_ret_59 true) (set jf_val_59 true))))
    (do
      (set jf_ret_59 true) (set jf_val_59 true)))
  (if jf_ret_59 jf_val_59
    (do
    false)))
(do
  (java_overload NameSpaceRequestParams "isElementValueTextNodeEqual" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))) (or (= java_a2 nil) (java_is java_a2 "Node")))) "ClassOrInterfaceType:HashMap,ClassOrInterfaceType:Node"))
(fn NameSpaceRequestParams.isElementValueTextNodeUnique [self nextPackagePropertiesHashMap elementNodeVector]
  (var jf_ret_62 false)
  (var jf_val_62 nil)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF (.. "\nComparing Properties of: " (.. ((. (require "allbinary_java") "to_string") (elementNodeVector:size)) " Nodes")) self "isElementValueTextNodeUnique")))
  (var size (elementNodeVector:size))
  (for [index 0 (- size 1) &until jf_ret_62]
    (var existingElementNode (elementNodeVector:get index))
    (if (self:isElementValueTextNodeEqual nextPackagePropertiesHashMap existingElementNode)
      (do
        (set jf_ret_62 true) (set jf_val_62 index))))
  (if jf_ret_62 jf_val_62
    (do
    (- 1))))
(do
  (java_overload NameSpaceRequestParams "isElementValueTextNodeUnique" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList")))) "ClassOrInterfaceType:HashMap,ClassOrInterfaceType:BasicArrayList"))
(fn NameSpaceRequestParams.addChildren [self document rootNode nameSpaceRequestParam]
  (var node rootNode)
  (var packageVector (nameSpaceRequestParam:getPackages))
  (var size (packageVector:size))
  (for [index 1 (- size 1)]
    (var nextPackageName (packageVector:get index))
    (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
      (do
        (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" "\nTrying to Add Child to Node: ") "append" (node:getNodeName)) "append" "\nwith new PackageName: ") "append" nextPackageName)) self "addChildren")))
    (var nextPackagePropertiesHashMap (nameSpaceRequestParam:getPackageProperties index))
    (var elementNodeVector (DomSearchHelper.getAllNodesNoThrow nextPackageName (node:getChildNodes)))
    (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
      (do
        (self.logUtil:putF (.. "\nDocument Contains " (.. ((. (require "allbinary_java") "to_string") (elementNodeVector:size)) " Node(s) With Same Name")) self "addChildren")))
    (var isElementValueTextNodeUniqueIndex (self:isElementValueTextNodeUnique nextPackagePropertiesHashMap elementNodeVector))
    (if (and (or (rawequal (elementNodeVector:size) 0) (rawequal isElementValueTextNodeUniqueIndex (- 1))) (not (or (= (. (CommonSeps.getInstance) "BRACKET_CLOSE") "") (= (string.sub nextPackageName (- (length (. (CommonSeps.getInstance) "BRACKET_CLOSE")))) (. (CommonSeps.getInstance) "BRACKET_CLOSE")))))
      (do
        (var nextNode (self:createPackageNode document nextPackageName nextPackagePropertiesHashMap))
        (node:appendChild nextNode)
        (set node nextNode)
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
          (do
            (self.logUtil:putF (.. "\nAppended Package: " ((. (require "allbinary_java") "to_string") (node:getNodeName))) self "addChildren")
            (self.logUtil:putF (.. "\nAppended Document Created: " ((. (require "allbinary_java") "to_string") (XmlDocumentHelper.toString document))) self "addChildren")))) (or (= (. (CommonSeps.getInstance) "BRACKET_CLOSE") "") (= (string.sub nextPackageName (- (length (. (CommonSeps.getInstance) "BRACKET_CLOSE")))) (. (CommonSeps.getInstance) "BRACKET_CLOSE")))
      (do
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
          (do
            (self.logUtil:putF "Package is MultiNode: just append" self "addChildren")))
        (var nextNode (self:createPackageMultiNode document nameSpaceRequestParam nextPackageName nextPackagePropertiesHashMap))
        (node:appendChild nextNode)
        (set node nextNode)
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
          (do
            (self.logUtil:putF (.. "\nAppended Multinode Element: " ((. (require "allbinary_java") "to_string") (XmlDocumentHelper.toString document))) self "addChildren"))))
      (do
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
          (do
            (self.logUtil:putF "Value Node already exists: Now compare (properties to leaf nodes)" self "addChildren")))
        (var nodeNameDuplicateNode (elementNodeVector:get isElementValueTextNodeUniqueIndex))
        (set node (self:addNewProperties document nodeNameDuplicateNode nextPackagePropertiesHashMap))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
          (do
            (self.logUtil:putF "\nDuplicate Node Found: Moving to next child ^" self "addChildre"))))))
  document)
(do
  (java_overload NameSpaceRequestParams "addChildren" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Document"))) (or (= java_a2 nil) (java_is java_a2 "Node"))) (or (= java_a3 nil) (java_is java_a3 "NameSpaceRequestParam")))) "ClassOrInterfaceType:Document,ClassOrInterfaceType:Node,ClassOrInterfaceType:NameSpaceRequestParam"))
(fn NameSpaceRequestParams.addNameSpace [self key value document]
  (var jf_ret_70 false)
  (var jf_pack_70 nil)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" "NameSpace key: ") "append" key) "append" " Value: ") "append" value)) self "addNameSpace")))
  (var nameSpaceRequestParam (NameSpaceRequestParam.new key value))
  (var packageVector (nameSpaceRequestParam:getPackages))
  (var size (packageVector:size))
  (for [index 0 (- size 1) &until jf_ret_70]
    (var packageName (packageVector:get index))
    (var packagePropertiesHashMap (nameSpaceRequestParam:getPackageProperties (packageVector:indexOf packageName)))
    (var rootNode (self:getRootNode packageName packagePropertiesHashMap document))
    (if (< index (- size 1))
      (do
        (set jf_ret_70 true) (set jf_pack_70 (table.pack (self:addChildren document rootNode nameSpaceRequestParam))))))
  (if jf_ret_70 (if jf_pack_70 (table.unpack jf_pack_70 1 jf_pack_70.n))
    (do
    document)))
(do
  (java_overload NameSpaceRequestParams "addNameSpace" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (java_is java_a3 "Document")))) "ClassOrInterfaceType:String,ClassOrInterfaceType:String,ClassOrInterfaceType:Document"))
(fn NameSpaceRequestParams.toHashMap [self]
  (var document (DomDocumentHelper.create))
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (var keys (: (self:getMap) "keySet"))
  (var keyArray (keys:toArray))
  (var keySize (or keyArray.n (length keyArray)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF (.. "NameSpace Request Size: " ((. (require "allbinary_java") "to_string") (keys:size))) self "toHashMap")))
  (for [i 0 (- keySize 1)]
    (var key (. keyArray (+ i 1)))
    (var anyType (: (self:getMap) "get" key))
    (var className (or (. ((. (require "allbinary_java") "get_class") anyType) "javaClassName") (. ((. (require "allbinary_java") "get_class") anyType) "className")))
    (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
      (do
        (self.logUtil:putF (.. "Request Param Class: " ((. (require "allbinary_java") "to_string") className)) self "toHashMap")))
    (if (= (type (: (self:getMap) "get" key)) "string")
      (do
        (var value (: (self:getMap) "get" key))
        (if (< (- (or (string.find key NameSpaceRequestParamData.NAME 1 true) 0) 1) 0)
          (do
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
              (do
                (self.logUtil:putF (.. "Not NameSpace key: " (.. ((. (require "allbinary_java") "to_string") key) (.. " Value: " ((. (require "allbinary_java") "to_string") value)))) self "toHashMap()")))
            (hashMap:put ((. (require "allbinary_java") "new_string") key) ((. (require "allbinary_java") "new_string") value)))
          (do
            (set document (self:addNameSpace ((. (require "allbinary_java") "new_string") key) ((. (require "allbinary_java") "new_string") value) document))))) (java_instanceof (: (self:getMap) "get" key) table)
      (do
        (var values_jf (: (self:getMap) "get" key))
        (if (< (- (or (string.find key NameSpaceRequestParamData.NAME 1 true) 0) 1) 0)
          (do
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
              (do
                (self.logUtil:putF (.. "Not NameSpace key: " (.. ((. (require "allbinary_java") "to_string") key) (.. " Value: " ((. (require "allbinary_java") "to_string") (. values_jf 1))))) self "toHashMap()")))
            (hashMap:put ((. (require "allbinary_java") "new_string") key) ((. (require "allbinary_java") "new_string") (. values_jf 1))))
          (do
            (set document (self:addNameSpace ((. (require "allbinary_java") "new_string") key) ((. (require "allbinary_java") "new_string") (. values_jf 1)) document)))))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPREQUEST"))
    (do
      (self.logUtil:putF (.. "NameSpaceRequestParams: " (.. ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") (self:getMap))) (.. "\ntoHashMap(): " (.. ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") hashMap)) (.. "\nDocument Created: " ((. (require "allbinary_java") "to_string") (XmlDocumentHelper.toString document))))))) self "toHashMap()")))
  (hashMap:put NameSpaceRequestParamData.DOCUMENT document)
  hashMap)
(java_overload NameSpaceRequestParams "toHashMap" 0 nil "")
NameSpaceRequestParams

