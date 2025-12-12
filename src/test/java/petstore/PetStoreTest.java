package petstore;

import com.intuit.karate.junit5.Karate;
import org.junit.jupiter.api.DisplayName;

/**
 * Test Runner para las pruebas de la API PetStore usando Karate
 *
 * Este clase ejecuta todos los escenarios definidos en petstore.feature
 * Utiliza JUnit5 y Karate Framework 1.4.0
 *
 * Requisito: Amazon Corretto 11 o superior
 */
@DisplayName("PetStore API Tests")
public class PetStoreTest {

    /**
     * Ejecuta todos los escenarios de petstore.feature
     *
     * @return Karate test instance
     */
    @Karate.Test
    Karate testPetStore() {
        return Karate.run("petstore").relativeTo(getClass());
    }
}

