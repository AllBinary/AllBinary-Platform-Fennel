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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GraphicsAnalysisUtil {})
(tset package.loaded "org.allbinary.input.automation.module.game.GraphicsAnalysisUtil" GraphicsAnalysisUtil)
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
(var Color (java_lazy "java.awt.Color"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var ColorCacheFactory (java_lazy "org.allbinary.graphics.color.ColorCacheFactory"))
(var ColorCacheable (java_lazy "org.allbinary.graphics.color.ColorCacheable"))
(var AutomaticCacheInterface (java_lazy "org.allbinary.logic.util.cache.AutomaticCacheInterface"))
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
(set GraphicsAnalysisUtil.__index GraphicsAnalysisUtil)
(set GraphicsAnalysisUtil.className "GraphicsAnalysisUtil")
(set GraphicsAnalysisUtil.javaClassName "org.allbinary.input.automation.module.game.GraphicsAnalysisUtil")
(fn GraphicsAnalysisUtil._jinit [self]
  self)
(fn GraphicsAnalysisUtil.new [...]
  (var self (setmetatable {} GraphicsAnalysisUtil))
  (GraphicsAnalysisUtil._jinit self ...)
  self)
(fn GraphicsAnalysisUtil.getNominator [bufferedImage min_x max_x y]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
  (for [index ((. (require "allbinary_java") "number_value") max_x "intValue") (+ ((. (require "allbinary_java") "number_value") min_x "intValue") 1) (- 1) &until jf_ret_10]
    (var colorInteger (tostring (bufferedImage:getRGB index ((. (require "allbinary_java") "number_value") y "intValue"))))
    (var automaticCacheInterface (ColorCacheFactory.getInstance))
    (var colorCacheable (automaticCacheInterface:get colorInteger))
    (var color (colorCacheable:getColor))
    (if (and (and (< (color:getRed) GraphicsAnalysisUtil.MAX) (< (color:getGreen) GraphicsAnalysisUtil.MAX)) (< (color:getBlue) GraphicsAnalysisUtil.MAX))
      nil
      (do
        (set jf_ret_10 true) (set jf_val_10 (- index ((. (require "allbinary_java") "number_value") min_x "intValue"))))))
  (if jf_ret_10 jf_val_10
    (do
    0.0)))
(set GraphicsAnalysisUtil.MAX 122)
GraphicsAnalysisUtil

