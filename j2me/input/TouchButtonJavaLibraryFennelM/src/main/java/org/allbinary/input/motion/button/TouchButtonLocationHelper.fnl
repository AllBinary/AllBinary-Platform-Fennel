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
(var TouchButtonLocationHelper {})
(tset package.loaded "org.allbinary.input.motion.button.TouchButtonLocationHelper" TouchButtonLocationHelper)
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
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonButtons (java_lazy "org.allbinary.input.motion.button.CommonButtons"))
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
(set TouchButtonLocationHelper.__index TouchButtonLocationHelper)
(set TouchButtonLocationHelper.className "TouchButtonLocationHelper")
(set TouchButtonLocationHelper.javaClassName "org.allbinary.input.motion.button.TouchButtonLocationHelper")
(fn TouchButtonLocationHelper._init_fields [self]
  (if (= self.totalColumns nil)
    (do
      (set self.totalColumns 0)))
  (if (= self.totalRows nil)
    (do
      (set self.totalRows 0)))
  (if (= self.columnsRemainder nil)
    (do
      (set self.columnsRemainder 0)))
  (if (= self.rowsRemainder nil)
    (do
      (set self.rowsRemainder 0)))
  (if (= self.columnsRemainderHalf nil)
    (do
      (set self.columnsRemainderHalf 0)))
  (if (= self.rowsRemainderHalf nil)
    (do
      (set self.rowsRemainderHalf 0))))
(fn TouchButtonLocationHelper._jinit [self]
  (TouchButtonLocationHelper._init_fields self)
  (var buttonSize (. (CommonButtons.getInstance) "STANDARD_BUTTON_SIZE"))
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (set self.totalColumns (math.floor (+ (/ (+ (displayInfo:getLastWidth) 0.0) (+ buttonSize 0.0)) 0.5)))
  (set self.totalRows (math.floor (+ (/ (+ (displayInfo:getLastHeight) 0.0) (+ buttonSize 0.0)) 0.5)))
  (set self.columnsRemainder (% (displayInfo:getLastWidth) buttonSize))
  (set self.columnsRemainderHalf (// self.columnsRemainder (lshift 1 1)))
  (set self.rowsRemainder (% (displayInfo:getLastHeight) buttonSize))
  (set self.rowsRemainderHalf (// self.rowsRemainder (lshift 1 1)))
  self)
(fn TouchButtonLocationHelper.new [...]
  (var self (setmetatable {} TouchButtonLocationHelper))
  (TouchButtonLocationHelper._jinit self ...)
  self)
(fn TouchButtonLocationHelper.getTotalColumns [self]
  self.totalColumns)
(fn TouchButtonLocationHelper.getTotalRows [self]
  self.totalRows)
(fn TouchButtonLocationHelper.getColumnsRemainder [self]
  self.columnsRemainder)
(fn TouchButtonLocationHelper.getRowsRemainder [self]
  self.rowsRemainder)
(fn TouchButtonLocationHelper.getColumnsRemainderHalf [self]
  self.columnsRemainderHalf)
(fn TouchButtonLocationHelper.getRowsRemainderHalf [self]
  self.rowsRemainderHalf)
(fn TouchButtonLocationHelper.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "totalColumns: ")
  (stringBuffer:appendint self.totalColumns)
  (stringBuffer:append " totalRows: ")
  (stringBuffer:appendint self.totalRows)
  (stringBuffer:append " columnsRemainder: ")
  (stringBuffer:appendint self.columnsRemainder)
  (stringBuffer:append " rowsRemainder: ")
  (stringBuffer:appendint self.rowsRemainder)
  (stringBuffer:append " columnsRemainderHalf: ")
  (stringBuffer:appendint self.columnsRemainderHalf)
  (stringBuffer:append " rowsRemainderHalf: ")
  (stringBuffer:appendint self.rowsRemainderHalf)
  (tostring stringBuffer))
(do
  (set TouchButtonLocationHelper.__tostring (fn [self]
      (self:toString))))
TouchButtonLocationHelper

