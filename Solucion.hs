module Solucion where
import Data.Char
-- No se permite agrear nuevos imports
-- Sólo está permitido usar estas funciones:
-- https://campus.exactas.uba.ar/pluginfile.php/557895/mod_resource/content/1/validas_tp.pdf


-- Completar!
-- Nombre de grupo: {3D1C}
-- Integrante1: { 46.580.884,Selen Oliveros Manuel}
-- Integrante2: { 47.627.187,Gallia Mateo}
-- Integrante3: { 46.290.136,Huarte Garcia Patricio}
-- Integrante4: { 96.037.442,Santos Jerusalém Lucas Dos}
-- Integrantes que abandonaron la materia: {En caso que haya abandonado la materia algún
                        -- integrante, completar con los dni y apellidos, sino dejar vacío}

-- EJ 1
esMinuscula :: Char -> Bool
esMinuscula c = 96<ord c && ord c<123

-- EJ 2
letraANatural :: Char -> Int
letraANatural c  = ord c - 97

-- EJ 3
desplazar :: Char -> Int -> Char
desplazar c n | not (esMinuscula c) = c
              | (letraANatural c + n) >= 26 = desplazar c (n - 26) --Evalua si el desplazamiento que se realiza sobre la letra la obliga a rotar en el abecedario por llegar al fin
              | (letraANatural c + n) < 0 = desplazar c (26 + n) --Evalua si el desplazamiento que se realiza sobre la letra la obliga a rotar en el abecedario por llegar al inicio
              | otherwise = chr (ord c + n) --Como no es necesario rotar, aplica el desplazamiento sin modificaciones

-- EJ 4
cifrar :: String -> Int -> String
cifrar [] _ = []
cifrar (a:z) n = (desplazar a n):(cifrar z n)

-- EJ 5
descifrar :: String -> Int -> String
descifrar s n = cifrar s (-n) --Descifrar con x, es cifrar con -n

-- EJ 6
cifrarLista :: [String] -> [String]
cifrarLista ls = cifrarListaAux ls 0

cifrarListaAux :: [String] -> Int -> [String]
cifrarListaAux [] _ = []
cifrarListaAux (a:z) n = (cifrar a n):(cifrarListaAux z (n+1)) --Por recursión, cifrarListaAux va cifrando con desplazamiento el índice que va aumentando

-- EJ 7
frecuencia :: String->[Float]
frecuencia s = frecuenciaAux s 97 

frecuenciaAux :: String->Int->[Float]
frecuenciaAux _ 123 = []
frecuenciaAux s n  | (apariciones (chr n) s) == 0 = 0:frecuenciaAux s (n+1)
                   | otherwise = [((apariciones (chr n) s)*100)/(minusculasTotales s)] ++ frecuenciaAux s (n+1) --Por recursión, frecuenciaAux va a comprobar la aparición de cada letra del abecedario en s empezando por 'a' (chr 97)

apariciones :: Char->String->Float
apariciones minus [] = 0
apariciones minus (a:z) | minus==a && esMinuscula minus = 1 + apariciones minus z
                        | otherwise = 0 + apariciones minus z --Por recursión, apariciones va comprobando la aparición de una letra en cada caracter de una palabra

minusculasTotales :: String -> Float
minusculasTotales [] = 0
minusculasTotales (a:z) | esMinuscula a = 1 + (minusculasTotales z)
                        | otherwise = minusculasTotales z --Por recursión y usando esMinusculas, minusculasTotales cuenta todas las minúsculas de una palabra

-- EJ 8
cifradoMasFrecuente :: String -> Int -> (Char, Float)
cifradoMasFrecuente [s] n = ((desplazar s n), 100) --Si es una sola letra, se requiere que esta sea minúscula por lo cual ya se la desplaza y se la considera el 100%
cifradoMasFrecuente s n = (desplazar (masFrecuente s s) n, ((apariciones (masFrecuente s s) s)*100)/(minusculasTotales s)) --Se deplaza la letra masFrecuente de s por n, y se saca su frecuencia en base a su número de apariciones respecto al total de minúsculas
--cifradoMasFrecuente no tiene caso base para s = [] porque requiere 's contiene al menos una letra minuscula'

masFrecuente :: String->String->Char 
masFrecuente [a] _ = a
masFrecuente (a:b:z) c | apariciones a c >= apariciones b c = masFrecuente (a:z) c
                       | otherwise = masFrecuente (b:z) c --Por recurisión, masFrecuente compara las apariciones de cada letra de una palabra y devuelve la de mayor aparición

-- EJ 9
esDescifrado :: String -> String -> Bool
esDescifrado s1 s2 = esDescifradoAux s1 s2 0

esDescifradoAux :: String->String->Int->Bool
esDescifradoAux s1 s2 n | n>25 = False
                        | s2==cifrar s1 n = True
                        | otherwise = esDescifradoAux s1 s2 (n+1) --Por recursión, esDescifradoAux comprueba si s2 es igual a cifrar s1 por cualquier número desde 0 (son la misma palabra) hasta 25, antes de que nuevamente vuelva a rotar el cifrado en el abecedario

-- EJ 10
todosLosDescifrados :: [String] -> [(String, String)]
todosLosDescifrados ls = todosLosDescifradosAux ls ls

