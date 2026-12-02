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
;; package org.allbinary.image
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageCache {})
(tset package.loaded "org.allbinary.image.ImageCache" ImageCache)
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
(var InputStream (java_lazy "java.io.InputStream"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var LazyImageRotationAnimation (java_lazy "org.allbinary.animation.image.LazyImageRotationAnimation"))
(var GameGlobalsFactory (java_lazy "org.allbinary.canvas.GameGlobalsFactory"))
(var Processor (require "org.allbinary.canvas.Processor"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var ABToGBUtil (java_lazy "org.allbinary.game.canvas.ABToGBUtil"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var GDLazyResources (java_lazy "org.allbinary.game.gd.resource.GDLazyResources"))
(var GDResources (java_lazy "org.allbinary.game.gd.resource.GDResources"))
(var ProgressCanvas (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas"))
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Memory (java_lazy "org.allbinary.system.Memory"))
(var BaseImageLoadingProcessor (java_lazy "org.allbinary.thread.BaseImageLoadingProcessor"))
(var ConcurrentImageLoadingProcessor (java_lazy "org.allbinary.thread.ConcurrentImageLoadingProcessor"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var ABSystemWrapper (java_lazy "org.allbinary.logic.ABSystemWrapper"))
(var ImageCacheBase (require "org.allbinary.image.ImageCacheBase"))
(var ImageFactory (java_lazy "org.allbinary.image.ImageFactory"))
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
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(fn java_sleep [milliseconds]
  (var finish (+ (os.clock) (/ milliseconds 1000)))
  (while (< (os.clock) finish) nil))
(set ImageCache.__index ImageCache)
(set ImageCache.className "ImageCache")
(set ImageCache.javaClassName "org.allbinary.image.ImageCache")
(setmetatable ImageCache {"__index" ImageCacheBase})
(var NotHTMLProcessor {})
(set NotHTMLProcessor.__index NotHTMLProcessor)
(set NotHTMLProcessor.className "NotHTMLProcessor")
(set NotHTMLProcessor.javaClassName "org.allbinary.image.ImageCache$NotHTMLProcessor")
(setmetatable NotHTMLProcessor {"__index" Processor})
(set ImageCache.NotHTMLProcessor NotHTMLProcessor)
(fn NotHTMLProcessor._jinit [self]
  (java_super_init Processor self)
  self)
(fn NotHTMLProcessor.new []
  (NotHTMLProcessor._jinit (setmetatable {} NotHTMLProcessor)))
(fn NotHTMLProcessor.newEnclosed [outer]
  (NotHTMLProcessor._jinit (setmetatable {"__javaOuter" outer} NotHTMLProcessor)))
(fn NotHTMLProcessor.process [self]
  (self.__javaOuter.concurrentImageLoadingProcessor:runTask)
  (values))
(java_overload NotHTMLProcessor "process" 0)
(var NotHTMLEndProcessor {})
(set NotHTMLEndProcessor.__index NotHTMLEndProcessor)
(set NotHTMLEndProcessor.className "NotHTMLEndProcessor")
(set NotHTMLEndProcessor.javaClassName "org.allbinary.image.ImageCache$NotHTMLEndProcessor")
(setmetatable NotHTMLEndProcessor {"__index" Processor})
(set ImageCache.NotHTMLEndProcessor NotHTMLEndProcessor)
(fn NotHTMLEndProcessor._jinit [self]
  (java_super_init Processor self)
  self)
(fn NotHTMLEndProcessor.new []
  (NotHTMLEndProcessor._jinit (setmetatable {} NotHTMLEndProcessor)))
(fn NotHTMLEndProcessor.newEnclosed [outer]
  (NotHTMLEndProcessor._jinit (setmetatable {"__javaOuter" outer} NotHTMLEndProcessor)))
(fn NotHTMLEndProcessor.process [self]
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (progressCanvas:endIfPaintedSinceStart)
  (values))
(java_overload NotHTMLEndProcessor "process" 0)
(var HTMLEndProcessor {})
(set HTMLEndProcessor.__index HTMLEndProcessor)
(set HTMLEndProcessor.className "HTMLEndProcessor")
(set HTMLEndProcessor.javaClassName "org.allbinary.image.ImageCache$HTMLEndProcessor")
(setmetatable HTMLEndProcessor {"__index" Processor})
(set ImageCache.HTMLEndProcessor HTMLEndProcessor)
(fn HTMLEndProcessor._jinit [self]
  (java_super_init Processor self)
  self)
(fn HTMLEndProcessor.new []
  (HTMLEndProcessor._jinit (setmetatable {} HTMLEndProcessor)))
(fn HTMLEndProcessor.newEnclosed [outer]
  (HTMLEndProcessor._jinit (setmetatable {"__javaOuter" outer} HTMLEndProcessor)))
(fn HTMLEndProcessor.process [self]
  (var size self.__javaOuter.gdResources.currentLayoutRequiredTotal)
  (if (rawequal size 0)
    (do
      (var progressCanvas (ProgressCanvasFactory.getInstance))
      (progressCanvas:endIfPaintedSinceStart)) (> self.__javaOuter.totalLoaded (java_idiv size 12))
    (do
      (var progressCanvas (ProgressCanvasFactory.getInstance))
      (progressCanvas:endIfPaintedSinceStart)
      (set self.__javaOuter.endProcessor (NotHTMLEndProcessor.newEnclosed self)))))
(java_overload HTMLEndProcessor "process" 0)
(var FirstProcessor {})
(set FirstProcessor.__index FirstProcessor)
(set FirstProcessor.className "FirstProcessor")
(set FirstProcessor.javaClassName "org.allbinary.image.ImageCache$FirstProcessor")
(setmetatable FirstProcessor {"__index" Processor})
(set ImageCache.FirstProcessor FirstProcessor)
(fn FirstProcessor._jinit [self]
  (java_super_init Processor self)
  self)
(fn FirstProcessor.new []
  (FirstProcessor._jinit (setmetatable {} FirstProcessor)))
(fn FirstProcessor.newEnclosed [outer]
  (FirstProcessor._jinit (setmetatable {"__javaOuter" outer} FirstProcessor)))
(fn FirstProcessor.process [self]
  (self.__javaOuter:firstProcess)
  (values))
(java_overload FirstProcessor "process" 0)
(fn ImageCache._init_fields [self]
  (set self.tsUtil (TsUtil.getInstance))
  (set self.concurrentImageLoadingProcessor (ConcurrentImageLoadingProcessor.new self))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.resourceUtil (ResourceUtil.getInstance))
  (set self.gameGlobalsFactory (GameGlobalsFactory.getInstance))
  (set self.gdResources (GDResources.getInstance))
  (set self.loadNowList (BasicArrayListD.new))
  (set self.loadSoonList (BasicArrayListD.new))
  (set self.loadList (BasicArrayListD.new))
  (set self.loadAfterList (BasicArrayListD.new))
  (set self.lock (SynchObject.new))
  (set self.firstTime true)
  (set self.totalLoaded 0)
  (set self.progressEnded_f false)
  (set self.hasAnyLazyAnimationFactories false)
  (set self.processor (FirstProcessor.newEnclosed self))
  (set self.endProcessor (Processor.getInstance))
  (set self.LOAD_IMAGE_FOR_ANIMATION "Load Image Animation"))
(fn ImageCache._jinit [self]
  (java_super_init ImageCacheBase self)
  (ImageCache._init_fields self)
  self)
(fn ImageCache.new [...]
  (var self (setmetatable {} ImageCache))
  (ImageCache._jinit self ...)
  self)
(fn ImageCache.firstProcess [self]
  (var logUtil (LogUtil.getInstance))
  (var isHTML (J2MEUtil.isHTML))
  (if isHTML
    (do
      (set self.processor (Processor.getInstance))
      (set self.endProcessor (HTMLEndProcessor.newEnclosed self)))
    (do
      (set self.processor (NotHTMLProcessor.newEnclosed self))
      (set self.endProcessor (NotHTMLEndProcessor.newEnclosed self))
      (var (try_ok try_error try_value) (pcall (fn []
      (self:runTask)
      (values))))
      (if (not try_ok)
        (do
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          (logUtil:putF self.commonStrings.EXCEPTION self self.commonStrings.END_METHOD_NAME))))))
(java_overload ImageCache "firstProcess" 0)
(fn ImageCache.addListener [self renderer] nil)
(java_overload ImageCache "addListener" 1)
(fn ImageCache.waitForLoadNow [self]
  (if self.firstTime
    (do
      (var abToGBUtil (ABToGBUtil.getInstance))
      (var abCanvas abToGBUtil.abCanvas)
      (while (and (and (self.loadNowList:isEmpty) (or (not (pick-values 1 (abCanvas:isInitialized))) (and (abCanvas:isInitialized) self.hasAnyLazyAnimationFactories))) (not self.progressEnded_f))
        ((. (require "java.lang.Thread") "sleep") 120))
      (set self.firstTime false))))
(java_overload ImageCache "waitForLoadNow" 0)
(fn ImageCache.loadImageForAnimation [self]
  (var jf_ret_50 false)
  (var jf_val_50 nil)
  (var lazyImageRotationAnimation nil)
  (do
    (if (self.loadNowList:isEmpty)
      (do
        (self.endProcessor:process)
        (if (self.loadSoonList:isEmpty)
          (do
            (if (self.loadAfterList:isEmpty)
              (do
                (if self.firstTime
                  nil self.gameGlobalsFactory.newCanvas
                  nil
                  (do
                    (self:loadNextImage)))
                (set jf_ret_50 true))
              (do
                (set lazyImageRotationAnimation (self.loadAfterList:get 0))
                (if (self:loadImageForLazyAnimation lazyImageRotationAnimation)
                  (do
                    (self.loadAfterList:remove lazyImageRotationAnimation))))))
          (do
            (set lazyImageRotationAnimation (self.loadSoonList:get 0))
            (if (self:loadImageForLazyAnimation lazyImageRotationAnimation)
              (do
                (self.loadSoonList:remove lazyImageRotationAnimation)))))
        (when (not jf_ret_50)
          (set jf_ret_50 true))))
    (when (not jf_ret_50)
      (set lazyImageRotationAnimation (self.loadNowList:get 0))))
  (if jf_ret_50 jf_val_50
    (do
    (if (self:loadImageForLazyAnimation lazyImageRotationAnimation)
      (do
        (do
          (self.loadNowList:remove lazyImageRotationAnimation))
        (if (not (rawequal lazyImageRotationAnimation.layoutIndex 0))
          (do
            (var list_jf (self:getAssociated lazyImageRotationAnimation))
            (do
              (var size (list_jf:size))
              (if (> size 0)
                (do
                  (self.loadSoonList:addAllList list_jf))))))
        (var progressCanvas (ProgressCanvasFactory.getInstance))
        (var isHTML (J2MEUtil.isHTML))
        (if (and (self.loadNowList:isEmpty) (or (not isHTML) self.firstTime))
          (do
            (progressCanvas:endFromInitialLazyLoadingComplete))
          (do
            (if (rawequal (math.fmod self.totalLoaded 10) 0)
              (do
                (progressCanvas:addNormalPortion 1 self.LOAD_IMAGE_FOR_ANIMATION))))))))))
(java_overload ImageCache "loadImageForAnimation" 0)
(fn ImageCache.loadImages [self]
  (while (or (not (pick-values 1 (self.loadList:isEmpty))) (not (pick-values 1 (self.loadNowList:isEmpty))))
    (self:loadImageForAnimations)
    (self:loadNextImage)))
(java_overload ImageCache "loadImages" 0)
(fn ImageCache.loadImageForAnimations [self]
  (while (not (pick-values 1 (self.loadNowList:isEmpty)))
    (self:loadImageForAnimation)))
(java_overload ImageCache "loadImageForAnimations" 0)
(fn ImageCache.loadRemainingAnimations [self]
  (while (or (not (pick-values 1 (self.loadAfterList:isEmpty))) (not (pick-values 1 (self.loadNowList:isEmpty))))
    (while (not (pick-values 1 (self.loadNowList:isEmpty)))
      (self:loadImageForAnimation))
    (var lazyImageRotationAnimation nil)
    (do
      (if (not (pick-values 1 (self.loadAfterList:isEmpty)))
        (do
          (set lazyImageRotationAnimation (self.loadAfterList:removeAt 0)))))
    (if (not (rawequal lazyImageRotationAnimation nil))
      (do
        (self:loadImageForLazyAnimation lazyImageRotationAnimation)))))
(java_overload ImageCache "loadRemainingAnimations" 0)
(fn ImageCache.loadImageForLazyAnimation [self lazyImageRotationAnimation]
  (var image (lazyImageRotationAnimation.animationInterfaceFactoryInterface:getImage))
  (if (self:loadImage image)
    (do
      (lazyImageRotationAnimation:setRealAnimation)
      true)
    (do
      false)))
(do
  (java_overload ImageCache "loadImageForLazyAnimation" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "LazyImageRotationAnimation"))))))
