xquery version "3.1";
import schema default element namespace "" at "popular.xsd";

(: Kiszedjük azon könyvek id, title, download_count tulajdonságait csökkenő sorrendben melyeket több mint 10000-szer töltöttek le. :)

let $data := json-doc("drama_books.json")
return
    validate {
        <popularDramas>
            {
                for $book in $data?*
                    where $book?download_count > 10000
                    order by $book?download_count descending
                return
                    <book
                        id="{$book?id}">
                        <title>{$book?title}</title>
                        <downloads>{$book?download_count}</downloads>
                    </book>
            }
        </popularDramas>
    }