Future<String> downloadVideo() async {
    print("Bắt đầu tải video...");

    await Future.delayed(Duration(seconds: 3));
    return "Video_Full_HD.mp4";
}

void main() async {
    print("1. Mở ứng dụng");

    // String video = await downloadVideo();
    Future<String> video = downloadVideo();

    print("2. Đã tải xong: $video");
    print("3. Bắt đầu phát video");
}