xquery version "3.1";

(: Az adatok letöltésére szolgááló lekérdezés :)
declare namespace output = "http://www.w3.org/2010/xslt-xquery-serialization";
declare namespace Thread = "java:java.lang.Thread";

declare option output:method "json";
declare option output:media-type "application/json";

declare function local:fetch-books($url as xs:string, $books as array(*)) as array(*) {
    let $response := json-doc($url)
    let $new-books := array:join(($books, $response?results))
    let $next-url := $response?next
    
    return
        if (exists($next-url)) then
            (: Itt használjuk a Thread névteret a lassításhoz :)
            let $sleep := Thread:sleep(500)
            return
                local:fetch-books($next-url, $new-books)
        else
            $new-books
};

local:fetch-books("https://gutendex.com/books/?topic=drama", array {})