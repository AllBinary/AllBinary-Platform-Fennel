;; Generated Code Do Not Modify
;; package org.platform.opengl
(var OpenGLGLU {})
(tset package.loaded "org.platform.opengl.OpenGLGLU" OpenGLGLU)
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
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set OpenGLGLU.__index OpenGLGLU)
(set OpenGLGLU.className "OpenGLGLU")
(set OpenGLGLU.javaClassName "org.platform.opengl.OpenGLGLU")
(fn OpenGLGLU._jinit [self]
  self)
(fn OpenGLGLU.new []
  (OpenGLGLU._jinit (setmetatable {} OpenGLGLU)))
(fn OpenGLGLU.getInstance []
  OpenGLGLU.instance_f)
(fn OpenGLGLU.gluLookAt [self gl eyeX eyeY eyeZ centerX centerY centerZ upX upY upZ]
  (var eyeX eyeX)
  (var eyeY eyeY)
  (var eyeZ eyeZ)
  (var centerX centerX)
  (var centerY centerY)
  (var centerZ centerZ)
  (var upX upX)
  (var upY upY)
  (var upZ upZ)
  (set eyeX (+ eyeX 0.0))
  (set eyeY (+ eyeY 0.0))
  (set eyeZ (+ eyeZ 0.0))
  (set centerX (+ centerX 0.0))
  (set centerY (+ centerY 0.0))
  (set centerZ (+ centerZ 0.0))
  (set upX (+ upX 0.0))
  (set upY (+ upY 0.0))
  (set upZ (+ upZ 0.0))
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn OpenGLGLU.gluProject [self gl objX objY objZ model modelOffset project projectOffset view viewOffset win winOffset]
  (var objX objX)
  (var objY objY)
  (var objZ objZ)
  (set objX (+ objX 0.0))
  (set objY (+ objY 0.0))
  (set objZ (+ objZ 0.0))
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn OpenGLGLU.gluUnProject [self gl winX winY winZ model modelOffset project projectOffset view viewOffset obj objOffset]
  (var winX winX)
  (var winY winY)
  (var winZ winZ)
  (set winX (+ winX 0.0))
  (set winY (+ winY 0.0))
  (set winZ (+ winZ 0.0))
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn OpenGLGLU.glFrustumf [self gl lt rt btm top zNear zFar]
  (var lt lt)
  (var rt rt)
  (var btm btm)
  (var top top)
  (var zNear zNear)
  (var zFar zFar)
  (set lt (+ lt 0.0))
  (set rt (+ rt 0.0))
  (set btm (+ btm 0.0))
  (set top (+ top 0.0))
  (set zNear (+ zNear 0.0))
  (set zFar (+ zFar 0.0))
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(set OpenGLGLU.instance_f (OpenGLGLU.new))
OpenGLGLU

