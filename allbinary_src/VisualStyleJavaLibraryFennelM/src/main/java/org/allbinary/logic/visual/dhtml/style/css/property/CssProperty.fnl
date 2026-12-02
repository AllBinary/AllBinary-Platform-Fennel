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
;; package org.allbinary.logic.visual.dhtml.style.css.property
(var CssProperty {})
(tset package.loaded "org.allbinary.logic.visual.dhtml.style.css.property.CssProperty" CssProperty)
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
(var DomData (java_lazy "org.allbinary.data.tree.dom.DomData"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var CssPropertyData (java_lazy "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyData"))
(var CssPropertyValues (java_lazy "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValues"))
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
(set CssProperty.__index CssProperty)
(set CssProperty.className "CssProperty")
(set CssProperty.javaClassName "org.allbinary.logic.visual.dhtml.style.css.property.CssProperty")
(set CssProperty.java_implements " DomNodeInterface ")
(do
  (set CssProperty.java_interfaces (fn []
      [DomNodeInterface])))
(fn CssProperty._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.propertyName nil)
    (do
      (set self.propertyName nil)))
  (if (= self.cssPropertyValues nil)
    (do
      (set self.cssPropertyValues nil))))
(fn CssProperty._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (CssProperty._new1 self ...))
    (do
      (error (.. "No constructor of CssProperty takes " (.. count " arguments")))
      (values))))
(fn CssProperty.new [...]
  (var self (setmetatable {} CssProperty))
  (CssProperty._jinit self ...)
  self)
(fn CssProperty._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (= (type java_a1) "string")))
    (do
      (CssProperty._new1_1 self ...))
    (do
      (CssProperty._new1_2 self ...))))
(fn CssProperty._new1_1 [self name]
  (CssProperty._init_fields self)
  (set self.propertyName name)
  (set self.cssPropertyValues (CssPropertyValues.new))
  self)
(fn CssProperty._new1_2 [self node]
  (CssProperty._init_fields self)
  (var propertyNode (DomSearchHelper.getNode DomData.VALUE (node:getChildNodes)))
  (set self.propertyName (DomNodeHelper.getTextNodeValue propertyNode))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "STYLE"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Name: ") ((. (require "allbinary_java") "to_string") (self:getName))) self "CssProperty()")))
  (var propertyValuesNode (DomSearchHelper.getNode (. (CssPropertyData.getInstance) "VALUES") (node:getChildNodes)))
  (set self.cssPropertyValues (CssPropertyValues.new propertyValuesNode))
  self)
(fn CssProperty.getName [self]
  self.propertyName)
(fn CssProperty.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put (. (CssPropertyData.getInstance) "NAME") self.propertyName)
  hashMap)
(fn CssProperty.toXmlNode [self document]
  (var hashMap (self:toHashMap))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "CssView HashMap: ") ((. (require "allbinary_java") "to_string") (tostring hashMap))) self "toXmlNode()")))
  (var node (ModDomHelper.createNameValueNodes document (. (CssPropertyData.getInstance) "NAME") self.propertyName))
  (node:appendChild (self.cssPropertyValues:toXmlNode document))
  node)
CssProperty

