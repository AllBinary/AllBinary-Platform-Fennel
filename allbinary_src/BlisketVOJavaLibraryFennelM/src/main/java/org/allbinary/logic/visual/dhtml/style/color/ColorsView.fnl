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
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var ColorData (java_lazy "org.allbinary.logic.visual.dhtml.style.color.ColorData"))
(var ColorsData (java_lazy "org.allbinary.logic.visual.dhtml.style.color.ColorsData"))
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
(set ColorsView.__index ColorsView)
(set ColorsView.className "ColorsView")
(set ColorsView.javaClassName "org.allbinary.logic.visual.dhtml.style.color.ColorsView")
(set ColorsView.java_implements " DomNodeInterface ")
(do
  (set ColorsView.java_interfaces (fn []
      [DomNodeInterface])))
(fn ColorsView._init_fields [self]
  (set self.commonPhoneStrings_pColorsView (CommonPhoneStrings.getInstance))
  (set self.HEXRADIX_pColorsView 16)
  (set self.MAX_pColorsView 255)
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
  (if (< redIndex self.HEXRADIX_pColorsView)
    (do
      (hexColorStringBuffer:append self.commonPhoneStrings_pColorsView.ZERO)))
  (hexColorStringBuffer:append ((. (require "java.lang.Integer") "toString") redIndex self.HEXRADIX_pColorsView))
  (if (< greenIndex self.HEXRADIX_pColorsView)
    (do
      (hexColorStringBuffer:append self.commonPhoneStrings_pColorsView.ZERO)))
  (hexColorStringBuffer:append ((. (require "java.lang.Integer") "toString") greenIndex self.HEXRADIX_pColorsView))
  (if (< blueIndex self.HEXRADIX_pColorsView)
    (do
      (hexColorStringBuffer:append self.commonPhoneStrings_pColorsView.ZERO)))
  (hexColorStringBuffer:append ((. (require "java.lang.Integer") "toString") blueIndex self.HEXRADIX_pColorsView))
  (var colorNode (ModDomHelper.createNameValueNodes document (. (ColorData.getInstance) "NAME") ((. (require "allbinary_java") "to_string") hexColorStringBuffer)))
  colorNode)
(fn ColorsView.toXmlNode [self document]
  (var node (ModDomHelper.createNameValueNodes document (. (ColorsData.getInstance) "NAME") "RGB Colors In Hex"))
  (var blackNode (ModDomHelper.createNameValueNodes document (. (ColorData.getInstance) "NAME") "000000"))
  (node:appendChild blackNode)
  (do
    (var index 0)
    (while (< index self.MAX_pColorsView)
      (var hexColorStringBuffer (StringMaker.new))
      (if (< index self.HEXRADIX_pColorsView)
        (do
          (hexColorStringBuffer:append self.commonPhoneStrings_pColorsView.ZERO)))
      (hexColorStringBuffer:append ((. (require "java.lang.Integer") "toString") index self.HEXRADIX_pColorsView))
      (if (< index self.HEXRADIX_pColorsView)
        (do
          (hexColorStringBuffer:append self.commonPhoneStrings_pColorsView.ZERO)))
      (hexColorStringBuffer:append ((. (require "java.lang.Integer") "toString") index self.HEXRADIX_pColorsView))
      (if (< index self.HEXRADIX_pColorsView)
        (do
          (hexColorStringBuffer:append self.commonPhoneStrings_pColorsView.ZERO)))
      (hexColorStringBuffer:append ((. (require "java.lang.Integer") "toString") index self.HEXRADIX_pColorsView))
      (var colorNode (ModDomHelper.createNameValueNodes document (. (ColorData.getInstance) "NAME") ((. (require "allbinary_java") "to_string") hexColorStringBuffer)))
      (node:appendChild colorNode)
      (set index (- (band (+ (+ index self.delta) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (var whiteNode (ModDomHelper.createNameValueNodes document (. (ColorData.getInstance) "NAME") "FFFFFF"))
  (node:appendChild whiteNode)
  (do
    (var blueIndex (java_idiv self.MAX_pColorsView 2))
    (while (< blueIndex self.MAX_pColorsView)
      (do
        (var greenIndex 0)
        (while (< greenIndex (java_idiv self.MAX_pColorsView 2))
          (do
            (var redIndex 0)
            (while (< redIndex (java_idiv self.MAX_pColorsView 2))
              (node:appendChild (self:getColorNode document redIndex greenIndex blueIndex))
              (set redIndex (- (band (+ (+ redIndex self.delta) 0x80000000) 0xFFFFFFFF) 0x80000000))))
          (set greenIndex (- (band (+ (+ greenIndex self.delta) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (set blueIndex (- (band (+ (+ blueIndex self.delta) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (do
    (var redIndex (java_idiv self.MAX_pColorsView 2))
    (while (< redIndex self.MAX_pColorsView)
      (do
        (var greenIndex 0)
        (while (< greenIndex (java_idiv self.MAX_pColorsView 2))
          (do
            (var blueIndex 0)
            (while (< blueIndex (java_idiv self.MAX_pColorsView 2))
              (node:appendChild (self:getColorNode document redIndex greenIndex blueIndex))
              (set blueIndex (- (band (+ (+ blueIndex self.delta) 0x80000000) 0xFFFFFFFF) 0x80000000))))
          (set greenIndex (- (band (+ (+ greenIndex self.delta) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (set redIndex (- (band (+ (+ redIndex self.delta) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (do
    (var greenIndex (java_idiv self.MAX_pColorsView 2))
    (while (< greenIndex self.MAX_pColorsView)
      (do
        (var redIndex 0)
        (while (< redIndex (java_idiv self.MAX_pColorsView 2))
          (do
            (var blueIndex 0)
            (while (< blueIndex (java_idiv self.MAX_pColorsView 2))
              (node:appendChild (self:getColorNode document redIndex greenIndex blueIndex))
              (set blueIndex (- (band (+ (+ blueIndex self.delta) 0x80000000) 0xFFFFFFFF) 0x80000000))))
          (set redIndex (- (band (+ (+ redIndex self.delta) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (set greenIndex (- (band (+ (+ greenIndex self.delta) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (do
    (var greenIndex 0)
    (while (< greenIndex self.MAX_pColorsView)
      (do
        (var redIndex 0)
        (while (< redIndex self.MAX_pColorsView)
          (do
            (var blueIndex 0)
            (while (< blueIndex self.MAX_pColorsView)
              (node:appendChild (self:getColorNode document redIndex greenIndex blueIndex))
              (set blueIndex (- (band (+ (+ blueIndex (* 2 self.delta)) 0x80000000) 0xFFFFFFFF) 0x80000000))))
          (set redIndex (- (band (+ (+ redIndex (* 2 self.delta)) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (set greenIndex (- (band (+ (+ greenIndex (* 2 self.delta)) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  node)
ColorsView

