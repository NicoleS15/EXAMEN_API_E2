package petstore;

import com.intuit.karate.junit5.Karate;

class OrderLifecycleRunner {
    @Karate.Test
    Karate testOrderLifecycle() {
        return Karate.run("OrderLifecycle").relativeTo(getClass());
    }
}
