package mx.edu.utez.integradoraestructuradatos.repository;

public class Cifrado {
    public static String cifrar(String texto) {
        return mover(texto, 3);
    }

    public static String descifrar(String texto) {
        return mover(texto, -3);
    }

    private static String mover(String texto, int pasos) {
        String resultado = "";
        for (int i = 0; i < texto.length(); i++) {
            resultado = resultado + (char) (texto.charAt(i) + pasos);
        }
        return resultado;
    }
}
