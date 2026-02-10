package com.example.njuhelper.exception;

import com.example.njuhelper.vo.Response;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(value = TomatoMallException.class)
    public Response<String> handleTomatoMallException(TomatoMallException e) {
        e.printStackTrace();
        return Response.buildFailure(e.getMessage(), e.getCode());
    }

}
