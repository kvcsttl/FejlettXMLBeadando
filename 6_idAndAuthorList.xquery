xquery version "3.1";

declare namespace output = "http://www.w3.org/2010/xslt-xquery-serialization";
declare option output:method "json";
declare option output:media-type "application/json";

(: Készít egy JSON tömböt, amiben csak a könyvek címe és azonosítója van :)

let $data := json-doc("drama_books.json")

return
    array {
        for $book in $data?*
            order by $book?title
        return
            map {
                "id": $book?id,
                "title": $book?title
            }
    }