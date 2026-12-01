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
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set CommandTextItemArrayFactory.__index CommandTextItemArrayFactory)
(set CommandTextItemArrayFactory.className "CommandTextItemArrayFactory")
(set CommandTextItemArrayFactory.javaClassName "org.allbinary.graphics.form.item.CommandTextItemArrayFactory")
(fn CommandTextItemArrayFactory._init_fields [self]
  (tset self "list" (BasicArrayListD.new))
  (if (= self.visitorInterface nil)
    (do
      (set self.visitorInterface nil))))
(fn CommandTextItemArrayFactory._jinit [self visitorInterface]
  (CommandTextItemArrayFactory._init_fields self)
  (set self.visitorInterface visitorInterface)
  self)
(fn CommandTextItemArrayFactory.new [...]
  (var self (setmetatable {} CommandTextItemArrayFactory))
  (CommandTextItemArrayFactory._jinit self ...)
  self)
(fn CommandTextItemArrayFactory.getInstance [self vector backgroundBasicColor foregroundBasicColor]
  (var vectorUtil (VectorUtil.getInstance))
  (var size (vectorUtil:getSize vector))
  (: (. self "list") "clear")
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
        (var aBoolean (self.visitorInterface:visit command))
        (if aBoolean
          (do
            (set textItem (CommandTextItem.new command ImageItem.LAYOUT_DEFAULT (. (StringUtil.getInstance) "EMPTY_STRING") backgroundBasicColor foregroundBasicColor))
            (: (. self "list") "add" textItem))))))
  (var textItemArray (java_new_array nil (: (. self "list") "size")))
  (var size2 (or textItemArray.n (length textItemArray)))
  (for [index 0 (- size2 1)]
    (tset textItemArray (+ index 1) (. (. (. self "list") "objectArray") (+ index 1))))
  textItemArray)
CommandTextItemArrayFactory

