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
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var MeteredGameObjectInterface (require "org.allbinary.input.automation.module.game.MeteredGameObjectInterface"))
(var GraphicsAnalysisUtil (java_lazy "org.allbinary.input.automation.module.game.GraphicsAnalysisUtil"))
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
(set MeteredGameObject.__index MeteredGameObject)
(set MeteredGameObject.className "MeteredGameObject")
(set MeteredGameObject.javaClassName "org.allbinary.input.automation.module.game.MeteredGameObject")
(set MeteredGameObject.java_implements " MeteredGameObjectInterface ")
(do
  (set MeteredGameObject.java_interfaces (fn []
      [MeteredGameObjectInterface])))
(fn MeteredGameObject._init_fields [self]
  (if (= self.ratios nil)
    (do
      (set self.ratios nil)))
  (set self.good false)
  (set self.dropping false)
  (if (= self.minX nil)
    (do
      (set self.minX nil)))
  (if (= self.maxX nil)
    (do
      (set self.maxX nil)))
  (if (= self.y nil)
    (do
      (set self.y nil)))
  (if (= self.size_f nil)
    (do
      (set self.size_f nil)))
  (set self.RATIOS_LABEL "Ratios: ")
  (set self.IS_GOOD_LABEL "isGood: ")
  (set self.IS_DROPPPING_LABEL "isDropping: "))
(fn MeteredGameObject._jinit [self bufferedImage minX maxX y]
  (MeteredGameObject._init_fields self)
  (self:setRatios (java_new_array nil (or bufferedImage.n (length bufferedImage))))
  (self:setMinX minX)
  (self:setMaxX maxX)
  (self:setY y)
  (self:setSize (- maxX minX))
  (for [index 0 (- (or bufferedImage.n (length bufferedImage)) 1)]
    (var nominator (GraphicsAnalysisUtil.getNominator (. bufferedImage (+ index 1)) (self:getMinX) (self:getMaxX) (self:getY)))
    (tset (self:getRatios) (+ index 1) (/ nominator (self:getSize))))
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
  self.good)
(fn MeteredGameObject.setGood [self good]
  (set self.good good))
(fn MeteredGameObject.isDropping [self]
  self.dropping)
(fn MeteredGameObject.setDropping [self dropping]
  (set self.dropping dropping))
(fn MeteredGameObject.getRatios [self]
  self.ratios)
(fn MeteredGameObject.toString [self]
  (var stringBuffer (StringMaker.new))
  (var commonSeps (CommonSeps.getInstance))
  (stringBuffer:append commonSeps.NEW_LINE)
  (stringBuffer:append self.RATIOS_LABEL)
  (for [index 0 (- (or (. (self:getRatios) "n") (length (self:getRatios))) 1)]
    (stringBuffer:append (tostring (. (self:getRatios) (+ index 1))))
    (if (< index (- (or (. (self:getRatios) "n") (length (self:getRatios))) 1))
      (do
        (stringBuffer:append commonSeps.COMMA_SEP))))
  (stringBuffer:append commonSeps.NEW_LINE)
  (stringBuffer:append self.IS_GOOD_LABEL)
  (stringBuffer:appendboolean (self:isGood))
  (stringBuffer:append commonSeps.NEW_LINE)
  (stringBuffer:append self.IS_DROPPPING_LABEL)
  (stringBuffer:appendboolean (self:isDropping))
  (tostring stringBuffer))
(do
  (set MeteredGameObject.__tostring (fn [self]
      (self:toString))))
(fn MeteredGameObject.setRatios [self ratios]
  (set self.ratios ratios))
(fn MeteredGameObject.getMinX [self]
  self.minX)
(fn MeteredGameObject.setMinX [self minX]
  (set self.minX minX))
(fn MeteredGameObject.getMaxX [self]
  self.maxX)
(fn MeteredGameObject.setMaxX [self maxX]
  (set self.maxX maxX))
(fn MeteredGameObject.getY [self]
  self.y)
(fn MeteredGameObject.setY [self y]
  (set self.y y))
(fn MeteredGameObject.getSize [self]
  self.size_f)
(fn MeteredGameObject.setSize [self size]
  (set self.size_f size))
MeteredGameObject

