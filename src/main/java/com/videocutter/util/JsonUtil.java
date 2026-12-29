package com.videocutter.util;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonObject;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

public class JsonUtil {
    
    public static final int SC_UNPROCESSABLE_ENTITY = 422;
    private static final Gson gson = new GsonBuilder().setPrettyPrinting().create();
    
    // Send JSON response
    public static void sendJsonResponse(HttpServletResponse response, Object data) throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        out.print(gson.toJson(data));
        out.flush();
    }
    
    // Send success response
    public static void sendSuccess(HttpServletResponse response, String message) throws IOException {
        JsonObject json = new JsonObject();
        json.addProperty("success", true);
        json.addProperty("message", message);
        sendJsonResponse(response, json);
    }
    
    // Send success with data
    public static void sendSuccessWithData(HttpServletResponse response, String message, Object data) throws IOException {
        JsonObject json = new JsonObject();
        json.addProperty("success", true);
        json.addProperty("message", message);
        json.add("data", gson.toJsonTree(data));
        sendJsonResponse(response, json);
    }
    
    // Send error response
    public static void sendError(HttpServletResponse response, String message) throws IOException {
        JsonObject json = new JsonObject();
        json.addProperty("success", false);
        json.addProperty("error", message);
        sendJsonResponse(response, json);
    }
    
    // Send error with status code
    public static void sendError(HttpServletResponse response, String message, int statusCode) throws IOException {
        response.setStatus(statusCode);
        JsonObject json = new JsonObject();
        json.addProperty("success", false);
        json.addProperty("error", message);
        sendJsonResponse(response, json);
    }
    
    // Convert object to JSON string
    public static String toJson(Object object) {
        return gson.toJson(object);
    }
}