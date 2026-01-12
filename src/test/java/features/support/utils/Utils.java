package features.support.utils;

import java.util.UUID;
import java.util.Random;

public class Utils {

    /**
     * Gera um username único
     * Exemplo: Usuario_a1b2c3d4
     */
    public static String gerarUsername() {
        return "Rodrigo_" + UUID.randomUUID().toString().substring(0, 4);
    }

    /**
     * Gera uma senha no formato:
     * Senha + número aleatório (0 a 998) + @
     * Exemplo: Senha482@
     */
    public static String gerarSenha() {

        Random random = new Random();

        // Gera número aleatório entre 0 e 998
        int numero = random.nextInt(9999);

        String senha = "Senha" + numero + "@";

        return senha;
    }
}