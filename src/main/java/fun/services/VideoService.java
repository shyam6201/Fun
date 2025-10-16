package fun.services;

import java.io.IOException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import fun.model.Video;
import fun.repo.VideoRepository;

@Service
public class VideoService {
    
    @Autowired
    private VideoRepository videoRepository;

    public Long saveVideo(MultipartFile file) throws IOException {
        Video video = new Video();
        video.setName(file.getOriginalFilename());
        video.setContentType(file.getContentType());
        video.setData(file.getBytes());
        Video savedVideo = videoRepository.save(video);
        return savedVideo.getId();
    }
    
    public Video getVideo(Long videoId) {
        return videoRepository.findById(videoId)
                .orElseThrow(() -> new RuntimeException("Video not found with ID: " + videoId));
    }

    
    public List<Video> getAllVideos() {
        return videoRepository.findAll();
    }


}

