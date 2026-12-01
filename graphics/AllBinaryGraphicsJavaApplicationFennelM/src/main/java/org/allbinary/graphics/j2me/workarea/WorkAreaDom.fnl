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
;; package org.allbinary.graphics.j2me.workarea
(var WorkAreaDom {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.WorkAreaDom" WorkAreaDom)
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
(var DomHelper (java_lazy "org.allbinary.dom.DomHelper"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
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
(set WorkAreaDom.__index WorkAreaDom)
(set WorkAreaDom.className "WorkAreaDom")
(set WorkAreaDom.javaClassName "org.allbinary.graphics.j2me.workarea.WorkAreaDom")
(fn WorkAreaDom._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.canvasNodeList nil)
    (do
      (set self.canvasNodeList nil))))
(fn WorkAreaDom._jinit [self document]
  (WorkAreaDom._init_fields self)
  (var workAreaNodeList (document:getElementsByTagName WorkAreaDom.WORKAREA))
  (if (not (rawequal workAreaNodeList nil))
    (do
      (var numberOfworkAreas (workAreaNodeList:getLength))
      (if (rawequal numberOfworkAreas 1)
        (do
          (var numberOfNodes (workAreaNodeList:getLength))
          (var nameNode (: (DomHelper.getInstance) "searchNodeList" WorkAreaDom.NAME (: (workAreaNodeList:item 0) "getChildNodes")))
          (var nameTextNode (nameNode:getFirstChild))
          (set self.name_f (nameTextNode:getNodeValue)))
        (do
          (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Wrong Number of WorkAreas: ") ((. (require "allbinary_java") "to_string") numberOfworkAreas))) 0)))
      (set self.canvasNodeList (: (DomHelper.getInstance) "getChildrenWithoutTextNodes" WorkAreaDom.FRAMES (: (workAreaNodeList:item 0) "getChildNodes"))))
    (do
      (error ((. (require "java.lang.Exception") "new") "workArea Node Not Found") 0)))
  self)
(fn WorkAreaDom.new [...]
  (var self (setmetatable {} WorkAreaDom))
  (WorkAreaDom._jinit self ...)
  self)
(fn WorkAreaDom.getName [self]
  self.name_f)
(fn WorkAreaDom.getCanvasNodes [self]
  self.canvasNodeList)
(set WorkAreaDom.WORKAREA "workArea")
(set WorkAreaDom.NAME "name")
(set WorkAreaDom.FRAMES "frames")
WorkAreaDom

