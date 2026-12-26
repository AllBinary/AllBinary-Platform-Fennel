;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles
(var OpenGLUtil {})
(tset package.loaded "org.allbinary.graphics.opengles.OpenGLUtil" OpenGLUtil)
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
(var LoadTextures (java_lazy "org.allbinary.device.LoadTextures"))
(var OpenGLESGraphics (java_lazy "org.allbinary.device.OpenGLESGraphics"))
(var ProgressCanvas (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas"))
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var RendererStrings (java_lazy "org.allbinary.graphics.opengles.renderer.RendererStrings"))
(var PreResourceImageUtil (java_lazy "org.allbinary.image.PreResourceImageUtil"))
(var OpenGLESImage (java_lazy "org.allbinary.image.opengles.OpenGLESImage"))
(var OpenGLImageCache (java_lazy "org.allbinary.image.opengles.OpenGLImageCache"))
(var OpenGLImageCacheFactory (java_lazy "org.allbinary.image.opengles.OpenGLImageCacheFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var OpenGLCapabilities (java_lazy "org.allbinary.graphics.opengles.OpenGLCapabilities"))
(var OpenGLLogUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLLogUtil"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
(set OpenGLUtil.__index OpenGLUtil)
(set OpenGLUtil.className "OpenGLUtil")
(set OpenGLUtil.javaClassName "org.allbinary.graphics.opengles.OpenGLUtil")
(fn OpenGLUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pOpenGLUtil (CommonStrings.getInstance))
  (set self.renderStrings_pOpenGLUtil (RendererStrings.getInstance))
  (set self.canvasStrings (CanvasStrings.getInstance))
  (set self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
  (set self.preResourceImageUtil_pOpenGLUtil (PreResourceImageUtil.getInstance))
  (set self.lockObject_pOpenGLUtil (SynchObject.new))
  (set self.anyType_pOpenGLUtil (SynchObject.new))
  (set self.list_pOpenGLUtil (BasicArrayListD.new))
  (set self.runnableList (BasicArrayListD.new))
  (set self.created_pOpenGLUtil false)
  (set self.surfaceCreatedAndInitialized_pOpenGLUtil false))
(fn OpenGLUtil._jinit [self]
  (OpenGLUtil._init_fields self)
  self)
(fn OpenGLUtil.new []
  (OpenGLUtil._jinit (setmetatable {} OpenGLUtil)))
(fn OpenGLUtil.getInstance []
  OpenGLUtil.instance_f)
(fn OpenGLUtil.onSurfaceCreated_j1 [self gl]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not self.created_pOpenGLUtil)
        (do
          (set self.created_pOpenGLUtil true)
          (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "START_LABEL")) ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") (OpenGLCapabilities.getInstance)))) self self.renderStrings_pOpenGLUtil.ON_SURFACE_CREATED))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pOpenGLUtil.EXCEPTION self self.renderStrings_pOpenGLUtil.ON_SURFACE_CREATED e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn OpenGLUtil.onSurfaceCreated_j2 [self gl loadTextures]
  (var (try_ok try_error try_value) (pcall (fn []
      (loadTextures:load gl)
      (: (OpenGLLogUtil.getInstance) "logError" gl)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pOpenGLUtil.EXCEPTION self self.renderStrings_pOpenGLUtil.ON_SURFACE_CREATED e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn OpenGLUtil.onSurfaceCreated [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:onSurfaceCreated_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:onSurfaceCreated_j2 ...))
        (do
          (error (.. "No method onSurfaceCreated takes " (.. count " arguments")))
          (values))))))
(set OpenGLUtil.onSurfaceCreated__jdispatcher OpenGLUtil.onSurfaceCreated)
(fn OpenGLUtil.onSurfaceChanged [self gl graphics]
  (if (not self.surfaceCreatedAndInitialized_pOpenGLUtil)
    (do
      (graphics:init)
      (set self.surfaceCreatedAndInitialized_pOpenGLUtil true)))
  (graphics:update)
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (progressCanvas:update graphics)
  (: (pick-values 1 (OpenGLImageCacheFactory.getInstance)) "update" gl)
  (self:processRunnables)
  (: self "set" gl)
  (values))
(fn OpenGLUtil.addImage [self image]
  (var encapsulateImage (self.preResourceImageUtil_pOpenGLUtil:encapsulate image))
  (if (not (rawequal encapsulateImage image))
    (do
      (do
        (if (= self.anyType_pOpenGLUtil nil)
          (do
            (error ((. (require "java.lang.NullPointerException") "new")) 0)))
        (self.list_pOpenGLUtil:add encapsulateImage))
      encapsulateImage)
    (do
      image)))
(fn OpenGLUtil.clear [self]
  (do
    (if (= self.anyType_pOpenGLUtil nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.list_pOpenGLUtil:clear)))
(fn OpenGLUtil.addRunnable [self runnable]
  (do
    (if (= self.lockObject_pOpenGLUtil nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (not (pick-values 1 (self.runnableList:contains runnable)))
      (do
        (self.runnableList:add runnable)
        (self.displayInfoSingleton:add self.canvasStrings.SCALED_IMAGES)))))
(fn OpenGLUtil.processRunnables [self]
  (do
    (if (= self.lockObject_pOpenGLUtil nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var runnable nil)
    (var size (self.runnableList:size))
    (for [index 0 (- size 1)]
      (set runnable (self.runnableList:get index))
      (runnable:run))
    (self.runnableList:clear)))
(tset OpenGLUtil "set" (fn [self gl]
  (var size (self.list_pOpenGLUtil:size))
  (var image nil)
  (for [index2 0 (- size 1)]
    (set image (self.list_pOpenGLUtil:get index2))
    (: image "set" gl))))
(set OpenGLUtil.instance_f (OpenGLUtil.new))
OpenGLUtil

