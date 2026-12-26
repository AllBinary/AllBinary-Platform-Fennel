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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var CellPosition (java_lazy "org.allbinary.graphics.CellPosition"))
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
(set CellPositionFactory.__index CellPositionFactory)
(set CellPositionFactory.className "CellPositionFactory")
(set CellPositionFactory.javaClassName "org.allbinary.graphics.CellPositionFactory")
(fn CellPositionFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.NONE (CellPosition.new (- 1) (- 1) (- 1) (- 1)))
  (set self.cellPositionArray_pCellPositionFactory (java_new_array nil 0 0))
  (if (= self.columns_pCellPositionFactory nil)
    (do
      (set self.columns_pCellPositionFactory 0)))
  (if (= self.rows_pCellPositionFactory nil)
    (do
      (set self.rows_pCellPositionFactory 0))))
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
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self commonStrings.INIT)
  (set self.cellPositionArray_pCellPositionFactory (java_new_array nil columns rows))
  (set self.columns_pCellPositionFactory columns)
  (set self.rows_pCellPositionFactory rows)
  (for [column 0 (- columns 1)]
    (for [row 0 (- rows 1)]
      (self:createInstance column row))))
(fn CellPositionFactory.getInstanceColRow [self i_column i_row]
  (var jf_ret_26 false)
  (var jf_val_26 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (. (. self.cellPositionArray_pCellPositionFactory (+ i_column 1)) (+ i_row 1)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (: (: (StringMaker.new) "append" "columns: ") "appendint" (self:getColumns)) "append" " rows: ") "appendint" (self:getRows)) "append" " col: ") "appendint" i_column) "append" " row: ") "appendint" i_row)) self commonStrings.GET_INSTANCE e)
          (set jf_ret_26 true) (set jf_val_26 self.NONE)))))
  (if jf_ret_26 jf_val_26
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn CellPositionFactory.createInstance [self i_column i_row]
  (var cellPositionCanBeNull (. (. self.cellPositionArray_pCellPositionFactory (+ i_column 1)) (+ i_row 1)))
  (if (rawequal cellPositionCanBeNull nil)
    (do
      (set cellPositionCanBeNull (CellPosition.new i_column i_row self.columns_pCellPositionFactory self.rows_pCellPositionFactory))
      (tset (. self.cellPositionArray_pCellPositionFactory (+ i_column 1)) (+ i_row 1) cellPositionCanBeNull)))
  cellPositionCanBeNull)
(fn CellPositionFactory.getColumns [self]
  self.columns_pCellPositionFactory)
(fn CellPositionFactory.getRows [self]
  self.rows_pCellPositionFactory)
(set CellPositionFactory.SINGLETON (CellPositionFactory.new))
CellPositionFactory

