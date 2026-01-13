xquery version "3.1";

declare namespace output = "http://www.w3.org/2010/xslt-xquery-serialization";
declare option output:method "html";
declare option output:html-version "5.0";

(: Egy HTML kimenetet ad Ibsen Henrik 20 legtöbbet letöltött könyveivel :)

let $data := json-doc("drama_books.json")

return
    <html>
        <head>
            <title>Top 20 Dráma</title>
            <style>
                table {{ border-collapse: collapse; width: 100%; font-family: Arial; }}
                th, td {{ border: 1px solid black; padding: 10px; text-align: center; }}
                th {{ background-color: gray; color: white; }}
                tr:nth-child(even) {{ background-color: #f2f2f2; }}
                h1 {{ text-align: center; }}
            </style>
        </head>
        <body>
            <h1>Legnépszerűbb Ibsen Henrik drámák (Top 20)</h1>
            <table>
                <tr>
                    <th>Helyezés</th>
                    <th>Szerző</th>
                    <th>Cím</th>
                    <th>Letöltések száma</th>
                </tr>
                {
                    for $book at $pos in subsequence(
                        (for $b in $data?* 
                            where some $author in $b?authors?* satisfies contains($author?name, "Ibsen")
                            order by $b?download_count descending return $b),
                            1, 20
                    )
                    let $authorNames := string-join($book?authors?*?name, ", ")
                    return
                        <tr>
                            <td>{ $pos }.</td>
                            <td>{ $authorNames }</td> 
                            <td>{ $book?title }</td>
                            <td>{ $book?download_count }</td>
                        </tr>
                }
            </table>
        </body>
    </html>