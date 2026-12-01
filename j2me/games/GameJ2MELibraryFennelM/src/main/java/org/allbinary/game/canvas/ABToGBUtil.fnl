;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.game.canvas
(var ABToGBUtil {})
(tset package.loaded "org.allbinary.game.canvas.ABToGBUtil" ABToGBUtil)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var NullCanvas (java_lazy "javax.microedition.lcdui.NullCanvas"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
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
(set ABToGBUtil.__index ABToGBUtil)
(set ABToGBUtil.className "ABToGBUtil")
(set ABToGBUtil.javaClassName "org.allbinary.game.canvas.ABToGBUtil")
(fn ABToGBUtil._init_fields [self]
  (set self.abCanvas NullCanvas.NULL_CANVAS)
  (set self.allBinaryGameLayerManager (AllBinaryGameLayerManager.getNullInstance)))
(fn ABToGBUtil._jinit [self]
  (ABToGBUtil._init_fields self)
  self)
(fn ABToGBUtil.new []
  (ABToGBUtil._jinit (setmetatable {} ABToGBUtil)))
(fn ABToGBUtil.getInstance []
  ABToGBUtil.instance_f)
(set ABToGBUtil.instance_f (ABToGBUtil.new))
ABToGBUtil

