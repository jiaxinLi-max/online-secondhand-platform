package com.example.njuhelper.controller;


import com.example.njuhelper.service.ImageService;

import com.example.njuhelper.vo.Response;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

@RestController
@RequestMapping("/api")
public class ToolsController {
    @Autowired
    ImageService imageService;


    @PostMapping("/images")
    public Response<String> upload(@RequestParam("file") MultipartFile file){
        return Response.buildSuccess(imageService.upload(file));
    }

}