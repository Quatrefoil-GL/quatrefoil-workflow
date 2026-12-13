
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |touch-control/ |pointed-prompt/ |quatrefoil/ |quaternion/ |js-ffi/
      :type-slots $ {}
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container ()
            scene ({}) (comp-demo)
              ambient-light $ {} (:color 0x666666) (:intensity 8)
              ; point-light $ {} (:color 0xffffff) (:intensity 1.4) (:distance 200)
                :position $ [] 20 40 50
              ; point-light $ {} (:color 0xffffff) (:intensity 2) (:distance 200)
                :position $ [] 0 60 0
          :examples $ []
          :schema $ quote $ Fn (-> quatrefoil.schema/Component) (:features :io :js-ffi :state)
        'comp-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-demo ()
            group ({})
              box $ {} (:width 16) (:height 4) (:depth 6)
                :position $ [] -40 0 0
                :material $ {} (:kind :mesh-lambert) (:color 0x808080) (:opacity 0.6)
                :event $ {} $ :click
                  quatrefoil.schema/EventHandler :click $ fn (_event d!) (d! :demo nil)
              sphere $ {} (:radius 8)
                :position $ [] 10 0 0
                :material $ {} (:kind :mesh-lambert) (:opacity 0.6) (:color 0x9050c0)
                :event $ {} $ :click
                  quatrefoil.schema/EventHandler :click $ fn (_event d!) (d! :canvas nil)
              group ({})
                text $ {} (:text |Quatrefoil) (:size 4) (:depth 2)
                  :position $ [] -30 0 20
                  :material $ {} (:kind :mesh-lambert) (:color 0xffcccc)
              sphere $ {} (:radius 4) (:emissive 0xffffff) (:metalness 0.8) (:color 0x00ff00) (:emissiveIntensity 1) (:roughness 0)
                :position $ [] -10 20 0
                :material $ {} (:kind :mesh-basic) (:color 0xffff55) (:opacity 0.8) (:transparent true)
                :event $ {} $ :click
                  quatrefoil.schema/EventHandler :click $ fn (_event d!) (d! :canvas nil)
              point-light $ {} (:color 0xffff55) (:intensity 10) (:distance 200)
                :position $ [] -10 20 0
          :examples $ []
          :schema $ quote $ Fn (-> quatrefoil.schema/Component) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            quatrefoil.alias :refer $ group box sphere point-light ambient-light perspective-camera scene text
            quatrefoil.core :refer $ defcomp
    'app.config $ %{} 'FileEntry
      :defs $ {} $ 'dev?
        %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $
              get-env |mode
              , .unwrap-or |release
          :examples $ []
          :schema $ quote Bool
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *store
            app.updater/Store :states $ {} $ :cursor ([])
          :examples $ []
          :schema $ quote $ Ref app.updater/Store
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op payload)
            reset! *store $ updater @*store op payload
            , &unit
          :examples $ []
          :schema $ quote $ Fn quatrefoil.schema/DispatchTarget (JsNullish quatrefoil.schema/StateValue) (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            when dev? (calcit.js/load-console-formatter!) (println "|Run in dev mode")
            set-perspective-camera! $ {} (:fov 45)
              :aspect $ / (viewport-width) (viewport-height)
              :near 0.1
              :far 1000
              :position $ [] 0 0 100
            (js-cast inject_tree_methods (Fn (-> Unit)))
            let
                canvas-el $ js/document.querySelector |canvas
              if (js-present? canvas-el)
                init-renderer! canvas-el $ {} $ :background 0x110022
                raise "|Missing canvas element"
            render-app!
            add-watch! *store :changes $ fn (store prev) (render-app!)
            calcit.js/set! js/window.onkeydown handle-key-event
            render-control!
            handle-control-events
            println "|App started!"
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-present? build-errors)
              let
                  show-err! $ js-cast hud! $ Fn String JsObject (-> Unit) (:features :io :js-ffi)
                show-err! |error build-errors
              do
                let
                    show-ok! $ js-cast hud! $ Fn String String (-> Unit) (:features :io :js-ffi)
                  show-ok! |ok~ |
                clear-cache!
                clear-control-loop!
                handle-control-events
                remove-watch! *store :changes
                add-watch! *store :changes $ fn (store prev) (render-app!)
                render-app!
                calcit.js/set! js/window.onkeydown handle-key-event
                println "|Code updated."
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! () (; println "|Render app:")
            render-canvas! (comp-container) dispatch!
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            quatrefoil.core :refer $ render-canvas! *global-tree clear-cache! init-renderer! handle-key-event handle-control-events
            app.comp.container :refer $ comp-container
            |three :as THREE
            touch-control.core :refer $ render-control! start-control-loop! clear-control-loop!
            |bottom-tip :default hud!
            |./calcit.build-errors :default build-errors
            app.config :refer $ dev?
            quatrefoil.dsl.object3d-dom :refer $ set-perspective-camera!
            js-ffi.browser :refer $ viewport-width viewport-height query-selector
            app.updater :refer $ updater
            |@quatrefoil/utils :refer $ inject_tree_methods
    'app.updater $ %{} 'FileEntry
      :defs $ {}
        'Store $ %{} 'CodeEntry
          :doc "|The template's store owns one extensible Quatrefoil state tree."
          :code $ quote $ defstruct Store (:states quatrefoil.schema/StateMap)
          :examples $ []
          :schema $ quote StructDef
        'update-store-states $ %{} 'CodeEntry
          :doc "|Adapt the Quatrefoil state pair to the template's Store."
          :code $ quote $ defn update-store-states (store pair)
            let
                updated $ update-states
                  {} $ :states $ :states store
                  , pair
                next-states $ match (get updated :states)
                  (:some raw)
                    if (js-present? raw)
                      match raw
                        (Map m) m
                        _ $ {}
                      {}
                  (:none) ({})
              assoc store :states next-states
          :examples $ []
          :schema $ quote $ Fn Store (JsNullish quatrefoil.schema/StateValue) (-> Store) (:features :js-ffi)
        'updater $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op payload)
            match op
              (Tag tag)
                if (= tag :states) (update-store-states store payload) store
              (List cursor)
                let
                    cursor-val $ assert-type cursor $ JsNullish quatrefoil.schema/StateValue
                    pair $ assert-type ([] cursor-val payload)
                      List $ JsNullish quatrefoil.schema/StateValue
                  update-store-states store pair
          :examples $ []
          :schema $ quote $ Fn Store quatrefoil.schema/DispatchTarget (JsNullish quatrefoil.schema/StateValue) (-> Store) (:features :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
          :require $ quatrefoil.cursor :refer $ update-states
