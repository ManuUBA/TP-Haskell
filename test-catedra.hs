import Test.HUnit
import Solucion
import Data.List
-- No está permitido agregar nuevos imports.

runCatedraTests = runTestTT allTests

allTests = test [
    "esMinuscula" ~: testsEjesMinuscula,
    "letraANatural" ~: testsEjletraANatural,
    "desplazar" ~: testsEjdesplazar,
    "cifrar" ~: testsEjcifrar,
    "descifrar" ~: testsEjdescifrar,
    "cifrarLista" ~: testsEjcifrarLista,
    "frecuencia" ~: testsEjfrecuencia,
    "cifradoMasFrecuente" ~: testsEjcifradoMasFrecuente,
    "esDescifrado" ~: testsEjesDescifrado,
    "todosLosDescifrados" ~: testsEjtodosLosDescifrados,
    "expandirClave" ~: testsEjexpandirClave,
    "cifrarVigenere" ~: testsEjcifrarVigenere,
    "descifrarVigenere" ~: testsEjdescifrarVigenere,
    "peorCifrado" ~: testsEjpeorCifrado,
    "combinacionesVigenere" ~: testsEjcombinacionesVigenere
    ]


testsEjesMinuscula = test [
    esMinuscula 'd' ~?= True,
    "Caso 2:" ~: (esMinuscula 'A') ~?= False,
    "Caso 3:" ~: (esMinuscula 'ñ') ~?= False,
    "Caso 4:" ~: (esMinuscula '?') ~?= False,
    "Caso 5:" ~: (esMinuscula 'á') ~?= False
    ]

testsEjletraANatural = test [
    letraANatural 'b' ~?= 1,
    "Caso 2:" ~: (letraANatural 'a') ~?= 0,
    "Caso 3:" ~: (letraANatural 'z') ~?= 25,
    "Caso 4:" ~: (letraANatural 'l') ~?= 11
    ]

testsEjdesplazar = test [
    desplazar 'a' 3 ~?= 'd',
    "Caso 2:" ~: (desplazar 'a' 25) ~?= 'z',
    "Caso 3:" ~: (desplazar 'a' 26) ~?= 'a',
    "Caso 4:" ~: (desplazar 'c' 52) ~?= 'c',
    "Caso 5:" ~: (desplazar 'a' (-1)) ~?= 'z',
    "Caso 6:" ~: (desplazar 'a' (-3)) ~?= 'x'
    ]

testsEjcifrar = test [
    cifrar "computacion" 3 ~?= "frpsxwdflrq",
    "Caso 2:" ~: (cifrar "compu" 0) ~?= "compu",
    "Caso 3:" ~: (cifrar "compu" 26) ~?= "compu",
    "Caso 4:" ~: (cifrar "Compu" 3) ~?= "Crpsx",
    "Caso 5:" ~: (cifrar "PrograMación" 1) ~?= "PsphsbMbdjóo",
    "Caso 6:" ~: (cifrar "Cómpu ñ" 27) ~?= "Cónqv ñ"
    ]

testsEjdescifrar = test [
    descifrar "frpsxwdflrq" 3 ~?= "computacion",
    "Caso 2:" ~: (descifrar "compu" 0) ~?= "compu",
    "Caso 3:" ~: (descifrar "compu" 26) ~?= "compu",
    "Caso 4:" ~: (descifrar "Crpsx" 3) ~?= "Compu",
    "Caso 5:" ~: (descifrar "PsphsbMbdjóo" 1) ~?= "PrograMación",
    "Caso 6:" ~: (descifrar "Cónqv ñ" 27) ~?= "Cómpu ñ",
    "Caso 7:" ~: (cifrar "Et tu, Brute?" 9) ~?= "Ec cd, Badcn?"
    ]

