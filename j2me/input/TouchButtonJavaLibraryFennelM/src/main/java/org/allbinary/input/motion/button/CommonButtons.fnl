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
;; package org.allbinary.input.motion.button
(var CommonButtons {})
(tset package.loaded "org.allbinary.input.motion.button.CommonButtons" CommonButtons)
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
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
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
(set CommonButtons.__index CommonButtons)
(set CommonButtons.className "CommonButtons")
(set CommonButtons.javaClassName "org.allbinary.input.motion.button.CommonButtons")
(fn CommonButtons._init_fields [self]
  (if (= self.STANDARD_BUTTON_SIZE nil)
    (do
      (set self.STANDARD_BUTTON_SIZE 0)))
  (if (= self.NORMAL_BUTTON nil)
    (do
      (set self.NORMAL_BUTTON nil)))
  (if (= self.LARGE_BUTTON nil)
    (do
      (set self.LARGE_BUTTON nil))))
(fn CommonButtons.getInstance []
  CommonButtons.instance_f)
(fn CommonButtons._jinit [self]
  (CommonButtons._init_fields self)
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (var commonButtonSize 128)
  (var jf_brk_11 false)
  (while (and (not jf_brk_11) (> commonButtonSize 64))
    (var totalColumns (/ (displayInfo:getLastWidth) commonButtonSize))
    (var totalRows (/ (displayInfo:getLastHeight) commonButtonSize))
    (var max totalColumns)
    (if (> totalRows max)
      (do
        (set max totalRows)))
    (if (> max 9)
      (do
        (set jf_brk_11 true)))
    (when (not jf_brk_11)
      (set commonButtonSize (// commonButtonSize (lshift 1 1)))))
  (set self.STANDARD_BUTTON_SIZE commonButtonSize)
  (set self.NORMAL_BUTTON (Rectangle.new (. (PointFactory.getInstance) "ZERO_ZERO") self.STANDARD_BUTTON_SIZE self.STANDARD_BUTTON_SIZE))
  (set self.LARGE_BUTTON (Rectangle.new (. (PointFactory.getInstance) "ZERO_ZERO") (- (band (+ (lshift self.STANDARD_BUTTON_SIZE (band 1 31)) 0x80000000) 0xffffffff) 0x80000000) (- (band (+ (lshift self.STANDARD_BUTTON_SIZE (band 1 31)) 0x80000000) 0xffffffff) 0x80000000)))
  self)
(fn CommonButtons.new [...]
  (var self (setmetatable {} CommonButtons))
  (CommonButtons._jinit self ...)
  self)
(set CommonButtons.instance_f (CommonButtons.new))
CommonButtons

