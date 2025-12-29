async function Nr(e) {
    console.log("[borgox PATCH] Skipping osu!Collector auth, going straight to Beatconnect mirror.");
    const a = new AbortController,
        i = H({
            ...e,
            status: O.Fetching,
            abort: () => a.abort()
        });
    
    // Skip osu!Collector, go straight to Beatconnect public mirror: nice auth :D
    return H({
        ...i,
        status: O.Fetched,
        mirror: re.Beatconnect,
        remoteUrl: `https://beatconnect.io/b/${i.beatmapsetId}`,
        filename: void 0
    });
}
