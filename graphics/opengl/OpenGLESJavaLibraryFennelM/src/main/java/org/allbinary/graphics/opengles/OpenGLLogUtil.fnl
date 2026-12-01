;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var OpenGLLogUtil {})
(tset package.loaded "org.allbinary.graphics.opengles.OpenGLLogUtil" OpenGLLogUtil)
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
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var OpenGLStrings (java_lazy "org.allbinary.image.opengles.OpenGLStrings"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(set OpenGLLogUtil.__index OpenGLLogUtil)
(set OpenGLLogUtil.className "OpenGLLogUtil")
(set OpenGLLogUtil.javaClassName "org.allbinary.graphics.opengles.OpenGLLogUtil")
(fn OpenGLLogUtil._init_fields [self]
  (set self.MAX_TEXTURE " Max Texture Size: ")
  (set self.LOG_ERROR "logError")
  (set self.IMAGE " Image: "))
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
          (stringBuffer:append self.MAX_TEXTURE)
          (var maxTextureSize (java_typed_array "I" (java_new_array 0 1)))
          (gl:glGetIntegerv GL10.GL_MAX_TEXTURE_SIZE maxTextureSize 0)
          (stringBuffer:appendint (. maxTextureSize 1))))
      (if (rawequal error 1280)
        (do
          (PreLogUtil.put (tostring stringBuffer) self (. (OpenGLStrings.getInstance) "SET")))
        (do
          (ForcedLogUtil.log (tostring stringBuffer) self))))))
(fn OpenGLLogUtil.logError_j2 [self gl image]
  (var error (gl:glGetError))
  (if (not (rawequal error GL10.GL_NO_ERROR))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (. (OpenGLStrings.getInstance) "GL_ERROR_LABEL"))
      (stringBuffer:appendint error)
      (if (rawequal error 1281)
        (do
          (stringBuffer:append self.MAX_TEXTURE)
          (var maxTextureSize (java_typed_array "I" (java_new_array 0 1)))
          (gl:glGetIntegerv GL10.GL_MAX_TEXTURE_SIZE maxTextureSize 0)
          (stringBuffer:appendint (. maxTextureSize 1))))
      (stringBuffer:append self.IMAGE)
      (stringBuffer:append (tostring image))
      (PreLogUtil.put (tostring stringBuffer) self self.LOG_ERROR))))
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

