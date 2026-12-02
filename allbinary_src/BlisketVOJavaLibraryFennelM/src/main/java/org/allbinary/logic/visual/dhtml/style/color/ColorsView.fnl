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
;; package org.allbinary.logic.visual.dhtml.style.color
(var ColorsView {})
(tset package.loaded "org.allbinary.logic.visual.dhtml.style.color.ColorsView" ColorsView)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var ColorData (java_lazy "org.allbinary.logic.visual.dhtml.style.color.ColorData"))
(var ColorsData (java_lazy "org.allbinary.logic.visual.dhtml.style.color.ColorsData"))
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
(set ColorsView.__index ColorsView)
(set ColorsView.className "ColorsView")
(set ColorsView.javaClassName "org.allbinary.logic.visual.dhtml.style.color.ColorsView")
(set ColorsView.java_implements " DomNodeInterface ")
(do
  (set ColorsView.java_interfaces (fn []
      [DomNodeInterface])))
(fn ColorsView._init_fields [self]
  (set self.commonPhoneStrings (CommonPhoneStrings.getInstance))
  (set self.HEXRADIX 16)
  (set self.MAX 255)
  (set self.delta 20))
(fn ColorsView._jinit [self]
  (ColorsView._init_fields self)
  self)
(fn ColorsView.new [...]
  (var self (setmetatable {} ColorsView))
  (ColorsView._jinit self ...)
  self)
(fn ColorsView.getColorNode [self document redIndex greenIndex blueIndex]
  (var hexColorStringBuffer (StringMaker.new))
  (if (< redIndex self.HEXRADIX)
    (do
      (hexColorStringBuffer:append self.commonPhoneStrings.ZERO)))
  (hexColorStringBuffer:append ((. (require "java.lang.Integer") "toString") redIndex self.HEXRADIX))
  (if (< greenIndex self.HEXRADIX)
    (do
      (hexColorStringBuffer:append self.commonPhoneStrings.ZERO)))
  (hexColorStringBuffer:append ((. (require "java.lang.Integer") "toString") greenIndex self.HEXRADIX))
  (if (< blueIndex self.HEXRADIX)
    (do
      (hexColorStringBuffer:append self.commonPhoneStrings.ZERO)))
  (hexColorStringBuffer:append ((. (require "java.lang.Integer") "toString") blueIndex self.HEXRADIX))
  (var colorNode (ModDomHelper.createNameValueNodes document (. (ColorData.getInstance) "NAME") (tostring hexColorStringBuffer)))
  colorNode)
(fn ColorsView.toXmlNode [self document]
  (var node (ModDomHelper.createNameValueNodes document (. (ColorsData.getInstance) "NAME") "RGB Colors In Hex"))
  (var blackNode (ModDomHelper.createNameValueNodes document (. (ColorData.getInstance) "NAME") "000000"))
  (node:appendChild blackNode)
  (for [index 0 (- self.MAX 1) self.delta]
    (var hexColorStringBuffer (StringMaker.new))
    (if (< index self.HEXRADIX)
      (do
        (hexColorStringBuffer:append self.commonPhoneStrings.ZERO)))
    (hexColorStringBuffer:append ((. (require "java.lang.Integer") "toString") index self.HEXRADIX))
    (if (< index self.HEXRADIX)
      (do
        (hexColorStringBuffer:append self.commonPhoneStrings.ZERO)))
    (hexColorStringBuffer:append ((. (require "java.lang.Integer") "toString") index self.HEXRADIX))
    (if (< index self.HEXRADIX)
      (do
        (hexColorStringBuffer:append self.commonPhoneStrings.ZERO)))
    (hexColorStringBuffer:append ((. (require "java.lang.Integer") "toString") index self.HEXRADIX))
    (var colorNode (ModDomHelper.createNameValueNodes document (. (ColorData.getInstance) "NAME") (tostring hexColorStringBuffer)))
    (node:appendChild colorNode))
  (var whiteNode (ModDomHelper.createNameValueNodes document (. (ColorData.getInstance) "NAME") "FFFFFF"))
  (node:appendChild whiteNode)
  (for [blueIndex (java_idiv self.MAX 2) (- self.MAX 1) self.delta]
    (for [greenIndex 0 (- (java_idiv self.MAX 2) 1) self.delta]
      (for [redIndex 0 (- (java_idiv self.MAX 2) 1) self.delta]
        (node:appendChild (self:getColorNode document redIndex greenIndex blueIndex)))))
  (for [redIndex (java_idiv self.MAX 2) (- self.MAX 1) self.delta]
    (for [greenIndex 0 (- (java_idiv self.MAX 2) 1) self.delta]
      (for [blueIndex 0 (- (java_idiv self.MAX 2) 1) self.delta]
        (node:appendChild (self:getColorNode document redIndex greenIndex blueIndex)))))
  (for [greenIndex (java_idiv self.MAX 2) (- self.MAX 1) self.delta]
    (for [redIndex 0 (- (java_idiv self.MAX 2) 1) self.delta]
      (for [blueIndex 0 (- (java_idiv self.MAX 2) 1) self.delta]
        (node:appendChild (self:getColorNode document redIndex greenIndex blueIndex)))))
  (for [greenIndex 0 (- self.MAX 1) (* 2 self.delta)]
    (for [redIndex 0 (- self.MAX 1) (* 2 self.delta)]
      (for [blueIndex 0 (- self.MAX 1) (* 2 self.delta)]
        (node:appendChild (self:getColorNode document redIndex greenIndex blueIndex)))))
  node)
ColorsView