todosLosDescifradosAux :: [String]->[String]->[(String,String)]
todosLosDescifradosAux [] _ = []
todosLosDescifradosAux (a:z) ls = paresCifrados a ls ++ todosLosDescifradosAux z ls --Por recursión, todosLosDescifradosAux busca los pares de cifrado de cada palabra de (a:z)

paresCifrados :: String->[String]->[(String,String)]
paresCifrados _ [] = []
paresCifrados s (a:z) | s == cifrar a 0 = paresCifrados s z
                      | (esDescifrado a s) = [(s,a)]++paresCifrados s z
                      | otherwise = paresCifrados s z --Por recursión, paresCifrados busca el cifrado de zs en cada palabra de (a:z)

-- EJ 11
expandirClave :: String -> Int -> String
expandirClave (a:z) n | length(expandirClaveAux (a:z) (a:z) n)==n = (expandirClaveAux (a:z) (a:z) n) --Si la clave (a:z) expandida por x tiene largo x, entonces esa es la claveExpandida 
                      | length(a:z)>n = expandirClave (quitar (a:z) (ultimo (a:z))) n --Si el largo de la clave (a:z) es mayor a x, se hace recursión quitandole el último caracater a la clave
                      | otherwise = expandirClave (expandirClaveAux (a:z) (a:z) n) n --Si el largo de la clave es menor a x, se expande la clave con expandirClaveAux

expandirClaveAux :: String->String->Int->String
expandirClaveAux [] clave _ = clave++[]
expandirClaveAux (a:z) clave n | length clave == n = clave
                               | otherwise = expandirClaveAux z (clave++[a]) n

quitar :: String->Char->String
quitar [] _ = []
quitar (a:z) a1 | a1==a = z
                | otherwise = [a]++quitar z a1

ultimo :: String->Char
ultimo [a] = a
ultimo (a:z) = ultimo z

-- EJ 12
cifrarVigenere :: String -> String -> String
cifrarVigenere [] _ = []
cifrarVigenere s clave = cifrarVigenereAux (expandirClave clave (length s)) s --A través de cifrarVigenereAux, con el mensaje y la clave expandida, se cifra el mensaje

cifrarVigenereAux :: String -> String -> String
cifrarVigenereAux [] _ = []
cifrarVigenereAux (a:z) (a1:z1) = cifrar [a1] (letraANatural a)++cifrarVigenereAux z (z1) --Por recursión, cifrarVigenereAux desplaza cada letra del mensaje por el número de la letra en el mismo índice de la clave cifrada

-- EJ 13
descifrarVigenere :: String -> String -> String
descifrarVigenere [] _ = []
descifrarVigenere s clave = descifrarVigenereAux (expandirClave clave (length s)) s --A través de cifrarVigenereAux, con el mensaje y la clave expandida, se descifra el mensaje

descifrarVigenereAux :: String -> String -> String
descifrarVigenereAux [s] (a1:z1) | esMinuscula(s) = descifrar [a1] (letraANatural s)
                                 | otherwise = [s]
descifrarVigenereAux (a:z) (a1:z1) | esMinuscula(a) = descifrar [a1] (letraANatural a)++descifrarVigenereAux z (z1)
                                   | otherwise = [a1] ++ descifrarVigenereAux z (z1) --Por recursión, descifrarVigenereAux resta cada letra del mensaje por el número de la letra en el mismo índice de la clave cifrada

-- EJ 14
peorCifrado :: String -> [String] -> String
peorCifrado _ [clave] = clave
peorCifrado s (c:(a:z)) | distancia s (cifrarVigenere s c) >= distancia s (cifrarVigenere s a) = peorCifrado s (a:z) --Por recursión, peorCifrado busca la clave que deje a menor distancia a s
                        | otherwise = peorCifrado s (c:z)

distancia :: String -> String -> Int
distancia [] [] = 0
distancia (s1:z1) (s2:z2) = absoluto (letraANatural s1 - letraANatural s2) + distancia z1 z2 --Por recursión, distancia va sumando el absoluto la diferencia de posición de cada caraccter en un mensaje cifrado respecto del original

absoluto :: Int->Int
absoluto x  | x>=0 = x
            | otherwise = -x

-- EJ 15
combinacionesVigenere :: [String] -> [String] -> String -> [(String, String)]
combinacionesVigenere palabras claves _ | length palabras == 0 || length claves == 0 = []
combinacionesVigenere (p:als) claves cifrado = (combinacionesVigenereAux p claves cifrado)++combinacionesVigenere als claves cifrado --Por recursión, combinacionesVigenere comprueba si cada palabra de '(p:als)' cifrado por alguna de las claves de 'claves' es 'cifrado'

combinacionesVigenereAux :: String->[String]->String->[(String,String)]
combinacionesVigenereAux msj [clave] cifrado | cifrarVigenere msj clave==cifrado = [(msj,clave)]
                                             | otherwise = []
combinacionesVigenereAux msj (c:cz) cifrado | cifrarVigenere msj c==cifrado = [(msj,c)]
                                            | otherwise = combinacionesVigenereAux msj cz cifrado --Por recursión, combinacionesVigenereAux comprueba si msj cifrado por alguna de las claves de (c:cz) es cifrado 