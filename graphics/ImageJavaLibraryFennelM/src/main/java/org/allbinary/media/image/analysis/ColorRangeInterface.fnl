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
;; package org.allbinary.media.image.analysis
(var ColorRangeInterface {})
(tset package.loaded "org.allbinary.media.image.analysis.ColorRangeInterface" ColorRangeInterface)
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
(set ColorRangeInterface.__index ColorRangeInterface)
(set ColorRangeInterface.className "ColorRangeInterface")
(set ColorRangeInterface.javaClassName "org.allbinary.media.image.analysis.ColorRangeInterface")
(fn ColorRangeInterface.getMinRed [self]
  (error "abstract method getMinRed")
  (values))
(fn ColorRangeInterface.setMinRed [self minRed]
  (error "abstract method setMinRed")
  (values))
(fn ColorRangeInterface.getMaxRed [self]
  (error "abstract method getMaxRed")
  (values))
(fn ColorRangeInterface.setMaxRed [self maxRed]
  (error "abstract method setMaxRed")
  (values))
(fn ColorRangeInterface.getMinGreen [self]
  (error "abstract method getMinGreen")
  (values))
(fn ColorRangeInterface.setMinGreen [self minGreen]
  (error "abstract method setMinGreen")
  (values))
(fn ColorRangeInterface.getMaxGreen [self]
  (error "abstract method getMaxGreen")
  (values))
(fn ColorRangeInterface.setMaxGreen [self maxGreen]
  (error "abstract method setMaxGreen")
  (values))
(fn ColorRangeInterface.getMinBlue [self]
  (error "abstract method getMinBlue")
  (values))
(fn ColorRangeInterface.setMinBlue [self minBlue]
  (error "abstract method setMinBlue")
  (values))
(fn ColorRangeInterface.getMaxBlue [self]
  (error "abstract method getMaxBlue")
  (values))
(fn ColorRangeInterface.setMaxBlue [self maxBlue]
  (error "abstract method setMaxBlue")
  (values))
(fn ColorRangeInterface.isInRange [self color]
  (error "abstract method isInRange")
  (values))
ColorRangeInterface

