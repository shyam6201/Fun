package fun.repo;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import fun.model.Video;

@Repository
public interface VideoRepository extends JpaRepository<Video, Long> { }

