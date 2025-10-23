-- import QueryPaper
import Lake.Util.Url
import Lean.Data.Xml.Parser

open Std.Internal.Parsec
open Std.Internal.Parsec.String

#check Parser

open Lean Lake
-- #check hexEncodeByte
-- #check getUrl?
-- #check LogIO

def Lean.Xml.Element.name (e : Xml.Element) : String :=
  match e with
  | .Element name _ _ => name

def Lean.Xml.Element.attributes (e : Xml.Element) : Xml.Attributes :=
  match e with
  | .Element _ attributes _ => attributes

def Lean.Xml.Element.content (e : Xml.Element) : Array Xml.Content :=
  match e with
  | .Element _ _ content => content

def arXiv.query (searchTerms : List String) (maxResults : Nat) : IO (Xml.Element) := do
  let baseUrl := "https://export.arxiv.org/api/query?"
  let query := "search_query=all:" ++ (String.intercalate "+" searchTerms)
  let params := "&start=0&max_results=" ++ toString maxResults
  let url := baseUrl ++ query ++ params
  let some response ← (getUrl url).toBaseIO
    | panic! s!"Failed to fetch URL: {url}"

  let Except.ok element := Xml.parse response
    | panic! s!"Failed to parse XML"
  return element

def main : IO Unit := do
  let hello ← arXiv.query ["quantum", "computing"] 1
  match hello with
  | .Element name attributes content =>
    IO.println content
