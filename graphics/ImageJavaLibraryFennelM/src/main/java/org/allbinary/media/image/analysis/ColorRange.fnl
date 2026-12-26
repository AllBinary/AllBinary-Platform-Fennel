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
(var ColorRange {})
(tset package.loaded "org.allbinary.media.image.analysis.ColorRange" ColorRange)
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
(var Color (java_lazy "java.awt.Color"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var ColorRangeInterface (require "org.allbinary.media.image.analysis.ColorRangeInterface"))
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
(set ColorRange.__index ColorRange)
(set ColorRange.className "ColorRange")
(set ColorRange.javaClassName "org.allbinary.media.image.analysis.ColorRange")
(set ColorRange.java_implements " ColorRangeInterface ")
(do
  (set ColorRange.java_interfaces (fn []
      [ColorRangeInterface])))
(fn ColorRange._init_fields [self]
  (if (= self.minRed_pColorRange nil)
    (do
      (set self.minRed_pColorRange 0)))
  (if (= self.maxRed_pColorRange nil)
    (do
      (set self.maxRed_pColorRange 0)))
  (if (= self.minGreen_pColorRange nil)
    (do
      (set self.minGreen_pColorRange 0)))
  (if (= self.maxGreen_pColorRange nil)
    (do
      (set self.maxGreen_pColorRange 0)))
  (if (= self.minBlue_pColorRange nil)
    (do
      (set self.minBlue_pColorRange 0)))
  (if (= self.maxBlue_pColorRange nil)
    (do
      (set self.maxBlue_pColorRange 0))))
(fn ColorRange._jinit [self]
  (ColorRange._init_fields self)
  (set self.minRed_pColorRange 0)
  (set self.maxRed_pColorRange 0)
  (set self.minGreen_pColorRange 0)
  (set self.maxGreen_pColorRange 0)
  (set self.minBlue_pColorRange 0)
  (set self.maxBlue_pColorRange 0)
  self)
(fn ColorRange.new [...]
  (var self (setmetatable {} ColorRange))
  (ColorRange._jinit self ...)
  self)
(fn ColorRange.getMinRed [self]
  self.minRed_pColorRange)
(fn ColorRange.setMinRed [self minRed]
  (set self.minRed_pColorRange minRed))
(fn ColorRange.getMaxRed [self]
  self.maxRed_pColorRange)
(fn ColorRange.setMaxRed [self maxRed]
  (set self.maxRed_pColorRange maxRed))
(fn ColorRange.getMinGreen [self]
  self.minGreen_pColorRange)
(fn ColorRange.setMinGreen [self minGreen]
  (set self.minGreen_pColorRange minGreen))
(fn ColorRange.getMaxGreen [self]
  self.maxGreen_pColorRange)
(fn ColorRange.setMaxGreen [self maxGreen]
  (set self.maxGreen_pColorRange maxGreen))
(fn ColorRange.getMinBlue [self]
  self.minBlue_pColorRange)
(fn ColorRange.setMinBlue [self minBlue]
  (set self.minBlue_pColorRange minBlue))
(fn ColorRange.getMaxBlue [self]
  self.maxBlue_pColorRange)
(fn ColorRange.setMaxBlue [self maxBlue]
  (set self.maxBlue_pColorRange maxBlue))
(fn ColorRange.isInRange [self color]
  (if (and (and (and (and (and (>= (color:getRed) (self:getMinRed)) (<= (color:getRed) (self:getMaxRed))) (>= (color:getGreen) (self:getMinGreen))) (<= (color:getGreen) (self:getMaxGreen))) (>= (color:getBlue) (self:getMinBlue))) (<= (color:getBlue) (self:getMaxBlue)))
    (do
      true)
    (do
      false)))
(fn ColorRange.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "getMinRed(): ")
  (stringBuffer:appendint (self:getMinRed))
  (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (stringBuffer:append "getMaxRed(): ")
  (stringBuffer:appendint (self:getMaxRed))
  (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (stringBuffer:append "getMinGreen(): ")
  (stringBuffer:appendint (self:getMinGreen))
  (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (stringBuffer:append "getMaxGreen(): ")
  (stringBuffer:appendint (self:getMaxGreen))
  (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (stringBuffer:append "getMinBlue(): ")
  (stringBuffer:appendint (self:getMinGreen))
  (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (stringBuffer:append "getMaxBlue(): ")
  (stringBuffer:appendint (self:getMaxBlue))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set ColorRange.__tostring (fn [self]
      (self:toString))))
ColorRange