testsEjcifrarLista = test [
    cifrarLista ["compu", "labo", "intro"] ~?= ["compu", "mbcp", "kpvtq"],
    "Caso 2:" ~: (cifrarLista []) ~?= [],
    "Caso 3:" ~: (cifrarLista ["hola"]) ~?= ["hola"],
    "Caso 4:" ~: (cifrarLista ["a","b","c","d","e","f"]) ~?= ["a","c","e","g","i","k"],
    "Caso 5:" ~: (cifrarLista ["Hola", "Como", "estás?"]) ~?= ["Hola", "Cpnp", "guváu?"],
    "Caso 6:" ~: (cifrarLista ["í", ""]) ~?= ["í", ""],
    "Caso 7:" ~: (descifrar "Ec cd, Badcn?" 9) ~?= "Et tu, Brute?"
    ]

testsEjfrecuencia = test [
    expectlistProximity (frecuencia "taller") [16.666668,0.0,0.0,0.0,16.666668,0.0,0.0,0.0,0.0,0.0,0.0,33.333336,0.0,0.0,0.0,0.0,0.0,16.666668,0.0,16.666668,0.0,0.0,0.0,0.0,0.0,0.0],
    "Caso 2:" ~: (frecuencia "") ~?= [0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0],
    "Caso 3:" ~: (frecuencia "AB") ~?= [0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0],
    "Caso 4:" ~: (frecuencia "c") ~?= [0.0,0.0,100.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0],
    "Caso 5:" ~: (frecuencia "az") ~?= [50.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,50.0],
    "Caso 6:" ~: expectlistProximity (frecuencia "Hola") [33.333333,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,33.333333,0.0,0.0,33.333333,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0],
    "Caso 7:" ~: expectlistProximity (frecuencia "Hola ¿Cómo estas?") [20.0,0.0,0.0,0.0,10.0,0.0,0.0,0.0,0.0,0.0,0.0,10.0,10.0,0.0,20.0,0.0,0.0,0.0,20.0,10.0,0.0,0.0,0.0,0.0,0.0,0.0],
    "Caso 8:" ~: expectlistProximity (frecuencia "abcdefghijklmnopqrstuvwxyz") [3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153,3.846153]
    ]

testsEjcifradoMasFrecuente = test [
    --cifradoMasFrecuente "taller" 3 ~?= ('o', 33.333336),
    --dejamos esto comentado porque no considera el margen de error del redondeo de floats
    "Caso 1:" ~: expectAnyTuplaAprox (cifradoMasFrecuente "taller" 3) [('o',33.333336)],
    "Caso 2:" ~: (cifradoMasFrecuente "a" 1) ~?= ('b',100.0),
    "Caso 3:" ~: (cifradoMasFrecuente "hola" 0) ~?= ('h',25.0),
    "Caso 4:" ~: expectAnyTuplaAprox (cifradoMasFrecuente "Primer año" 3) [('u',28.571428)],
    "Caso 5:" ~: (cifradoMasFrecuente "Aprobar" (-2)) ~?= ('p',33.333333)
    ]

testsEjesDescifrado = test [
    esDescifrado "taller" "compu" ~?= False,
    "Caso 2" ~: (esDescifrado "" "") ~?= True,
    "Caso 3" ~: (esDescifrado "compu" "") ~?= False,
    "Caso 4" ~: (esDescifrado "" "compu") ~?= False,
    "Caso 5" ~: (esDescifrado "Coñpu" "Cmñns") ~?= True,
    "Caso 6" ~: (esDescifrado "Compu" "compu") ~?= False,
    "Caso 7" ~: (esDescifrado "bnBbuvlán" "amBatukám") ~?= True
    ]

