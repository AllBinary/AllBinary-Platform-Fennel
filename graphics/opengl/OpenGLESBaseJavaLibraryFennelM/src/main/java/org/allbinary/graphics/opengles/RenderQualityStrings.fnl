;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles
(var RenderQualityStrings {})
(tset package.loaded "org.allbinary.graphics.opengles.RenderQualityStrings" RenderQualityStrings)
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
(set RenderQualityStrings.__index RenderQualityStrings)
(set RenderQualityStrings.className "RenderQualityStrings")
(set RenderQualityStrings.javaClassName "org.allbinary.graphics.opengles.RenderQualityStrings")
(fn RenderQualityStrings._init_fields [self]
  (set self.JOGL "JOGL")
  (set self.DETAIL "detail")
  (set self.CAMERA_BACK "cameraBack")
  (set self.CAR_GLOW "carGlow")
  (set self.SAMPLER "myTexture")
  (set self.LIGHT_POSITION "lightPos")
  (set self.LIGHT_COLOR "lightColor")
  (set self.CAMERA_POSITION "cameraPos")
  (set self.DIMENSION_SEPARATOR "x")
  (set self.BEGIN_METHOD "begin")
  (set self.LINKED_PROGRAM " linked=true program=")
  (set self.SHADER_LABEL " shader=")
  (set self.CREATE_METHOD "create")
  (set self.LINK_FAILURE "Failed to link ")
  (set self.ES3_REQUIRED "Expected an ES 3 context, got major version ")
  (set self.LEGACY_CACHED " quality=Legacy cached=true")
  (set self.AUTOMATIC_METHOD "automatic"))
(fn RenderQualityStrings._jinit [self]
  (RenderQualityStrings._init_fields self)
  self)
(fn RenderQualityStrings.new [...]
  (var self (setmetatable {} RenderQualityStrings))
  (RenderQualityStrings._jinit self ...)
  self)
(fn RenderQualityStrings.getInstance []
  RenderQualityStrings.INSTANCE)
(set RenderQualityStrings.INSTANCE (RenderQualityStrings.new))
RenderQualityStrings

