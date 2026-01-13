xquery version "3.1";

declare namespace output = "http://www.w3.org/2010/xslt-xquery-serialization";
declare option output:method "json";
declare option output:media-type "application/json";

(: Készít egy összetett JSON objektumot, ami tartalmazza, hány Shakespeare művet találtunk, és felsorolja őket :)

let $data := json-doc("drama_books.json")

let $shakespeare-books :=
for $book in $data?*
(: ha több szerző van :)
    where some $author in $book?authors?*
        satisfies contains($author?name, "Shakespeare")
return
    $book?title

return
    map {
        "topic": "Drama",
        "author": "William Shakespeare",
        "total_found": count($shakespeare-books),
        "titles": array {$shakespeare-books}
    }