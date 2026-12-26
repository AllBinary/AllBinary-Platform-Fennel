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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var CharArrayFactory (java_lazy "org.allbinary.logic.java.character.CharArrayFactory"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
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
(set KeyValueDrawCharArray.__index KeyValueDrawCharArray)
(set KeyValueDrawCharArray.className "KeyValueDrawCharArray")
(set KeyValueDrawCharArray.javaClassName "org.allbinary.graphics.draw.KeyValueDrawCharArray")
(set KeyValueDrawCharArray.java_implements " UpdateMyFontInterface ")
(do
  (set KeyValueDrawCharArray.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn KeyValueDrawCharArray._init_fields [self]
  (set self.myFontProcessor_pKeyValueDrawCharArray (UpdateMyFontProcessor.new self))
  (if (= self.LABEL_pKeyValueDrawCharArray nil)
    (do
      (set self.LABEL_pKeyValueDrawCharArray nil)))
  (if (= self.labelX_pKeyValueDrawCharArray nil)
    (do
      (set self.labelX_pKeyValueDrawCharArray 0)))
  (if (= self.valueX_pKeyValueDrawCharArray nil)
    (do
      (set self.valueX_pKeyValueDrawCharArray 0)))
  (set self.value_pKeyValueDrawCharArray (: (CharArrayFactory.getInstance) "getZeroCharArray"))
  (if (= self.len_pKeyValueDrawCharArray nil)
    (do
      (set self.len_pKeyValueDrawCharArray 0))))
(fn KeyValueDrawCharArray._jinit [self label x]
  (KeyValueDrawCharArray._init_fields self)
  (set self.LABEL_pKeyValueDrawCharArray label)
  (set self.labelX_pKeyValueDrawCharArray x)
  self)
(fn KeyValueDrawCharArray.new [...]
  (var self (setmetatable {} KeyValueDrawCharArray))
  (KeyValueDrawCharArray._jinit self ...)
  self)
(fn KeyValueDrawCharArray.updateMeasurement [self graphics]
  (var labelWidth (- (band (+ (- (: (graphics:getFont) "stringWidth" self.LABEL_pKeyValueDrawCharArray) (length self.LABEL_pKeyValueDrawCharArray)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.valueX_pKeyValueDrawCharArray (- (band (+ (+ labelWidth self.labelX_pKeyValueDrawCharArray) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.myFontProcessor_pKeyValueDrawCharArray (MyFontProcessor.getInstance)))
(fn KeyValueDrawCharArray.paint [self graphics y]
  (self.myFontProcessor_pKeyValueDrawCharArray:process graphics)
  (graphics:drawString self.LABEL_pKeyValueDrawCharArray self.labelX_pKeyValueDrawCharArray y 0)
  (graphics:drawChars self.value_pKeyValueDrawCharArray 0 self.len_pKeyValueDrawCharArray self.valueX_pKeyValueDrawCharArray y 0)
  (values))
(fn KeyValueDrawCharArray.update [self value len]
  (set self.value_pKeyValueDrawCharArray value)
  (set self.len_pKeyValueDrawCharArray len))
KeyValueDrawCharArray

