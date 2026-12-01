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
;; package org.allbinary.business.user.address
(var StreetAddress {})
(tset package.loaded "org.allbinary.business.user.address.StreetAddress" StreetAddress)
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
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var StreetAddressData (java_lazy "org.allbinary.business.user.address.StreetAddressData"))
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
(set StreetAddress.__index StreetAddress)
(set StreetAddress.className "StreetAddress")
(set StreetAddress.javaClassName "org.allbinary.business.user.address.StreetAddress")
(fn StreetAddress._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.id nil)
    (do
      (set self.id nil)))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.street nil)
    (do
      (set self.street nil)))
  (if (= self.city nil)
    (do
      (set self.city nil)))
  (if (= self.state nil)
    (do
      (set self.state nil)))
  (if (= self.code nil)
    (do
      (set self.code nil)))
  (if (= self.country nil)
    (do
      (set self.country nil)))
  (set self.isDefault_f false))
(fn StreetAddress._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (StreetAddress._new0 self ...)) (= count 1)
    (do
      (StreetAddress._new1 self ...)) (= count 6)
    (do
      (StreetAddress._new6 self ...))
    (do
      (error (.. "No constructor of StreetAddress takes " (.. count " arguments")))
      (values))))
(fn StreetAddress.new [...]
  (var self (setmetatable {} StreetAddress))
  (StreetAddress._jinit self ...)
  self)
(fn StreetAddress._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "Node")))
    (do
      (StreetAddress._new1_1 self ...))
    (do
      (if (and true (or (= java_a1 nil) (java_is java_a1 "StreetAddress")))
        (do
          (StreetAddress._new1_2 self ...))
        (do
          (if (and true (or (= java_a1 nil) (java_is java_a1 "HttpServletRequest")))
            (do
              (StreetAddress._new1_3 self ...))
            (do
              (StreetAddress._new1_4 self ...))))))))
(fn StreetAddress._new0 [self]
  (StreetAddress._init_fields self)
  self)
(fn StreetAddress._new1_1 [self node]
  (StreetAddress._init_fields self)
  (var nameNode (DomSearchHelper.getNode StreetAddressData.NAME (node:getChildNodes)))
  (set self.name_f (DomNodeHelper.getTextNodeValue nameNode))
  (var streetNode (DomSearchHelper.getNode StreetAddressData.STREET (node:getChildNodes)))
  (set self.street (DomNodeHelper.getTextNodeValue streetNode))
  (var cityNode (DomSearchHelper.getNode StreetAddressData.CITY (node:getChildNodes)))
  (set self.city (DomNodeHelper.getTextNodeValue cityNode))
  (var stateNode (DomSearchHelper.getNode StreetAddressData.STATE (node:getChildNodes)))
  (set self.state (DomNodeHelper.getTextNodeValue stateNode))
  (var codeNode (DomSearchHelper.getNode StreetAddressData.CODE (node:getChildNodes)))
  (set self.code (DomNodeHelper.getTextNodeValue codeNode))
  (var countryNode (DomSearchHelper.getNode StreetAddressData.COUNTRY (node:getChildNodes)))
  (set self.country (DomNodeHelper.getTextNodeValue countryNode))
  (self:log)
  self)
(fn StreetAddress._new1_2 [self streetAddress]
  (StreetAddress._init_fields self)
  (set self.id (streetAddress:getId))
  (set self.name_f (streetAddress:getName))
  (set self.street (streetAddress:getStreet))
  (set self.city (streetAddress:getCity))
  (set self.state (streetAddress:getState))
  (set self.code (streetAddress:getCode))
  (set self.country (streetAddress:getCountry))
  (set self.isDefault_f (streetAddress:isDefault))
  (self:log)
  self)
(fn StreetAddress._new1_3 [self request]
  (StreetAddress._init_fields self)
  (self:setId (request:getParameter StreetAddressData.ID))
  (self:setName (request:getParameter StreetAddressData.NAME))
  (self:setStreet (request:getParameter StreetAddressData.STREET))
  (self:setCity (request:getParameter StreetAddressData.CITY))
  (self:setState (request:getParameter StreetAddressData.STATE))
  (self:setCode (request:getParameter StreetAddressData.CODE))
  (self:setCountry (request:getParameter StreetAddressData.COUNTRY))
  (self:log)
  self)
(fn StreetAddress._new6 [self name street city state code country]
  (StreetAddress._init_fields self)
  (set self.name_f name)
  (set self.street street)
  (set self.city city)
  (set self.state state)
  (set self.code code)
  (set self.country country)
  (self:log)
  self)
(fn StreetAddress._new1_4 [self address]
  (StreetAddress._init_fields self)
  (set self.id (address:get StreetAddressData.ID))
  (set self.name_f (address:get StreetAddressData.NAME))
  (set self.street (address:get StreetAddressData.STREET))
  (set self.city (address:get StreetAddressData.CITY))
  (set self.state (address:get StreetAddressData.STATE))
  (set self.code (address:get StreetAddressData.CODE))
  (set self.country (address:get StreetAddressData.COUNTRY))
  (var def (address:get StreetAddressData.DEFAULT))
  (if (and (not (rawequal def nil)) (rawequal (or (or (and (< def StreetAddressData.DEFAULT) (- 1)) (and (> def StreetAddressData.DEFAULT) 1)) 0) 0))
    (do
      (set self.isDefault_f true))
    (do
      (set self.isDefault_f false)))
  (self:log)
  self)
