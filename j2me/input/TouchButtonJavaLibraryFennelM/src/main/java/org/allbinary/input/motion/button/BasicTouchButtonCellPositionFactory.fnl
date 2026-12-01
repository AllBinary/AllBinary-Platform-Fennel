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
(var BasicTouchButtonCellPositionFactory {})
(tset package.loaded "org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory" BasicTouchButtonCellPositionFactory)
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
(var CellPosition (java_lazy "org.allbinary.graphics.CellPosition"))
(var CellPositionFactory (java_lazy "org.allbinary.graphics.CellPositionFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var TouchButtonLocationHelper (java_lazy "org.allbinary.input.motion.button.TouchButtonLocationHelper"))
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
(set BasicTouchButtonCellPositionFactory.__index BasicTouchButtonCellPositionFactory)
(set BasicTouchButtonCellPositionFactory.className "BasicTouchButtonCellPositionFactory")
(set BasicTouchButtonCellPositionFactory.javaClassName "org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory")
(fn BasicTouchButtonCellPositionFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.TOP_RIGHT nil)
    (do
      (set self.TOP_RIGHT nil)))
  (if (= self.TOP_LEFT nil)
    (do
      (set self.TOP_LEFT nil)))
  (if (= self.SECOND_FROM_TOP_LEFT nil)
    (do
      (set self.SECOND_FROM_TOP_LEFT nil)))
  (if (= self.SECOND_FROM_TOP_RIGHT nil)
    (do
      (set self.SECOND_FROM_TOP_RIGHT nil)))
  (if (= self.TOP_SECOND_FROM_LEFT nil)
    (do
      (set self.TOP_SECOND_FROM_LEFT nil)))
  (if (= self.TOP_SECOND_FROM_RIGHT nil)
    (do
      (set self.TOP_SECOND_FROM_RIGHT nil)))
  (if (= self.BOTTOM_RIGHT nil)
    (do
      (set self.BOTTOM_RIGHT nil)))
  (if (= self.BOTTOM_SECOND_FROM_RIGHT nil)
    (do
      (set self.BOTTOM_SECOND_FROM_RIGHT nil)))
  (if (= self.SECOND_FROM_BOTTOM_RIGHT nil)
    (do
      (set self.SECOND_FROM_BOTTOM_RIGHT nil)))
  (if (= self.THIRD_FROM_BOTTOM_RIGHT nil)
    (do
      (set self.THIRD_FROM_BOTTOM_RIGHT nil)))
  (if (= self.FOURTH_FROM_BOTTOM_RIGHT nil)
    (do
      (set self.FOURTH_FROM_BOTTOM_RIGHT nil)))
  (if (= self.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT nil)
    (do
      (set self.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT nil)))
  (if (= self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT nil)
    (do
      (set self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT nil)))
  (if (= self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT nil)
    (do
      (set self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT nil)))
  (if (= self.BOTTOM_THIRD_FROM_RIGHT nil)
    (do
      (set self.BOTTOM_THIRD_FROM_RIGHT nil)))
  (if (= self.BOTTOM_FOURTH_FROM_RIGHT nil)
    (do
      (set self.BOTTOM_FOURTH_FROM_RIGHT nil)))
  (if (= self.BOTTOM_SECOND_FROM_LEFT nil)
    (do
      (set self.BOTTOM_SECOND_FROM_LEFT nil)))
  (if (= self.SECOND_FROM_BOTTOM_LEFT nil)
    (do
      (set self.SECOND_FROM_BOTTOM_LEFT nil)))
  (if (= self.THIRD_FROM_BOTTOM_LEFT nil)
    (do
      (set self.THIRD_FROM_BOTTOM_LEFT nil)))
  (if (= self.BOTTOM_LEFT nil)
    (do
      (set self.BOTTOM_LEFT nil)))
  (if (= self.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT nil)
    (do
      (set self.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT nil))))
