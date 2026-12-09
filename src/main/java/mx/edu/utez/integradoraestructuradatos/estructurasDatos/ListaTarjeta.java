package mx.edu.utez.integradoraestructuradatos.estructurasDatos;

import mx.edu.utez.integradoraestructuradatos.estructurasDatos.nodos.NodoTarjeta;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.Tarjeta;

public class ListaTarjeta {
    public NodoTarjeta cabeza;

    public ListaTarjeta() {
        this.cabeza = null;
    }

    public boolean estaVacia() {
        return this.cabeza == null;
    }

    public void insertar(Tarjeta nuevaTarjeta) {
        NodoTarjeta nuevoNodo = new NodoTarjeta(nuevaTarjeta);
        if (this.cabeza == null) {
            this.cabeza = nuevoNodo;
        } else {
            NodoTarjeta actual = this.cabeza;
            while (actual.siguiente != null) {
                actual = actual.siguiente;
            }
            actual.siguiente = nuevoNodo;
        }
        ordenar();
    }

    public Tarjeta busquedaBinaria(String numeroBinario) {
        int total = contar();
        if (total == 0) {
            return null;
        }

        Tarjeta[] arreglo = new Tarjeta[total];
        NodoTarjeta actual = this.cabeza;
        int indice = 0;

        while (actual != null) {
            arreglo[indice] = actual.dato;
            actual = actual.siguiente;
            indice = indice + 1;
        }

        int inicio = 0;
        int fin = total - 1;

        while (inicio <= fin) {
            int medio = inicio + (fin - inicio) / 2;
            int comparacion = arreglo[medio].numeroBinario.compareTo(numeroBinario);

            if (comparacion == 0) {
                return arreglo[medio];
            } else if (comparacion < 0) {
                inicio = medio + 1;
            } else {
                fin = medio - 1;
            }
        }

        return null;
    }

    public Tarjeta buscar(String numeroBinario) {
        return busquedaBinaria(numeroBinario);
    }

    public boolean eliminar(String numeroBinario) {
        if (this.cabeza == null) {
            return false;
        }

        if (this.cabeza.dato.numeroBinario.equals(numeroBinario)) {
            this.cabeza = this.cabeza.siguiente;
            return true;
        }

        NodoTarjeta anterior = this.cabeza;
        NodoTarjeta actual = this.cabeza.siguiente;

        while (actual != null) {
            if (actual.dato.numeroBinario.equals(numeroBinario)) {
                anterior.siguiente = actual.siguiente;
                return true;
            }
            anterior = actual;
            actual = actual.siguiente;
        }

        return false;
    }

    public int contar() {
        int contador = 0;
        NodoTarjeta actual = this.cabeza;
        while (actual != null) {
            contador = contador + 1;
            actual = actual.siguiente;
        }
        return contador;
    }

    public void mostrar() {
        if (this.cabeza == null) {
            System.out.println("Lista de tarjetas vacia");
            return;
        }
        NodoTarjeta actual = this.cabeza;
        while (actual != null) {
            System.out.println("Tarjeta: " + actual.dato.numeroBinario);
            actual = actual.siguiente;
        }
    }

    public void ordenar() {
        boolean cambio = true;
        while (cambio) {
            cambio = false;
            NodoTarjeta actual = this.cabeza;
            while (actual != null && actual.siguiente != null) {
                int decimalActual = Integer.parseInt(actual.dato.numeroBinario, 2);
                int decimalSiguiente = Integer.parseInt(actual.siguiente.dato.numeroBinario, 2);

                if (decimalActual > decimalSiguiente) {
                    Tarjeta temporal = actual.dato;
                    actual.dato = actual.siguiente.dato;
                    actual.siguiente.dato = temporal;
                    cambio = true;
                }
                actual = actual.siguiente;
            }
        }
    }
}
