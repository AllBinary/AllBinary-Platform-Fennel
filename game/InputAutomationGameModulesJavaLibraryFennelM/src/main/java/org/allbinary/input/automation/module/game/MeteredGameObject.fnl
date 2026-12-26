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
;; package org.allbinary.input.automation.module.game
(var MeteredGameObject {})
(tset package.loaded "org.allbinary.input.automation.module.game.MeteredGameObject" MeteredGameObject)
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
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var MeteredGameObjectInterface (require "org.allbinary.input.automation.module.game.MeteredGameObjectInterface"))
(var GraphicsAnalysisUtil (java_lazy "org.allbinary.input.automation.module.game.GraphicsAnalysisUtil"))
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
(set MeteredGameObject.__index MeteredGameObject)
(set MeteredGameObject.className "MeteredGameObject")
(set MeteredGameObject.javaClassName "org.allbinary.input.automation.module.game.MeteredGameObject")
(set MeteredGameObject.java_implements " MeteredGameObjectInterface ")
(do
  (set MeteredGameObject.java_interfaces (fn []
      [MeteredGameObjectInterface])))
(fn MeteredGameObject._init_fields [self]
  (if (= self.ratios_pMeteredGameObject nil)
    (do
      (set self.ratios_pMeteredGameObject nil)))
  (set self.good_pMeteredGameObject false)
  (set self.dropping_pMeteredGameObject false)
  (if (= self.minX_pMeteredGameObject nil)
    (do
      (set self.minX_pMeteredGameObject nil)))
  (if (= self.maxX_pMeteredGameObject nil)
    (do
      (set self.maxX_pMeteredGameObject nil)))
  (if (= self.y_pMeteredGameObject nil)
    (do
      (set self.y_pMeteredGameObject nil)))
  (if (= self.size_f_pMeteredGameObject nil)
    (do
      (set self.size_f_pMeteredGameObject nil)))
  (set self.RATIOS_LABEL_pMeteredGameObject "Ratios: ")
  (set self.IS_GOOD_LABEL_pMeteredGameObject "isGood: ")
  (set self.IS_DROPPPING_LABEL_pMeteredGameObject "isDropping: "))
(fn MeteredGameObject._jinit [self bufferedImage minX maxX y]
  (MeteredGameObject._init_fields self)
  (self:setRatios (java_new_array nil (or bufferedImage.n (length bufferedImage))))
  (self:setMinX minX)
  (self:setMaxX maxX)
  (self:setY y)
  (self:setSize (- (band (+ (- maxX minX) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (for [index 0 (- (or bufferedImage.n (length bufferedImage)) 1)]
    (var nominator (GraphicsAnalysisUtil.getNominator (. bufferedImage (+ index 1)) (self:getMinX) (self:getMaxX) (self:getY)))
    (do
      (var (java_a java_i) (values (self:getRatios) index))
      (tset java_a (+ java_i 1) (/ nominator (+ (self:getSize) 0.0)))))
  (if (> (+ (. (self:getRatios) (+ (- (or bufferedImage.n (length bufferedImage)) 1) 1)) 0.0) 0.93)
    (do
      (self:setGood true))
    (do
      (self:setGood false)))
  (if (< (+ (. (self:getRatios) (+ (- (or bufferedImage.n (length bufferedImage)) 1) 1)) 0.0) (+ (. (self:getRatios) 1) 0.0))
    (do
      (self:setDropping true))
    (do
      (self:setDropping false)))
  self)
(fn MeteredGameObject.new [...]
  (var self (setmetatable {} MeteredGameObject))
  (MeteredGameObject._jinit self ...)
  self)
(fn MeteredGameObject.isGood [self]
  self.good_pMeteredGameObject)
(fn MeteredGameObject.setGood [self good]
  (set self.good_pMeteredGameObject good))
(fn MeteredGameObject.isDropping [self]
  self.dropping_pMeteredGameObject)
(fn MeteredGameObject.setDropping [self dropping]
  (set self.dropping_pMeteredGameObject dropping))
(fn MeteredGameObject.getRatios [self]
  self.ratios_pMeteredGameObject)
(fn MeteredGameObject.toString [self]
  (var stringBuffer (StringMaker.new))
  (var commonSeps (CommonSeps.getInstance))
  (stringBuffer:append commonSeps.NEW_LINE)
  (stringBuffer:append self.RATIOS_LABEL_pMeteredGameObject)
  (for [index 0 (- (or (. (self:getRatios) "n") (length (self:getRatios))) 1)]
    (stringBuffer:append ((. (require "allbinary_java") "to_string") (. (self:getRatios) (+ index 1))))
    (if (< index (- (or (. (self:getRatios) "n") (length (self:getRatios))) 1))
      (do
        (stringBuffer:append commonSeps.COMMA_SEP))))
  (stringBuffer:append commonSeps.NEW_LINE)
  (stringBuffer:append self.IS_GOOD_LABEL_pMeteredGameObject)
  (stringBuffer:appendboolean (self:isGood))
  (stringBuffer:append commonSeps.NEW_LINE)
  (stringBuffer:append self.IS_DROPPPING_LABEL_pMeteredGameObject)
  (stringBuffer:appendboolean (self:isDropping))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set MeteredGameObject.__tostring (fn [self]
      (self:toString))))
(fn MeteredGameObject.setRatios [self ratios]
  (set self.ratios_pMeteredGameObject ratios))
(fn MeteredGameObject.getMinX [self]
  self.minX_pMeteredGameObject)
(fn MeteredGameObject.setMinX [self minX]
  (set self.minX_pMeteredGameObject minX))
(fn MeteredGameObject.getMaxX [self]
  self.maxX_pMeteredGameObject)
(fn MeteredGameObject.setMaxX [self maxX]
  (set self.maxX_pMeteredGameObject maxX))
(fn MeteredGameObject.getY [self]
  self.y_pMeteredGameObject)
(fn MeteredGameObject.setY [self y]
  (set self.y_pMeteredGameObject y))
(fn MeteredGameObject.getSize [self]
  self.size_f_pMeteredGameObject)
(fn MeteredGameObject.setSize [self size]
  (set self.size_f_pMeteredGameObject size))
MeteredGameObject

