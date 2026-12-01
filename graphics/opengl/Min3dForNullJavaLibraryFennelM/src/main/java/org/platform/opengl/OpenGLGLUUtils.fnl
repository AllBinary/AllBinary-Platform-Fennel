;; Generated Code Do Not Modify
;; package org.platform.opengl
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var OpenGLGLUUtils {})
(tset package.loaded "org.platform.opengl.OpenGLGLUUtils" OpenGLGLUUtils)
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
(var ByteBuffer (java_lazy "java.nio.ByteBuffer"))
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(var OpenGLBitmap (java_lazy "org.allbinary.graphics.OpenGLBitmap"))
(var OpenGLESImage (java_lazy "org.allbinary.image.opengles.OpenGLESImage"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_13 jf_val_13
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(set OpenGLGLUUtils.__index OpenGLGLUUtils)
(set OpenGLGLUUtils.className "OpenGLGLUUtils")
(set OpenGLGLUUtils.javaClassName "org.platform.opengl.OpenGLGLUUtils")
(fn OpenGLGLUUtils._jinit [self]
  self)
(fn OpenGLGLUUtils.new []
  (OpenGLGLUUtils._jinit (setmetatable {} OpenGLGLUUtils)))
(fn OpenGLGLUUtils.getInstance []
  OpenGLGLUUtils.instance_f)
(fn OpenGLGLUUtils.makeByteBuffer [self bmp flip]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn OpenGLGLUUtils.texImage2D_j8_1 [self gl glVersion target level generateMipMap openGLESImage border flip]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn OpenGLGLUUtils.texImage2D_j8_2 [self gl glVersion target level generateMipMap bitmap border flip]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn OpenGLGLUUtils.texImage2D [self ...]
  (var count (select "#" ...))
  (if (= count 8)
    (do
      (self:texImage2D_j8 ...))
    (do
      (error (.. "No method texImage2D takes " (.. count " arguments")))
      (values))))
(set OpenGLGLUUtils.texImage2D__jdispatcher OpenGLGLUUtils.texImage2D)
(fn OpenGLGLUUtils.texImage2D_j8 [self ...]
  (var (java_a1 java_a2 java_a3 java_a4 java_a5 java_a6 java_a7 java_a8) ...)
  (if (and (and (and (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "GL10"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (math.type java_a3) "integer")) (= (math.type java_a4) "integer")) (= (type java_a5) "boolean")) (or (= java_a6 nil) (java_is java_a6 "OpenGLESImage"))) (= (math.type java_a7) "integer")) (= (type java_a8) "boolean"))
    (do
      (OpenGLGLUUtils.texImage2D_j8_1 self ...))
    (do
      (OpenGLGLUUtils.texImage2D_j8_2 self ...))))
(set OpenGLGLUUtils.instance_f (OpenGLGLUUtils.new))
OpenGLGLUUtils