(fn BasicTouchButtonCellPositionFactory._jinit [self]
  (BasicTouchButtonCellPositionFactory._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (var touchButtonLocationHelper (TouchButtonLocationHelper.new))
  (var cellPositionFactory (CellPositionFactory.getInstance))
  (cellPositionFactory:init (touchButtonLocationHelper:getTotalColumns) (touchButtonLocationHelper:getTotalRows))
  (set self.TOP_LEFT (cellPositionFactory:getInstanceColRow 0 0))
  (set self.TOP_RIGHT (cellPositionFactory:getInstanceColRow (- (touchButtonLocationHelper:getTotalColumns) 1) 0))
  (set self.BOTTOM_LEFT (cellPositionFactory:getInstanceColRow 0 (- (touchButtonLocationHelper:getTotalRows) 1)))
  (set self.BOTTOM_RIGHT (cellPositionFactory:getInstanceColRow (- (touchButtonLocationHelper:getTotalColumns) 1) (- (touchButtonLocationHelper:getTotalRows) 1)))
  (set self.BOTTOM_SECOND_FROM_RIGHT (cellPositionFactory:getInstanceColRow (- (touchButtonLocationHelper:getTotalColumns) 2) (- (touchButtonLocationHelper:getTotalRows) 1)))
  (set self.SECOND_FROM_BOTTOM_RIGHT (cellPositionFactory:getInstanceColRow (- (touchButtonLocationHelper:getTotalColumns) 1) (- (touchButtonLocationHelper:getTotalRows) 2)))
  (set self.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT (cellPositionFactory:getInstanceColRow (- (touchButtonLocationHelper:getTotalColumns) 2) (- (touchButtonLocationHelper:getTotalRows) 2)))
  (set self.BOTTOM_SECOND_FROM_LEFT (cellPositionFactory:getInstanceColRow 1 (- (touchButtonLocationHelper:getTotalRows) 1)))
  (set self.SECOND_FROM_BOTTOM_LEFT (cellPositionFactory:getInstanceColRow 0 (- (touchButtonLocationHelper:getTotalRows) 2)))
  (set self.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT (cellPositionFactory:getInstanceColRow 1 (- (touchButtonLocationHelper:getTotalRows) 2)))
  (if (> (touchButtonLocationHelper:getTotalRows) 2)
    (do
      (set self.SECOND_FROM_TOP_LEFT (cellPositionFactory:getInstanceColRow 0 1))
      (set self.SECOND_FROM_TOP_RIGHT (cellPositionFactory:getInstanceColRow (- (touchButtonLocationHelper:getTotalColumns) 1) 1)))
    (do
      (set self.SECOND_FROM_TOP_LEFT cellPositionFactory.NONE)
      (set self.SECOND_FROM_TOP_RIGHT cellPositionFactory.NONE)))
  (if (>= (touchButtonLocationHelper:getTotalRows) 4)
    (do
      (set self.THIRD_FROM_BOTTOM_RIGHT (cellPositionFactory:getInstanceColRow (- (touchButtonLocationHelper:getTotalColumns) 1) (- (touchButtonLocationHelper:getTotalRows) 3)))
      (set self.FOURTH_FROM_BOTTOM_RIGHT (cellPositionFactory:getInstanceColRow (- (touchButtonLocationHelper:getTotalColumns) 1) (- (touchButtonLocationHelper:getTotalRows) 4)))
      (set self.THIRD_FROM_BOTTOM_LEFT (cellPositionFactory:getInstanceColRow 0 (- (touchButtonLocationHelper:getTotalRows) 3))))
    (do
      (set self.THIRD_FROM_BOTTOM_RIGHT cellPositionFactory.NONE)
      (set self.FOURTH_FROM_BOTTOM_RIGHT cellPositionFactory.NONE)
      (set self.THIRD_FROM_BOTTOM_LEFT cellPositionFactory.NONE)))
  (if (>= (touchButtonLocationHelper:getTotalColumns) 4)
    (do
      (set self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT (cellPositionFactory:getInstanceColRow (- (touchButtonLocationHelper:getTotalColumns) 3) (- (touchButtonLocationHelper:getTotalRows) 2)))
      (set self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT (cellPositionFactory:getInstanceColRow (- (touchButtonLocationHelper:getTotalColumns) 4) (- (touchButtonLocationHelper:getTotalRows) 2)))
      (set self.BOTTOM_THIRD_FROM_RIGHT (cellPositionFactory:getInstanceColRow (- (touchButtonLocationHelper:getTotalColumns) 3) (- (touchButtonLocationHelper:getTotalRows) 1)))
      (set self.BOTTOM_FOURTH_FROM_RIGHT (cellPositionFactory:getInstanceColRow (- (touchButtonLocationHelper:getTotalColumns) 4) (- (touchButtonLocationHelper:getTotalRows) 1)))
      (set self.TOP_SECOND_FROM_LEFT (cellPositionFactory:getInstanceColRow 1 0))
      (set self.TOP_SECOND_FROM_RIGHT (cellPositionFactory:getInstanceColRow (- (touchButtonLocationHelper:getTotalColumns) 2) 0)))
    (do
      (set self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT cellPositionFactory.NONE)
      (set self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT cellPositionFactory.NONE)
      (set self.BOTTOM_THIRD_FROM_RIGHT cellPositionFactory.NONE)
      (set self.BOTTOM_FOURTH_FROM_RIGHT cellPositionFactory.NONE)
      (set self.TOP_SECOND_FROM_LEFT cellPositionFactory.NONE)
      (set self.TOP_SECOND_FROM_RIGHT cellPositionFactory.NONE)))
  self)
(fn BasicTouchButtonCellPositionFactory.new [...]
  (var self (setmetatable {} BasicTouchButtonCellPositionFactory))
  (BasicTouchButtonCellPositionFactory._jinit self ...)
  self)
BasicTouchButtonCellPositionFactory

