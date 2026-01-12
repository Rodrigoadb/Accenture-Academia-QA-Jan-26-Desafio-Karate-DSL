package features; //define onde o runner Java está.

import static org.junit.jupiter.api.Assertions.assertEquals;
import org.junit.jupiter.api.Test;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;

//classe java que dispara os testes
class KarateTest {

    @Test
    void testParallel() {
        Results results = Runner
                .path("classpath:features") //Diz ao Karate: “Execute todos os .feature que estão no pacote features”
//              .tags("@usuarioCriadoComSucesso,@usuarioerro")
 //              .tags("@token")
                .tags("@deletaUsuario, @erroDeletarUsuario")
//
   //                .tags("@listarLivros")
   //              .tags("@associarLivroComSucesso")
//                .outputCucumberJson(true)
                .parallel(5); //utiliza 5 usuários para realizar os testes
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }

}
