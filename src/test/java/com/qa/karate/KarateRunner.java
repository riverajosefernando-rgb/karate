package com.qa.karate;

import com.intuit.karate.junit5.Karate;

class KarateRunner {

    @Karate.Test
    Karate runTest() {
        return Karate.run("classpath:features/getPost.feature");
    }

}