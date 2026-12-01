;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form.item
(var ABCustomItem {})
(tset package.loaded "org.allbinary.graphics.form.item.ABCustomItem" ABCustomItem)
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
(var Screen (java_lazy "javax.microedition.lcdui.Screen"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set ABCustomItem.__index ABCustomItem)
(set ABCustomItem.className "ABCustomItem")
(set ABCustomItem.javaClassName "org.allbinary.graphics.form.item.ABCustomItem")
(fn ABCustomItem.getNullInstance []
  (if (rawequal ABCustomItem.NULL_CUSTOM_ITEM (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set ABCustomItem.NULL_CUSTOM_ITEM (ABCustomItem.new (. (StringUtil.getInstance) "EMPTY_STRING") (. (BasicColorFactory.getInstance) "BLACK") (. (BasicColorFactory.getInstance) "WHITE")))))
  ABCustomItem.NULL_CUSTOM_ITEM)
(fn ABCustomItem._jinit [self label backgroundBasicColor foregroundBasicColor]
  self)
(fn ABCustomItem.new [...]
  (var self (setmetatable {} ABCustomItem))
  (ABCustomItem._jinit self ...)
  self)
(fn ABCustomItem.setOwner [self owner] nil)
(fn ABCustomItem.paintXY [self graphics x y] nil)
(fn ABCustomItem.paintUnselected [self graphics x y] nil)
(fn ABCustomItem.isFocusable [self]
  false)
(fn ABCustomItem.getLabel [self]
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(fn ABCustomItem.setLabel [self label] nil)
(fn ABCustomItem.getHeight [self]
  0)
(fn ABCustomItem.setHeight [self height] nil)
(fn ABCustomItem.getValue [self]
  0.0)
(fn ABCustomItem.setValue [self value] nil)
(fn ABCustomItem.getMinimumWidth [self]
  0)
(fn ABCustomItem.getMinimumHeight [self]
  0)
(fn ABCustomItem.preMeasurement [self graphics] nil)
(set ABCustomItem.NULL_CUSTOM_ITEM (. (NullUtil.getInstance) "NULL_OBJECT"))
ABCustomItem

