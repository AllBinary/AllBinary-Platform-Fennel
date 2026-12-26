;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var OpenGLLogUtil {})
(tset package.loaded "org.allbinary.graphics.opengles.OpenGLLogUtil" OpenGLLogUtil)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var OpenGLStrings (java_lazy "org.allbinary.image.opengles.OpenGLStrings"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
(set OpenGLLogUtil.__index OpenGLLogUtil)
(set OpenGLLogUtil.className "OpenGLLogUtil")
(set OpenGLLogUtil.javaClassName "org.allbinary.graphics.opengles.OpenGLLogUtil")
(fn OpenGLLogUtil._init_fields [self]
  (set self.MAX_TEXTURE_pOpenGLLogUtil " Max Texture Size: ")
  (set self.LOG_ERROR_pOpenGLLogUtil "logError")
  (set self.IMAGE_pOpenGLLogUtil " Image: "))
(fn OpenGLLogUtil._jinit [self]
  (OpenGLLogUtil._init_fields self)
  self)
(fn OpenGLLogUtil.new []
  (OpenGLLogUtil._jinit (setmetatable {} OpenGLLogUtil)))
(fn OpenGLLogUtil.getInstance []
  OpenGLLogUtil.instance_f)
(fn OpenGLLogUtil.logError_j1 [self gl]
  (var error (gl:glGetError))
  (if (not (rawequal error GL10.GL_NO_ERROR))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (. (OpenGLStrings.getInstance) "GL_ERROR_LABEL"))
      (stringBuffer:appendint error)
      (if (rawequal error 1281)
        (do
          (stringBuffer:append self.MAX_TEXTURE_pOpenGLLogUtil)
          (var maxTextureSize (java_typed_array "I" (java_new_array 0 1)))
          (gl:glGetIntegerv GL10.GL_MAX_TEXTURE_SIZE maxTextureSize 0)
          (stringBuffer:appendint (. maxTextureSize 1))))
      (if (rawequal error 1280)
        (do
          (PreLogUtil.put ((. (require "allbinary_java") "to_string") stringBuffer) self (. (OpenGLStrings.getInstance) "SET")))
        (do
          (ForcedLogUtil.log ((. (require "allbinary_java") "to_string") stringBuffer) self))))))
(fn OpenGLLogUtil.logError_j2 [self gl image]
  (var error (gl:glGetError))
  (if (not (rawequal error GL10.GL_NO_ERROR))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (. (OpenGLStrings.getInstance) "GL_ERROR_LABEL"))
      (stringBuffer:appendint error)
      (if (rawequal error 1281)
        (do
          (stringBuffer:append self.MAX_TEXTURE_pOpenGLLogUtil)
          (var maxTextureSize (java_typed_array "I" (java_new_array 0 1)))
          (gl:glGetIntegerv GL10.GL_MAX_TEXTURE_SIZE maxTextureSize 0)
          (stringBuffer:appendint (. maxTextureSize 1))))
      (stringBuffer:append self.IMAGE_pOpenGLLogUtil)
      (stringBuffer:append ((. (require "allbinary_java") "to_string") image))
      (PreLogUtil.put ((. (require "allbinary_java") "to_string") stringBuffer) self self.LOG_ERROR_pOpenGLLogUtil))))
(fn OpenGLLogUtil.logError [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:logError_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:logError_j2 ...))
        (do
          (error (.. "No method logError takes " (.. count " arguments")))
          (values))))))
(set OpenGLLogUtil.logError__jdispatcher OpenGLLogUtil.logError)
(set OpenGLLogUtil.instance_f (OpenGLLogUtil.new))
OpenGLLogUtil

