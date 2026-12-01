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
;; package org.allbinary.data.tree.dom
(var DomNodeListHelper {})
(tset package.loaded "org.allbinary.data.tree.dom.DomNodeListHelper" DomNodeListHelper)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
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
(set DomNodeListHelper.__index DomNodeListHelper)
(set DomNodeListHelper.className "DomNodeListHelper")
(set DomNodeListHelper.javaClassName "org.allbinary.data.tree.dom.DomNodeListHelper")
(fn DomNodeListHelper._jinit [self]
  self)
(fn DomNodeListHelper.new []
  (DomNodeListHelper._jinit (setmetatable {} DomNodeListHelper)))
(fn DomNodeListHelper.getVector [nodeList]
  (var vector (BasicArrayListD.new))
  (var size (nodeList:getLength))
  (for [index 0 (- size 1)]
    (vector:add (DomNodeHelper.getTextNodeValue (nodeList:item index))))
  vector)
DomNodeListHelper

