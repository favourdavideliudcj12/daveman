(def tasks
  [{:title "Write HTML" :done true :minutes 30}
   {:title "Test C++ code" :done true :minutes 45}
   {:title "Learn Clojure" :done false :minutes 60}
   {:title "Build web app" :done false :minutes 90}])

(defn pending-tasks [task-list]
  (filter #(not (:done %)) task-list))

(defn total-minutes [task-list]
  (reduce + (map :minutes task-list)))

(let [remaining (pending-tasks tasks)]
  (println "=== Pending Tasks ===")
  (doseq [t remaining]
    (println "-" (:title t) "(" (:minutes t) "mins )"))
  (println "\nTotal remaining time:" (total-minutes remaining) "minutes"))
