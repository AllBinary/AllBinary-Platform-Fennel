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
;; package org.allbinary.graphics.form.item
(var CommandTextItemArrayFactory {})
(tset package.loaded "org.allbinary.graphics.form.item.CommandTextItemArrayFactory" CommandTextItemArrayFactory)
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
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var ImageItem (java_lazy "javax.microedition.lcdui.ImageItem"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var ScreenInfo (java_lazy "org.allbinary.graphics.form.ScreenInfo"))
(var VectorUtil (java_lazy "org.allbinary.logic.VectorUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Visitor (java_lazy "org.allbinary.logic.util.visitor.Visitor"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var CommandTextItem (java_lazy "org.allbinary.graphics.form.item.CommandTextItem"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set CommandTextItemArrayFactory.__index CommandTextItemArrayFactory)
(set CommandTextItemArrayFactory.className "CommandTextItemArrayFactory")
(set CommandTextItemArrayFactory.javaClassName "org.allbinary.graphics.form.item.CommandTextItemArrayFactory")
(fn CommandTextItemArrayFactory._init_fields [self]
  (set self.list_pCommandTextItemArrayFactory (BasicArrayListD.new))
  (if (= self.visitorInterface_pCommandTextItemArrayFactory nil)
    (do
      (set self.visitorInterface_pCommandTextItemArrayFactory nil))))
(fn CommandTextItemArrayFactory._jinit [self visitorInterface]
  (CommandTextItemArrayFactory._init_fields self)
  (set self.visitorInterface_pCommandTextItemArrayFactory visitorInterface)
  self)
(fn CommandTextItemArrayFactory.new [...]
  (var self (setmetatable {} CommandTextItemArrayFactory))
  (CommandTextItemArrayFactory._jinit self ...)
  self)
(fn CommandTextItemArrayFactory.getInstance [self vector backgroundBasicColor foregroundBasicColor]
  (var vectorUtil (VectorUtil.getInstance))
  (var size (vectorUtil:getSize vector))
  (self.list_pCommandTextItemArrayFactory:clear)
  (var textItem nil)
  (var priorityLimit 7)
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (var isLargeEnoughDisplayForBigMenu (or (and (displayInfo:isPortrait) (>= (displayInfo:getLastHeight) (. (ScreenInfo.getInstance) "MEDIUM_WIDTH"))) (and (not (pick-values 1 (displayInfo:isPortrait))) (>= (displayInfo:getLastWidth) (. (ScreenInfo.getInstance) "MEDIUM_WIDTH")))))
  (if (and (not isLargeEnoughDisplayForBigMenu) (> size 3))
    (do
      (set priorityLimit 3)))
  (var command nil)
  (for [index 0 (- size 1)]
    (set command (vectorUtil:elementAt vector index))
    (if (< (command:getPriority) priorityLimit)
      (do
        (var aBoolean (self.visitorInterface_pCommandTextItemArrayFactory:visit command))
        (if aBoolean
          (do
            (set textItem (CommandTextItem.new command ImageItem.LAYOUT_DEFAULT (. (StringUtil.getInstance) "EMPTY_STRING") backgroundBasicColor foregroundBasicColor))
            (self.list_pCommandTextItemArrayFactory:add textItem))))))
  (var textItemArray (java_new_array nil (self.list_pCommandTextItemArrayFactory:size)))
  (var size2 (or textItemArray.n (length textItemArray)))
  (for [index 0 (- size2 1)]
    (tset textItemArray (+ index 1) (. self.list_pCommandTextItemArrayFactory.objectArray (+ index 1))))
  textItemArray)
CommandTextItemArrayFactory