(fn ImageCache.loadNextImage [self]
  (var jf_ret_61 false)
  (var jf_val_61 nil)
  (var image nil)
  (do
    (if (rawequal (self.loadList:size) 0)
      (do
        (set jf_ret_61 true)))
    (when (not jf_ret_61)
      (set image (self.loadList:removeAt 0))))
  (if jf_ret_61 jf_val_61
    (do
    (self:loadImage image)
    (values))))
(java_overload ImageCache "loadNextImage" 0)
(fn ImageCache.loadImage [self image]
  (var jf_ret_62 false)
  (var jf_val_62 nil)
  (if (image:isReady)
    (do
      true)
    (do
      (if (not (rawequal (image:getImage) nil))
        (do
          (if (image:setReady)
            (do
              (if (image:isReady)
                (do
                  (set self.totalLoaded (+ self.totalLoaded 1))
                  (set jf_ret_62 true) (set jf_val_62 true))))))
        (do
          (var key (image:getName))
          (var image2 (self:creatImage key))
          (if (image2:isReady)
            (do
              (self:init image image2)
              (set jf_ret_62 true) (set jf_val_62 true))
            (do
              (image:setImage (image2:getImage))))))
      (if jf_ret_62 jf_val_62
        (do
        false)))))
(do
  (java_overload ImageCache "loadImage" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Image"))))))
(fn ImageCache.init [self image image2]
  (image:init (image2:getImage))
  (values))
(do
  (java_overload ImageCache "init" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Image"))) (or (= java_a2 nil) (java_is java_a2 "Image"))))))
(fn ImageCache.creatImage [self key]
  (var inputStream (self.resourceUtil:getResourceAsStream key))
  (var image (: (ImageFactory.getInstance) "createImageFromInputStream" inputStream))
  (image:setName key)
  image)
(do
  (java_overload ImageCache "creatImage" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn ImageCache.get [self caller width height]
  (var foundIndex (self:getIndexWH width height))
  (var image (self:getFromAvailable foundIndex width height))
  (if (rawequal image NullImage.NULL_IMAGE)
    (do
      (set self.volume (+ self.volume (* width height)))
      (if (> self.volume 32000)
        (do
          (self.tsUtil:gc)
          (set self.volume 0)))
      (set image (self:createImage caller width height))
      (if (> self.nextIndex (- (or self.widths.n (length self.widths)) 1))
        (do
          (if (rawequal foundIndex (- 1))
            (do
              (set foundIndex self.nextIndex)
              (tset self.widths (+ self.nextIndex 1) width)
              (tset self.heights (+ self.nextIndex 1) height)
              (set self.nextIndex (+ self.nextIndex 1))))
          (: (. self.listOfList (+ foundIndex 1)) "add" image)))))
  image)
(do
  (java_overload ImageCache "get" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn ImageCache.getWithKey [self key]
  (var image (self:getImage key))
  (if (rawequal image NullImage.NULL_IMAGE)
    (do
      (var inputStream nil)
      (var (try_ok try_error try_value) (pcall (fn []
      (set image (self:createImageFromInputStream key inputStream)))))
      (if (not try_ok)
        (do
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          (self.logUtil:put "Exception: Trying Again After GC" self self.commonStrings.GET e)
          (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "InputStream: ") "append" (: (StringUtil.getInstance) "toString" inputStream))) self self.commonStrings.GET)
          (self.tsUtil:gc)
          (self.tsUtil:gc)
          (self.logUtil:putF (Memory.getInfo) self self.commonStrings.GET)
          ((. (require "java.lang.Thread") "sleep") 100)
          (set image (self:createImageFromInputStream key inputStream))))
      (self.hashtable:put key image)))
  image)
(java_overload ImageCache "getWithKey" 1)
(fn ImageCache.getIndex [self key]
  (var jf_ret_76 false)
  (var jf_val_76 nil)
  (var gdResources (GDResources.getInstance))
  (var resourceStringArray gdResources.resourceStringArray)
  (var size (or resourceStringArray.n (length resourceStringArray)))
  (for [index 0 (- size 1) &until jf_ret_76]
    (if (rawequal (. resourceStringArray (+ index 1)) key)
      (do
        (set jf_ret_76 true) (set jf_val_76 index))))
  (if jf_ret_76 jf_val_76
    (do
    (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "unable to find key: ") "append" (: (StringUtil.getInstance) "toString" key))) self self.commonStrings.RUN)
    (error ((. (require "java.lang.RuntimeException") "new")) 0)
    (values))))
