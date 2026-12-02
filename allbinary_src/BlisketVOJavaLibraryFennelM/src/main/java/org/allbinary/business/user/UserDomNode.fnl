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
;; package org.allbinary.business.user
(var UserDomNode {})
(tset package.loaded "org.allbinary.business.user.UserDomNode" UserDomNode)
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
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var TableMappingInterface (java_lazy "org.allbinary.data.tables.TableMappingInterface"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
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
(set UserDomNode.__index UserDomNode)
(set UserDomNode.className "UserDomNode")
(set UserDomNode.javaClassName "org.allbinary.business.user.UserDomNode")
(set UserDomNode.java_implements " DomNodeInterface ")
(do
  (set UserDomNode.java_interfaces (fn []
      [DomNodeInterface])))
(fn UserDomNode._init_fields [self]
  (if (= self.dataMappingInterface nil)
    (do
      (set self.dataMappingInterface nil))))
(fn UserDomNode._jinit [self dataMappingInterface]
  (UserDomNode._init_fields self)
  (set self.dataMappingInterface dataMappingInterface)
  self)
(fn UserDomNode.new [...]
  (var self (setmetatable {} UserDomNode))
  (UserDomNode._jinit self ...)
  self)
(fn UserDomNode.toXmlNode [self document]
  (var EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (var hashMap (self.dataMappingInterface:toHashMap))
  (hashMap:put (. (EntryData.getInstance) "LASTMODIFIED") EMPTY_STRING)
  (hashMap:put (. (EntryData.getInstance) "ENCRYPTION") EMPTY_STRING)
  (hashMap:put UserData.PASSWORD EMPTY_STRING)
  (ModDomHelper.createNameValueNodes document UserData.NAME hashMap))
(fn UserDomNode.toXmlDoc [self]
  nil)
(fn UserDomNode.view [self]
  nil)
UserDomNode

