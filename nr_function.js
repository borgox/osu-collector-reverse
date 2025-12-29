async function Nr(e) {
    const a = new AbortController,
        i = H({
            ...e,
            status: O.Fetching,
            abort: () => a.abort()
        }),
        n = `https://osucollector.com/api/dl/${i.beatmapsetId}`,
        t = await fetch(n, {
            headers: await oo()
        });
    if (!t.ok) return t.status === 401 ? H({
        ...i,
        status: O.Failed,
        error: `${t.status} - ${t.statusText} - ` + await t.text()
    }) : (fetch(`https://osucollector.com/api/dl/${i.beatmapsetId}/requestCache`, {
        method: "POST"
    }), H({
        ...i,
        status: O.Fetched,
        mirror: re.Beatconnect,
        remoteUrl: `https://beatconnect.io/b/${i.beatmapsetId}`,
        filename: void 0
    }));
    const o = await t.json();
    return H({
        ...i,
        status: O.Fetched,
        mirror: re.OsuCollector,
        remoteUrl: o.url,
        filename: o.filename
    })
}