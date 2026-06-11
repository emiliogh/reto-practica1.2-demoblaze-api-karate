package demoblaze;

import com.intuit.karate.junit5.Karate;

class DemoblazeTest {

    @Karate.Test
    Karate testDemoblazeApi() {
        return Karate.run("demoblaze").relativeTo(getClass());
    }
}
