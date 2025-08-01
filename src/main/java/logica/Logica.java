/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package logica;

import java.util.ArrayList;
import java.util.List;
import java.util.Stack;


public class Logica {


    
    public static double evaluar(String expr) throws Exception {
        List<String> postfix = convertirAPostfijo(expr);
        return evaluarPostfijo(postfix);
    }

    private static List<String> convertirAPostfijo(String expr) throws Exception {
        List<String> salida = new ArrayList<>();
        Stack<Character> operadores = new Stack<>();
        StringBuilder numero = new StringBuilder();

   for (int i = 0; i < expr.length(); i++) {
    char c = expr.charAt(i);

    if (Character.isDigit(c) || c == '.') {
        numero.append(c);
    } else {
        // Detectar números negativos
        if (c == '-' && (i == 0 || expr.charAt(i - 1) == '(' || esOperador(expr.charAt(i - 1)))) {
            numero.append(c); // ← es parte de un número negativo
            continue;
        }

        if (numero.length() > 0) {
            salida.add(numero.toString());
            numero.setLength(0);
        }

        if (c == '(') {
            operadores.push(c);
        } else if (c == ')') {
            while (!operadores.isEmpty() && operadores.peek() != '(') {
                salida.add(String.valueOf(operadores.pop()));
            }
            if (!operadores.isEmpty() && operadores.peek() == '(') {
                operadores.pop();
            } else {
                throw new Exception("Paréntesis desbalanceados");
            }
        } else if (esOperador(c)) {
            while (!operadores.isEmpty() && prioridad(c) <= prioridad(operadores.peek())) {
                salida.add(String.valueOf(operadores.pop()));
            }
            operadores.push(c);
        }
    }
}

        if (numero.length() > 0) {
            salida.add(numero.toString());
        }

        while (!operadores.isEmpty()) {
            char op = operadores.pop();
            if (op == '(' || op == ')') throw new Exception("Paréntesis desbalanceados");
            salida.add(String.valueOf(op));
        }

        return salida;
    }

    // Evaluar expresión postfija
    private static double evaluarPostfijo(List<String> tokens) throws Exception {
        Stack<Double> pila = new Stack<>();

        for (String token : tokens) {
            if (esNumero(token)) {
                pila.push(Double.parseDouble(token));
            } else if (esOperador(token.charAt(0))) {
                if (pila.size() < 2) throw new Exception("Expresión inválida");
                double b = pila.pop();
                double a = pila.pop();
                pila.push(aplicarOperador(a, b, token.charAt(0)));
            }
        }

        if (pila.size() != 1) throw new Exception("Expresión inválida");

        return pila.pop();
    }

    private static boolean esOperador(char c) {
        return c == '+' || c == '-' || c == '*' || c == '/';
    }

    private static int prioridad(char op) {
        if (op == '+' || op == '-') return 1;
        if (op == '*' || op == '/') return 2;
        return 0;
    }

    private static boolean esNumero(String token) {
        try {
            Double.parseDouble(token);
            return true;
        } catch (NumberFormatException e) {
            return false;
        }
    }

    private static double aplicarOperador(double a, double b, char op) throws Exception {
        switch (op) {
            case '+': return a + b;
            case '-': return a - b;
            case '*': return a * b;
            case '/':
                if (b == 0) throw new Exception("División por cero");
                return a / b;
            default: throw new Exception("Operador desconocido: " + op);
        }
    
}
}
