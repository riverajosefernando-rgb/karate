package com.qa.karate.model;

import lombok.Data;

@Data
public class PostRequest {

    private String title;
    private String body;
    private int userId;

}