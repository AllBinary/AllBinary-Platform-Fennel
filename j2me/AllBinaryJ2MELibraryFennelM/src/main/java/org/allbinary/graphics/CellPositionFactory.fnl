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
;; package org.allbinary.graphics
(var CellPositionFactory {})
(tset package.loaded "org.allbinary.graphics.CellPositionFactory" CellPositionFactory)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var CellPosition (java_lazy "org.allbinary.graphics.CellPosition"))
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
(set CellPositionFactory.__index CellPositionFactory)
(set CellPositionFactory.className "CellPositionFactory")
(set CellPositionFactory.javaClassName "org.allbinary.graphics.CellPositionFactory")
(fn CellPositionFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.NONE (CellPosition.new (- 1) (- 1) (- 1) (- 1)))
  (set self.cellPositionArray (java_new_array nil 0 0))
  (if (= self.columns nil)
    (do
      (set self.columns 0)))
  (if (= self.rows nil)
    (do
      (set self.rows 0))))
(fn CellPositionFactory.getInstance []
  CellPositionFactory.SINGLETON)
(fn CellPositionFactory._jinit [self]
  (CellPositionFactory._init_fields self)
  self)
(fn CellPositionFactory.new [...]
  (var self (setmetatable {} CellPositionFactory))
  (CellPositionFactory._jinit self ...)
  self)
(fn CellPositionFactory.init [self columns rows]
  (var commonStrings (CommonStrings.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Init: columns: ")
  (stringBuffer:appendint columns)
  (stringBuffer:append " rows: ")
  (stringBuffer:appendint rows)
  (self.logUtil:putF (tostring stringBuffer) self commonStrings.INIT)
  (set self.cellPositionArray (java_new_array nil columns rows))
  (set self.columns columns)
  (set self.rows rows)
  (for [column 0 (- columns 1)]
    (for [row 0 (- rows 1)]
      (self:createInstance column row))))
(fn CellPositionFactory.getInstanceColRow [self i_column i_row]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (. (. self.cellPositionArray (+ i_column 1)) (+ i_row 1)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put (tostring (: (: (: (: (: (: (: (: (StringMaker.new) "append" "columns: ") "appendint" (self:getColumns)) "append" " rows: ") "appendint" (self:getRows)) "append" " col: ") "appendint" i_column) "append" " row: ") "appendint" i_row)) self commonStrings.GET_INSTANCE e)
      self.NONE)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn CellPositionFactory.createInstance [self i_column i_row]
  (var cellPositionCanBeNull (. (. self.cellPositionArray (+ i_column 1)) (+ i_row 1)))
  (if (rawequal cellPositionCanBeNull nil)
    (do
      (set cellPositionCanBeNull (CellPosition.new i_column i_row self.columns self.rows))
      (tset (. self.cellPositionArray (+ i_column 1)) (+ i_row 1) cellPositionCanBeNull)))
  cellPositionCanBeNull)
(fn CellPositionFactory.getColumns [self]
  self.columns)
(fn CellPositionFactory.getRows [self]
  self.rows)
(set CellPositionFactory.SINGLETON (CellPositionFactory.new))
CellPositionFactory

