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
;; package org.allbinary.graphics.draw
(var KeyValueDrawCharArray {})
(tset package.loaded "org.allbinary.graphics.draw.KeyValueDrawCharArray" KeyValueDrawCharArray)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var CharArrayFactory (java_lazy "org.allbinary.logic.java.character.CharArrayFactory"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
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
(set KeyValueDrawCharArray.__index KeyValueDrawCharArray)
(set KeyValueDrawCharArray.className "KeyValueDrawCharArray")
(set KeyValueDrawCharArray.javaClassName "org.allbinary.graphics.draw.KeyValueDrawCharArray")
(set KeyValueDrawCharArray.java_implements " UpdateMyFontInterface ")
(do
  (set KeyValueDrawCharArray.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn KeyValueDrawCharArray._init_fields [self]
  (set self.myFontProcessor (UpdateMyFontProcessor.new self))
  (if (= self.LABEL nil)
    (do
      (set self.LABEL nil)))
  (if (= self.labelX nil)
    (do
      (set self.labelX 0)))
  (if (= self.valueX nil)
    (do
      (set self.valueX 0)))
  (set self.value (: (CharArrayFactory.getInstance) "getZeroCharArray"))
  (if (= self.len nil)
    (do
      (set self.len 0))))
(fn KeyValueDrawCharArray._jinit [self label x]
  (KeyValueDrawCharArray._init_fields self)
  (set self.LABEL label)
  (set self.labelX x)
  self)
(fn KeyValueDrawCharArray.new [...]
  (var self (setmetatable {} KeyValueDrawCharArray))
  (KeyValueDrawCharArray._jinit self ...)
  self)
(fn KeyValueDrawCharArray.updateMeasurement [self graphics]
  (var labelWidth (- (: (graphics:getFont) "stringWidth" self.LABEL) (length self.LABEL)))
  (set self.valueX (+ labelWidth self.labelX))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(fn KeyValueDrawCharArray.paint [self graphics y]
  (self.myFontProcessor:process graphics)
  (graphics:drawString self.LABEL self.labelX y 0)
  (graphics:drawChars self.value 0 self.len self.valueX y 0)
  (values))
(fn KeyValueDrawCharArray.update [self value len]
  (set self.value value)
  (set self.len len))
KeyValueDrawCharArray