(java_overload ImageCache "getIndex" 1)
(fn ImageCache.createImageFromInputStream [self key inputStream]
  (var jf_ret_78 false)
  (var jf_pack_78 nil)
  (var gdLazyResources (GDLazyResources.getInstance))
  (var resourceStringArray gdLazyResources.requiredResourcesBeforeLoadingArray)
  (var size (or resourceStringArray.n (length resourceStringArray)))
  (for [index 0 (- size 1) &until jf_ret_78]
    (if (rawequal key (. resourceStringArray (+ index 1)))
      (do
        (set jf_ret_78 true) (set jf_pack_78 (table.pack (self:creatImage key))))))
  (if jf_ret_78 (if jf_pack_78 (table.unpack jf_pack_78 1 jf_pack_78.n))
    (do
    (self:runTask)
    (var index (self:getIndex key))
    (var width (. gdLazyResources.imageResourceWidthArray (+ index 1)))
    (var height (. gdLazyResources.imageResourceHeightArray (+ index 1)))
    (var image (self:createImageLater key width height))
    (do
      (self.loadList:add image))
    image)))
(do
  (java_overload ImageCache "createImageFromInputStream" 2 (fn [java_a1 java_a2]
      (and true (or (= java_a2 nil) (java_is java_a2 "InputStream"))))))
