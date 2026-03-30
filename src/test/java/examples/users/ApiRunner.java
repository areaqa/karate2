package examples.users;

import com.intuit.karate.junit5.Karate;

class ApiRunner {
    
    @Karate.Test
    Karate testUsers() {
        return Karate.run("api").relativeTo(getClass());
    }    

}
