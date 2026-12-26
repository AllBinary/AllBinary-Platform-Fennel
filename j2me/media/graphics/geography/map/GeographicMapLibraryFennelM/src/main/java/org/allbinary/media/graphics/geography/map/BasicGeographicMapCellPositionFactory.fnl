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
;; package org.allbinary.media.graphics.geography.map
(var BasicGeographicMapCellPositionFactory {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory" BasicGeographicMapCellPositionFactory)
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
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellPositionFactoryInitVisitorInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface"))
(var GeographicMapCellPositionFactoryInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface"))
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
(set BasicGeographicMapCellPositionFactory.__index BasicGeographicMapCellPositionFactory)
(set BasicGeographicMapCellPositionFactory.className "BasicGeographicMapCellPositionFactory")
(set BasicGeographicMapCellPositionFactory.javaClassName "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory")
(fn BasicGeographicMapCellPositionFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.geographicMapCellPositionArray nil)
    (do
      (set self.geographicMapCellPositionArray nil)))
  (if (= self.geographicMapInterface nil)
    (do
      (set self.geographicMapInterface nil)))
  (if (= self.geographicMapCellPositionFactoryInterface nil)
    (do
      (set self.geographicMapCellPositionFactoryInterface nil)))
  (if (= self.columns_pBasicGeographicMapCellPositionFactory nil)
    (do
      (set self.columns_pBasicGeographicMapCellPositionFactory 0)))
  (if (= self.rows_pBasicGeographicMapCellPositionFactory nil)
    (do
      (set self.rows_pBasicGeographicMapCellPositionFactory 0)))
  (if (= self.tiledLayer_pBasicGeographicMapCellPositionFactory nil)
    (do
      (set self.tiledLayer_pBasicGeographicMapCellPositionFactory nil))))
(fn BasicGeographicMapCellPositionFactory._jinit [self geographicMapInterface]
  (BasicGeographicMapCellPositionFactory._init_fields self)
  (set self.geographicMapInterface geographicMapInterface)
  (set self.geographicMapCellPositionFactoryInterface (self.geographicMapInterface:getGeographicMapCellPositionFactoryInterface))
  (set self.tiledLayer_pBasicGeographicMapCellPositionFactory (self.geographicMapInterface:getAllBinaryTiledLayer))
  (set self.columns_pBasicGeographicMapCellPositionFactory (self.tiledLayer_pBasicGeographicMapCellPositionFactory:getColumns))
  (set self.rows_pBasicGeographicMapCellPositionFactory (self.tiledLayer_pBasicGeographicMapCellPositionFactory:getRows))
  (set self.geographicMapCellPositionArray (java_new_array nil self.rows_pBasicGeographicMapCellPositionFactory self.columns_pBasicGeographicMapCellPositionFactory))
  (self:init)
  self)
(fn BasicGeographicMapCellPositionFactory.new [...]
  (var self (setmetatable {} BasicGeographicMapCellPositionFactory))
  (BasicGeographicMapCellPositionFactory._jinit self ...)
  self)
(fn BasicGeographicMapCellPositionFactory.init [self]
  (var tiledLayer self.tiledLayer_pBasicGeographicMapCellPositionFactory)
  (var columns (self:getColumns))
  (var rows (self:getRows))
  (var width (tiledLayer:getCellWidth))
  (var height (tiledLayer:getCellHeight))
  (for [column 0 (- columns 1)]
    (for [row 0 (- rows 1)]
      (self:createInstance column row width height))))
(fn BasicGeographicMapCellPositionFactory.visit [self geographicMapCelPositionFactoryInitVisitorInterface]
  (var tiledLayer self.tiledLayer_pBasicGeographicMapCellPositionFactory)
  (var columns (self:getColumns))
  (var rows (self:getRows))
  (var (try_ok try_error try_value) (pcall (fn []
      (var cellPosition nil)
      (for [column 0 (- columns 1)]
        (for [row 0 (- rows 1)]
          (set cellPosition (self:getAt column row))
          (geographicMapCelPositionFactoryInitVisitorInterface:visit tiledLayer cellPosition))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonSeps (CommonSeps.getInstance))
          (self.logUtil:put ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (StringMaker.new) "append" commonSeps.BRACKET_OPEN) "appendint" rows) "append" commonSeps.BRACKET_CLOSE) "append" commonSeps.BRACKET_OPEN) "appendint" columns) "append" commonSeps.BRACKET_CLOSE)) self "visit" e)
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn BasicGeographicMapCellPositionFactory.getAt [self i_column i_row]
  (. (. self.geographicMapCellPositionArray (+ i_row 1)) (+ i_column 1)))
(fn BasicGeographicMapCellPositionFactory.getInstance [self anotherMapGeographicMapCellPosition]
  (self:getAt (anotherMapGeographicMapCellPosition:getColumn) (anotherMapGeographicMapCellPosition:getRow)))
(fn BasicGeographicMapCellPositionFactory.createInstance [self i_column i_row width height]
  (var cellPositionCanBeNull (. (. self.geographicMapCellPositionArray (+ i_row 1)) (+ i_column 1)))
  (if (rawequal cellPositionCanBeNull nil)
    (do
      (set cellPositionCanBeNull (self.geographicMapCellPositionFactoryInterface:getInstance self.geographicMapInterface i_column i_row self.columns_pBasicGeographicMapCellPositionFactory self.rows_pBasicGeographicMapCellPositionFactory width height))
      (tset (. self.geographicMapCellPositionArray (+ i_row 1)) (+ i_column 1) cellPositionCanBeNull)))
  cellPositionCanBeNull)
(fn BasicGeographicMapCellPositionFactory.getColumns [self]
  self.columns_pBasicGeographicMapCellPositionFactory)
(fn BasicGeographicMapCellPositionFactory.getRows [self]
  self.rows_pBasicGeographicMapCellPositionFactory)
BasicGeographicMapCellPositionFactory