(fn ImageCache.createImageLater [self key width height]
  (Image.createImageLater key width height))
(do
  (java_overload ImageCache "createImageLater" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn ImageCache.getAssociated [self lazyImageRotationAnimation]
  (var list_jf (BasicArrayListD.new))
  (do
    (var lazyImageRotationAnimation2 nil)
    (var size (self.loadAfterList:size))
    (for [index 0 (- size 1)]
      (set lazyImageRotationAnimation2 (self.loadAfterList:get index))
      (if (rawequal lazyImageRotationAnimation2.instanceId lazyImageRotationAnimation.instanceId)
        (do
          (list_jf:add lazyImageRotationAnimation2))))
    (var size2 (list_jf:size))
    (for [index 0 (- size2 1)]
      (self.loadAfterList:remove (list_jf:get index))))
  list_jf)
(do
  (java_overload ImageCache "getAssociated" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "LazyImageRotationAnimation"))))))
(fn ImageCache.add [self lazyImageRotationAnimation]
  (do
    (self.loadAfterList:add lazyImageRotationAnimation)))
(do
  (java_overload ImageCache "add" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "LazyImageRotationAnimation"))))))
(fn ImageCache.insertFirst [self lazyImageRotationAnimation]
  (if (self.loadNowList:contains lazyImageRotationAnimation)
    nil
    (do
      (do
        (self.loadNowList:add lazyImageRotationAnimation)
        (self.loadAfterList:remove lazyImageRotationAnimation))))
  (self:runTask)
  (values))
(do
  (java_overload ImageCache "insertFirst" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "LazyImageRotationAnimation"))))))
(fn ImageCache.progressEnded [self]
  (set self.progressEnded_f true))
(java_overload ImageCache "progressEnded" 0)
(fn ImageCache.runTask [self]
  (self.processor:process)
  (values))
(java_overload ImageCache "runTask" 0)
(fn ImageCache.initProgress [self]
  (if self.firstTime
    (do
      (set self.firstTime false))))
(java_overload ImageCache "initProgress" 0)
(fn ImageCache.isLazy [self]
  true)
(java_overload ImageCache "isLazy" 0)
(set ImageCache.NULL_IMAGE_CACHE (ImageCache.new))
ImageCache

