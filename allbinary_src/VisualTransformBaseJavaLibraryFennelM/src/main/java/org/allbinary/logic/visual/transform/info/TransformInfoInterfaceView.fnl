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
;; package org.allbinary.logic.visual.transform.info
(var TransformInfoInterfaceView {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.TransformInfoInterfaceView" TransformInfoInterfaceView)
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
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var TransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoData"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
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
(set TransformInfoInterfaceView.__index TransformInfoInterfaceView)
(set TransformInfoInterfaceView.className "TransformInfoInterfaceView")
(set TransformInfoInterfaceView.javaClassName "org.allbinary.logic.visual.transform.info.TransformInfoInterfaceView")
(set TransformInfoInterfaceView.java_implements " DomNodeInterface ")
(do
  (set TransformInfoInterfaceView.java_interfaces (fn []
      [DomNodeInterface])))
(fn TransformInfoInterfaceView._init_fields [self]
  (if (= self.transformInfoInterface nil)
    (do
      (set self.transformInfoInterface nil))))
(fn TransformInfoInterfaceView._jinit [self transformInfoInterface]
  (TransformInfoInterfaceView._init_fields self)
  (set self.transformInfoInterface transformInfoInterface)
  self)
(fn TransformInfoInterfaceView.new [...]
  (var self (setmetatable {} TransformInfoInterfaceView))
  (TransformInfoInterfaceView._jinit self ...)
  self)
(fn TransformInfoInterfaceView.toXmlNode [self document]
  (ModDomHelper.createNameValueNodes document (. (TransformInfoData.getInstance) "NAME") (self.transformInfoInterface:toHashMap)))
TransformInfoInterfaceView

