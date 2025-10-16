<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Video Recorder</title>
<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Bootstrap JS (optional, if you need Bootstrap's JavaScript features) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script
	src="https://ajax.googleapis.com/ajax/libs/angularjs/1.8.2/angular.min.js"></script>
<script src="videoRecorder.js"></script>
</head>
<body ng-app="videoApp" ng-controller="VideoController">
    <h2>Record Video</h2>
    <video id="videoPreview" autoplay></video>
    <br>
    <button ng-click="startRecording()" ng-disabled="isRecording">Start Recording</button>
    <button ng-click="pauseRecording()" ng-disabled="!isRecording || isPaused">Pause</button>
    <button ng-click="resumeRecording()" ng-disabled="!isPaused">Resume</button>
    <button ng-click="stopRecording()" ng-disabled="!isRecording">Stop Recording</button>
    <button ng-click="uploadVideo()" ng-disabled="!videoBlob">Upload Video</button>

    <h2>Preview</h2>
    <video ng-if="videoUrl" ng-src="{{videoUrl}}" controls></video>



	<!-- <h2>Play Uploaded Video</h2>

	Main Video Player
	<video ng-if="uploadedVideoUrl" ng-src="{{uploadedVideoUrl}}" controls></video>

	<h3>Uploaded Videos</h3>

	Show all videos in video tags
	<div ng-repeat="video in videos">
		<video width="320" height="240" controls
			ng-click="playVideo(video.id)">
			<source ng-src="{{'api/video/play/' + video.id}}" type="video/webm">
		</video>
	</div> -->

	<h2>Video Player</h2>

<!-- Main Video Player -->
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <video id="mainPlayer" ng-if="uploadedVideoUrl" ng-src="{{uploadedVideoUrl}}" controls autoplay class="img-fluid rounded shadow"></video>
        </div>
    </div>
</div>

<h3 class="text-center mt-4">Uploaded Videos</h3>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-10">
            <div class="row">
                <div class="col-md-3 mb-3" ng-repeat="video in videos">
                    <video width="100%" controls muted ng-click="playSelectedVideo(video.id, $event)" class="rounded shadow">
                        <source ng-src="{{'api/video/play/' + video.id}}" type="video/webm">
                    </video>
                </div>
            </div>
        </div>
    </div>
</div>



</body>
</html>