testsEjtodosLosDescifrados = test [
    todosLosDescifrados ["compu", "frpsx", "mywza"] ~?= [("compu", "frpsx"), ("frpsx", "compu")],
    "Caso 2" ~: (todosLosDescifrados []) ~?= [],
    "Caso 3" ~: (todosLosDescifrados ["Hola"]) ~?= [],
    "Caso 4" ~: (todosLosDescifrados ["compu","dqoqz"]) ~?= [],
    "Caso 5" ~: expectPermutacion (todosLosDescifrados ["hola", "krod"]) [("hola","krod"),("krod","hola")],
    "Caso 6" ~: expectPermutacion (todosLosDescifrados ["compu", "mywza ","nzxab ","aehjk","frpsx"]) [("compu","frpsx"),("mywza ","nzxab "),("nzxab ","mywza "),("frpsx","compu")],
    "Caso 7" ~: expectPermutacion (todosLosDescifrados ["Abc","hóla","Aab", "hello", "iómb"]) [("Abc","Aab"),("Aab","Abc"),("hóla","iómb"),("iómb","hóla")]
    ]

testsEjexpandirClave = test [
    expandirClave "compu" 8 ~?= "compucom",
    "Caso 2" ~: (expandirClave "compu" 5) ~?= "compu",
    "Caso 3" ~: (expandirClave "compu" 3) ~?= "com",
    "Caso 4" ~: (expandirClave "compu" 1) ~?= "c"
     ]

testsEjcifrarVigenere = test [
    cifrarVigenere "computacion" "ip" ~?= "kdueciirqdv",
    "Caso 2:" ~: (cifrarVigenere "" "ab") ~?= "",
    "Caso 3:" ~: (cifrarVigenere "HOLA" "computacion") ~?= "HOLA",
    "Caso 4:" ~: (cifrarVigenere " com pu " "ab")~?= " don qu ",
    "Caso 5:" ~: (cifrarVigenere " c@m Pu " "xyz")~?= " a@j Pr ",
    "Caso 6:" ~: (cifrarVigenere "Atacar al anocher" "giovan")~?= "Aboxae iz aaukvzr"
    ]

testsEjdescifrarVigenere = test [
    descifrarVigenere "kdueciirqdv" "ip" ~?= "computacion",
    "Caso 2:" ~: (descifrarVigenere "" "ab") ~?= "",
    "Caso 3:" ~: (descifrarVigenere "HOLA" "computacion") ~?= "HOLA",
    "Caso 4:" ~: (descifrarVigenere " don qu " "ab")~?= " com pu ",
    "Caso 5:" ~: (descifrarVigenere " a@j Pr " "xyz")~?= " c@m Pu ",
    "Caso 6:" ~: (descifrarVigenere "Polxd ppfh qtsh fby xsmhp" "loup")~?= "Paris vaut bien une messe"
    ]

testsEjpeorCifrado = test [
    peorCifrado "computacion" ["ip", "asdef", "ksy"] ~?= "asdef",
    "Caso 2:" ~: expectAny (peorCifrado "" ["clave", "clavicula"]) ["clave","clavicula"],
    "Caso 3:" ~: (peorCifrado "hola" ["ip"]) ~?= "ip",
    "Caso 4:" ~: expectAny (peorCifrado "ab" ["ip","ax"]) ["ip","ax"],
    "Caso 5:" ~: expectAny (peorCifrado "ab" ["ax","ip","ax","ip"]) ["ip","ax"],
    "Caso 6:" ~: (peorCifrado "hola" ["abc", "efg", "abc", "acd"]) ~?= "abc",
    "Caso 7:" ~: (peorCifrado "hijo de dios" ["cesar", "jesus", "cristo"]) ~?= "cesar",
    "Caso 8:" ~: (peorCifrado "hijo de dios" ["ab", "cd", "wm"]) ~?= "ab",
    "Caso 9:" ~: expectAny (peorCifrado "mundo" ["aibrc","ygzpa", "emfvg", "fngwh"]) ["aibrc","ygzpa"]
    ]