(fn StreetAddress.log [self]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Created Address: \n") ((. (require "allbinary_java") "to_string") (self:toHashMap))) self "log"))))
(fn StreetAddress.setId [self id]
  (set self.id id))
(fn StreetAddress.setName [self name]
  (set self.name_f name))
(fn StreetAddress.setStreet [self value]
  (set self.street value))
(fn StreetAddress.setCity [self value]
  (set self.city value))
(fn StreetAddress.setState [self value]
  (set self.state value))
(fn StreetAddress.setCode [self value]
  (set self.code value))
(fn StreetAddress.setCountry [self value]
  (set self.country value))
(fn StreetAddress.getName [self]
  self.name_f)
(fn StreetAddress.getStreet [self]
  self.street)
(fn StreetAddress.getCity [self]
  self.city)
(fn StreetAddress.getState [self]
  self.state)
(fn StreetAddress.getCode [self]
  self.code)
(fn StreetAddress.getCountry [self]
  self.country)
(fn StreetAddress.getId [self]
  self.id)
(fn StreetAddress.isDefault [self]
  self.isDefault_f)
(fn StreetAddress.isEmpty [self]
  (var EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (if (and (and (and (and (and (and (and (and (and (and (and (rawequal (self:getName) nil) (rawequal (: (self:getName) "compareTo" EMPTY_STRING) 0)) (rawequal (self:getStreet) nil)) (rawequal (: (self:getStreet) "compareTo" EMPTY_STRING) 0)) (rawequal (self:getCity) nil)) (rawequal (: (self:getCity) "compareTo" EMPTY_STRING) 0)) (rawequal (self:getState) nil)) (rawequal (: (self:getState) "compareTo" EMPTY_STRING) 0)) (rawequal (self:getCode) nil)) (rawequal (: (self:getCode) "compareTo" EMPTY_STRING) 0)) (rawequal (self:getCountry) nil)) (rawequal (: (self:getCountry) "compareTo" EMPTY_STRING) 0))
    (do
      true)
    (do
      false)))
(fn StreetAddress.isValid [self]
  (var EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (if (or (or (or (or (or (or (or (or (or (or (or (rawequal (self:getName) nil) (rawequal (: (self:getName) "compareTo" EMPTY_STRING) 0)) (rawequal (self:getStreet) nil)) (rawequal (: (self:getStreet) "compareTo" EMPTY_STRING) 0)) (rawequal (self:getCity) nil)) (rawequal (: (self:getCity) "compareTo" EMPTY_STRING) 0)) (rawequal (self:getState) nil)) (rawequal (: (self:getState) "compareTo" EMPTY_STRING) 0)) (rawequal (self:getCode) nil)) (rawequal (: (self:getCode) "compareTo" EMPTY_STRING) 0)) (rawequal (self:getCountry) nil)) (rawequal (: (self:getCountry) "compareTo" EMPTY_STRING) 0))
    (do
      false)
    (do
      true)))
(fn StreetAddress.validationInfo [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Address Failed To Validate - All fields must contain data.<br></br>")
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired (self:getName) StreetAddressData.MIN StreetAddressData.MAX)))
    (do
      (stringBuffer:append "Please enter a valid name")
      (stringBuffer:append "<br></br>")))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired (self:getStreet) StreetAddressData.MIN StreetAddressData.MAX)))
    (do
      (stringBuffer:append "Please enter a valid street")
      (stringBuffer:append "<br></br>")))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired (self:getCity) StreetAddressData.MIN StreetAddressData.MAX)))
    (do
      (stringBuffer:append "Please enter a valid city")
      (stringBuffer:append "<br></br>")))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired (self:getState) StreetAddressData.MIN StreetAddressData.MAX)))
    (do
      (stringBuffer:append "Please enter a valid state")
      (stringBuffer:append "<br></br>")))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired (self:getCode) StreetAddressData.MIN StreetAddressData.MAX)))
    (do
      (stringBuffer:append "Please enter a valid zipcode")
      (stringBuffer:append "<br></br>")))
  (if (not (pick-values 1 (stringValidationUtil:isValidRequired (self:getCountry) StreetAddressData.MIN StreetAddressData.MAX)))
    (do
      (stringBuffer:append "Please enter a valid country")
      (stringBuffer:append "<br></br>")))
  (tostring stringBuffer))
(fn StreetAddress.toValidationInfoDoc [self]
  nil)
(fn StreetAddress.toValidationInfoNode [self document]
  (var (try_ok try_error try_value) (pcall (fn []
      (var node (document:createElement StreetAddressData.FORM))
      (node:appendChild (self:toXmlNode document))
      (do
        (values "__jreturn" node)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGINGERROR"))
        (do
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self "toValidationInfoNode" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn StreetAddress.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put StreetAddressData.ID self.id)
  (hashMap:put StreetAddressData.NAME self.name_f)
  (hashMap:put StreetAddressData.STREET self.street)
  (hashMap:put StreetAddressData.CITY self.city)
  (hashMap:put StreetAddressData.STATE self.state)
  (hashMap:put StreetAddressData.CODE self.code)
  (hashMap:put StreetAddressData.COUNTRY self.country)
  hashMap)
(fn StreetAddress.toXmlNode [self document]
  (var stringUtil (StringUtil.getInstance))
  (var hashMap (self:toHashMap))
  (var keySet (hashMap:keySet))
  (var keyArray (keySet:toArray))
  (var size (or keyArray.n (length keyArray)))
  (var node (document:createElement StreetAddressData.ADDRESS))
  (for [i 0 (- size 1)]
    (var name (. keyArray (+ i 1)))
    (var value (stringUtil:getNonNull (hashMap:get name)))
    (node:appendChild (ModDomHelper.createNameValueNodes document name value)))
  node)
StreetAddress

