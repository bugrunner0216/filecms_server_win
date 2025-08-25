package com.nineshadow.arch.utils;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;

/**
 * *@Class:  HttpUtils
 * *@author: xkn
 * *@create: 2023-05-09 15:29
 **/
public class HttpUtils {
    public static String doPostJson(String url, String jsonBody) {
        HttpURLConnection connection = null;
        BufferedReader reader = null;
        try {
            // 创建连接
            connection = (HttpURLConnection) new URL(url).openConnection();
            connection.setRequestMethod("POST");
            connection.setRequestProperty("Content-Type", "application/json");
            connection.setDoOutput(true);

            // 发送请求体数据
            byte[] requestBody = jsonBody.getBytes(StandardCharsets.UTF_8);
            connection.setRequestProperty("Content-Length", String.valueOf(requestBody.length));
            connection.getOutputStream().write(requestBody);

            // 读取响应数据
            int statusCode = connection.getResponseCode();
            if (statusCode != HttpURLConnection.HTTP_OK) {
                throw new RuntimeException("HTTP请求异常，响应状态码为：" + statusCode);
            }
            reader = new BufferedReader(new InputStreamReader(connection.getInputStream(), StandardCharsets.UTF_8));
            StringBuilder responseBuilder = new StringBuilder();
            String line;
            while ((line = reader.readLine()) != null) {
                responseBuilder.append(line);
            }
            return responseBuilder.toString();
        } catch (IOException e) {
            throw new RuntimeException("HTTP请求异常", e);
        } finally {
            // 关闭连接和流
            if (reader != null) {
                try {
                    reader.close();
                } catch (IOException e) {
                    e.printStackTrace();
                }
            }
            if (connection != null) {
                connection.disconnect();
            }
        }
    }
}