testsEjcombinacionesVigenere = test [
    combinacionesVigenere ["hola", "mundo"] ["a", "b"] "ipmb" ~?= [("hola", "b")],
    "Caso 2:" ~: (combinacionesVigenere [] [] "cualquiercosa") ~?= [],
    "Caso 3:" ~: (combinacionesVigenere [] ["b"] "cualquiercosa") ~?= [],
    "Caso 4:" ~: (combinacionesVigenere ["hola"] [] "cualquiercosa") ~?= [],
    "Caso 5:" ~: (combinacionesVigenere ["Mamuun"] ["a"] "Mamuun") ~?= [("Mamuun","a")],
    "Caso 6:" ~: (combinacionesVigenere ["HOLA"] ["bjfo"] "HOLA") ~?= [("HOLA","bjfo")],
    "Caso 7:" ~: expectPermutacion (combinacionesVigenere ["hola","mundo","adios"] ["orgle","ailaa","tal"] "altos") [("mundo","orgle"),("adios","ailaa")],
    "Caso 8:" ~: (combinacionesVigenere ["hola"] ["b"] "ipna") ~?= [],
    "Caso 9:" ~: (combinacionesVigenere ["hola"] ["f"] "hola") ~?= []
    ]

-- Funciones útiles

-- margetFloat(): Float
-- asegura: res es igual a 0.00001
margenFloat = 0.00001

-- expectAny (actual: a, expected: [a]): Test
-- asegura: res es un Test Verdadero si y sólo si actual pertenece a la lista expected
expectAny :: (Foldable t, Eq a, Show a, Show (t a)) => a -> t a -> Test
expectAny actual expected = elem actual expected ~? ("expected any of: " ++ show expected ++ "\n but got: " ++ show actual)


-- expectlistProximity (actual: [Float], expected: [Float]): Test
-- asegura: res es un Test Verdadero si y sólo si:
--                  |actual| = |expected|
--                  para todo i entero tal que 0<=i<|actual|, |actual[i] - expected[i]| < margenFloat()
expectlistProximity:: [Float] -> [Float] -> Test
expectlistProximity actual expected = esParecidoLista actual expected ~? ("expected list: " ++ show expected ++ "\nbut got: " ++ show actual)

esParecidoLista :: [Float] -> [Float] -> Bool
esParecidoLista actual expected = (length actual) == (length expected) && (esParecidoUnaAUno actual expected)

esParecidoUnaAUno :: [Float] -> [Float] -> Bool
esParecidoUnaAUno [] [] = True
esParecidoUnaAUno (x:xs) (y:ys) = (aproximado x y) && (esParecidoUnaAUno xs ys)

aproximado :: Float -> Float -> Bool
aproximado x y = abs (x - y) < margenFloat


-- expectAnyTuplaAprox (actual: CharxFloat, expected: [CharxFloat]): Test
-- asegura: res un Test Verdadero si y sólo si:
--                  para algun i entero tal que 0<=i<|expected|,
--                         (fst expected[i]) == (fst actual) && |(snd expected[i]) - (snd actual)| < margenFloat()

expectAnyTuplaAprox :: (Char, Float) -> [(Char, Float)] -> Test
expectAnyTuplaAprox actual expected = elemAproxTupla actual expected ~? ("expected any of: " ++ show expected ++ "\nbut got: " ++ show actual)

elemAproxTupla :: (Char, Float) -> [(Char, Float)] -> Bool
elemAproxTupla _ [] = False
elemAproxTupla (ac,af) ((bc,bf):bs) = sonAprox || (elemAproxTupla (ac,af) bs)
    where sonAprox = (ac == bc) && (aproximado af bf)



-- expectPermutacion (actual: [T], expected[T]) : Test
-- asegura: res es un Test Verdadero si y sólo si:
--            para todo elemento e de tipo T, #Apariciones(actual, e) = #Apariciones(expected, e)

expectPermutacion :: (Ord a, Show a) => [a] -> [a] -> Test
expectPermutacion actual expected = esPermutacion actual expected ~? ("expected list: " ++ show expected ++ "\nbut got: " ++ show actual)

esPermutacion :: Ord a => [a] -> [a] -> Bool
esPermutacion a b = (length a == length b) && (sort a == sort b)