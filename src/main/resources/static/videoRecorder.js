var app = angular.module('videoApp', []);

app.controller('VideoController', function($scope, $http, $sce) {
	$scope.videoBlob = null;
	$scope.videoUrl = null;
	$scope.uploadedVideoUrl = null;
	let mediaRecorder;
	let recordedChunks = [];

	/*$scope.startRecording = function() {
		navigator.mediaDevices.getUserMedia({ video: true, audio: true })
			.then(stream => {
				document.getElementById('videoPreview').srcObject = stream;
				mediaRecorder = new MediaRecorder(stream);

				mediaRecorder.ondataavailable = event => {
					if (event.data.size > 0) {
						recordedChunks.push(event.data);
					}
				};

				mediaRecorder.onstop = () => {
					$scope.videoBlob = new Blob(recordedChunks, { type: 'video/webm' });
					recordedChunks = [];
					$scope.videoUrl = URL.createObjectURL($scope.videoBlob);
					$scope.$apply();
				};

				mediaRecorder.start();
			})
			.catch(error => console.error("Error accessing camera: ", error));
	};

	$scope.stopRecording = function() {
		mediaRecorder.stop();
	};*/
	
	
	
	$scope.isRecording = false;
$scope.isPaused = false;

// $scope is like variable
$scope.startRecording = function() {
    navigator.mediaDevices.getUserMedia({ video: true, audio: true })
        .then(stream => {
            document.getElementById('videoPreview').srcObject = stream;
            mediaRecorder = new MediaRecorder(stream);

            mediaRecorder.ondataavailable = event => {
                if (event.data.size > 0) {
                    recordedChunks.push(event.data);
                }
            };

            mediaRecorder.onstop = () => {
                $scope.videoBlob = new Blob(recordedChunks, { type: 'video/webm' });
                recordedChunks = [];
                $scope.videoUrl = URL.createObjectURL($scope.videoBlob);
                $scope.$apply();
            };

            mediaRecorder.start();
            $scope.isRecording = true;
            $scope.isPaused = false;
            $scope.$apply();
        })
        .catch(error => console.error("Error accessing camera: ", error));
};

$scope.pauseRecording = function() {
    if (mediaRecorder && $scope.isRecording && !$scope.isPaused) {
        mediaRecorder.pause();
        $scope.isPaused = true;
        $scope.$apply();
    }
};

$scope.resumeRecording = function() {
    if (mediaRecorder && $scope.isPaused) {
        mediaRecorder.resume();
        $scope.isPaused = false;
        $scope.$apply();
    }
};

$scope.stopRecording = function() {
    if (mediaRecorder && $scope.isRecording) {
        mediaRecorder.stop();
        $scope.isRecording = false;
        $scope.isPaused = false;
        $scope.$apply();
    }
};


	/*$scope.uploadVideo = function() {
		if (!$scope.videoBlob) {
			alert("No video recorded!");
			return;
		}

		let formData = new FormData();
		formData.append("videoFile", $scope.videoBlob, "recorded_video.webm");

		$http.post("api/video/upload", formData, {
			headers: { 'Content-Type': undefined }
		}).then(response => {
			alert("Video uploaded successfully! Video ID: " + response.data.id);
			$scope.uploadedVideoUrl = "api/video/play/" + response.data.id;
			$http.get('api/video/videos').then(response => {
				$scope.videos = response.data;
			}).catch(error => {
				console.error('Error fetching videos:', error);
			});
			
		}).catch(error => {
			console.error("Upload failed: ", error);
		});
	};

	  $scope.loadVideo = function(videoId) {
		  $scope.uploadedVideoUrl = "api/video/play/" + videoId;
	  };*/
	  
	  
    $scope.videos = [];
    $scope.uploadedVideoUrl = null;
     let currentVideoElement = null;

    $scope.uploadVideo = function() {
        if (!$scope.videoBlob) {
            alert("No video recorded!");
            return;
        }

        let formData = new FormData();
        formData.append("videoFile", $scope.videoBlob, "recorded_video.webm");

        $http.post("api/video/upload", formData, {
            headers: { 'Content-Type': undefined }
        }).then(response => {
            alert("Video uploaded successfully! Video ID: " + response.data.id);
            $scope.loadAllVideos(); 
        }).catch(error => {
            console.error("Upload failed: ", error);
        });
    };

    
    $scope.loadAllVideos = function() {
        $http.get("api/video/videos").then(response => {
            $scope.videos = response.data.map(video => ({
                id: video.id,
                url: $sce.trustAsResourceUrl("api/video/play/" + video.id)
            }));
        }).catch(error => {
            console.error("Error fetching videos:", error);
        });
    };
    
      $scope.playSelectedVideo = function(videoId, event) {
        // Stop all playing videos
        if (currentVideoElement) {
            currentVideoElement.pause();
            currentVideoElement.currentTime = 0;
        }

        // Update the main video player
        $scope.uploadedVideoUrl = $sce.trustAsResourceUrl("api/video/play/" + videoId);
        
        // Store the clicked video as the active one
        currentVideoElement = event.target;
    };

    $scope.playVideo = function(videoId) {
        $scope.uploadedVideoUrl = $sce.trustAsResourceUrl("api/video/play/" + videoId);
    };

    $scope.loadAllVideos();
	  
	  
});
