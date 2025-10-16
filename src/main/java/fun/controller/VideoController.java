package fun.controller;

import java.io.ByteArrayInputStream;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.InputStreamResource;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import fun.model.Video;
import fun.services.VideoService;

@RestController
@RequestMapping("/api/video")
@CrossOrigin("*")
public class VideoController {
    
    @Autowired
    private VideoService videoService;

    @PostMapping("/upload")
    public ResponseEntity<Map<String, Object>> uploadVideo(@RequestParam("videoFile") MultipartFile file) {
        try {
            Long videoId = videoService.saveVideo(file);
            Map<String, Object> response = new HashMap<>();
            response.put("message", "Video uploaded successfully");
            response.put("id", videoId);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Collections.singletonMap("error", "Upload failed: " + e.getMessage()));
        }
    }
    
    
    @GetMapping("/play/{videoId}")
    public ResponseEntity<InputStreamResource> playVideo(@PathVariable Long videoId) {
        try {
            // Fetch video entity from the database
            Video video = videoService.getVideo(videoId);

            // Convert byte array to InputStreamResource for proper streaming
            InputStreamResource resource = new InputStreamResource(new ByteArrayInputStream(video.getData()));

            return ResponseEntity.ok()
                    .contentType(MediaType.parseMediaType(video.getContentType())) // Use stored content type
                    .contentLength(video.getData().length) // Set content length
                    .body(resource);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).build();
        }
    }

    @GetMapping("/videos")
    public ResponseEntity<List<Video>> getAllVideos() {
        List<Video> videos = videoService.getAllVideos();
        return ResponseEntity.ok(videos);
    }



}

