import yt_dlp

playlist_url = "https://youtube.com/playlist?list=PLwX7DWU7qhoYnyKy5t_zke1w23Dy14M3I&si=EtYDeTsTvp8PeZ4V"

ydl_opts = {
    'extract_flat': True,
    'quiet': True,
}

with yt_dlp.YoutubeDL(ydl_opts) as ydl:
    info = ydl.extract_info(playlist_url, download=False)
    entries = info.get('entries', [])

    with open("playlist_titles.txt", "w", encoding="utf-8") as file:
        for index, video in enumerate(entries, start=1):
            if video:
                title = video.get('title', 'بدون عنوان')
                line = f"{index}. {title}"
                print(line)
                file.write(line + "\n")

print(f"\nتم حفظ {len(entries)} عنوان في ملف playlist_titles.txt بنجاح.")