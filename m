Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584709;
	b=PJYDlqDUlFPwCslnZJrTVPGhl6iFnDutUVLy4OjJpYpaI6tACU7Khu+Y4v16PLTIClfO
	 zZRiFPeiFK+/x4c60hPXJ6SzZLFw7M5Tf8CRTL0sziGOKCWQ35AouDR9URtxkDpL3+W70
	 2gZXQFmidoZHhS1h45ThVSSp9fkNJfxUEQLoKIP+I322T/ctv+yqRZTxLZq+PLwhgzWnN
	 J6ZVftST1gZNmADobpsj/ThnGLiq0Mncudx5zglr7K7/EGBwpm/kcOkE4I5p2VfbM+Wkl
	 kaOmgW0yXEi5Nxk21O/1XATcRpR91Y6iFQAlm1O3x5w6aHJNhH1oPSvY9eJqUhLMRGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g06tW1zut4aXiCwJG18lX/1+e9l0rroRUVsT5ySPY+c=;
	b=TbOB0lHfKKpY6BvvPBfJg88+uCuFGw9wJSVLrYjme4SmCvI6rkIxCa/PTLmxLpcXwjOb
	 UowrIkVXUhoKEL5PiMQyqnWj76HIjgZJuMqpV4hYf0Of2bJrcmm46N8PuE1DnAZv0Kcgj
	 TMgxgL1Edl6/2qafP3PffxDyhQJeqwdrX6HJh+xBnlZ6CW8jVgefwzbAVHrxESWCLnfyY
	 C5s9TfPFuGvCE3aVJ8GuyLa5ndauMjuLJfpLkQ7gLTsOl+G0o9VkLaG74mrvguuSCUOYD
	 gHS4xd3L0JH5YMzoXHDH3CyHGZMhpZFgSnnvEqVwDHwGhh830Xvdmvat9nqTDchnDhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nblLqhuW;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE238606A68E
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE238606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nblLqhuW
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso2108683a12.3
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 14:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584708; x=1799189508; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g06tW1zut4aXiCwJG18lX/1+e9l0rroRUVsT5ySPY+c=;
        b=nblLqhuW0gcslAmVLHLTKZlJVMkpBTExAFYaQVPtgTlFZpiq5/NRYpGyQuPq67tVzy
         PKZZwpo+c9MjQfjKx0czf1WzKHZTJM1rTssYagcStjeUq1eqrjEJSh6rkZvYatOZv9Hu
         xXrUBVoYVf78gNAPdc1iDDSG16oe+EhJoY0lvE4cX5ihLVDLbAi/LyNlR3lu6Agy/grX
         iknLkweGxQnJMdfqC/IinFRjFlxvbWOaAJ5hoqsk0BoiUGCi1t6qYRdvOzfldhiQASyx
         0ZhSFeb3nkmUPuVzoLE7pkLOnIKIWxZfrUjPf45INPLnwoXYQZdcRgEesnIDOA0MHET4
         24Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584708; x=1799189508;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g06tW1zut4aXiCwJG18lX/1+e9l0rroRUVsT5ySPY+c=;
        b=m8zqj1dz+7M1v0LZaZ2g8XqB53VMiF/u0h7spUq58O92jxXS/rcS1fK31ZYkh4228E
         uWp9oGQ/9ksDo34RbBNPaupk654vVj/JavehVI3aWcp6PXPKdBFig7z9oZx5m9DUPvK4
         ra1qmMRvt1dbip9v3RNbv3XjF++l9xtQunkUyPh42dbYv5XklQIaoGtMCX0P7uQ6s71y
         7UhNVVkG9a3BFhpjF3ZVj3Bv0Rl0wqIYIiu59YKdX7LDr2lWmbXsIcyveHXGBe/65gWN
         S6N0sz8n3YvM4mALmP9Dw/8eBMVlj8XKitkQbxeLNH3B/90eRhbshz4iAQtUeUNLciSS
         sYxw==
X-Forwarded-Encrypted: i=1; AL+hErHi5rxKqEWfth/XhvyeNnkEnt94gCzomT3YxJFLpXxcEWW3Y+grs0dVNB6DvpMqv6wyYS+BFscPa1sXisewmw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG3CVZWvKnyoBar4WD5UWXKSzqkcuaDIkVhYyiqqMKzB72BOCM5
	Uza2V3irQ3S5J9eSnKsNg2EoKACv+hGJfkDwVomsejoHdl9/WAK4xV7g
X-Gm-Gg: AZFdTZf722f7Y8fVcGhcNDDfExtIQggl1GPI62a/yu9yJ6lLta8eFXevX3OUzquiFog
	XC58XUN+IWvetLYQYypnNW8/7AmWHtyCI9QIFRH+YPbl+CYcMUbDwouR3a3wTtgUA9bQwb8kG2T
	Zx0SIW46g4hU5T94qyiVwmO82bvuwEevsd8S08xpV35edm1q3WlCHcVZWu16pmj1UhYMq47lxXw
	EXVdiHg8p9EMojncdUZJ1aWhBrZ8QRv4cw/xnpBEVLL3GN5nwseJDdySYVrjeNRSxspiia6BmTZ
	FozbaMJwsmft+EM5muEnLd4AsFqbO1KkuP35/+M8OLw7nqB3ClCsqH5aqgGWDIjAVMyIHpC7ryN
	U5f0lhbz2fDdE3n9j+unwb3rikkGmNcxIsAFYbhhCOpnbABZtxBJHsUsw3Uyq9aydqXETBwQG8S
	DGQZcerbKRV0FNHTOyXr58j+KxNrdcgY0co9+wnWZuB7RfgVlSVIKsF+Ce6UttS37VlX5oJKyjA
	ZpYabQjomU3zXRoLcwK4gar6T2W6JlOMfr20b2jZ3mXokIecoe09BKr6GUNBzbqo3r8+B+K8zIF
	MSQMzy6nsgLFYQF7rREmKuEDxJjdY25yyzmiNH/t2uT7XndF0qPN9MVZvMpawE4AX92z5BZXJ9W
	3OUNJv8lIn/sNctrlRCOucBzTPdbMhNj4rw==
X-Received: by 2002:a17:90b:1a8b:b0:3bb:a838:3e3c with SMTP id 98e67ed59e1d1-3bbbae4f788mr18846580a91.0.1798584708058;
        Tue, 29 Dec 2026 14:51:48 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm47483088a91.3.2026.12.29.14.51.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:51:47 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v9 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 04:21:35 +0530
Message-ID: <20261229225139.3461470-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Patch 1 is the v3 patch, extended. A resume which fails leaves the driver
bound with pointers to freed virtqueues, which an unprivileged client of
the render node can then use. Patches 2 and 3 fix older problems on the same
path which the reviews of v3 pointed out. Patch 4 makes the ioctls fail on a
device which did not come back. Patch 3 is in virtio-gpu again.

v8: https://lore.kernel.org/r/20261229215320.3412961-1-wahidzk0091@gmail.com
v7: https://lore.kernel.org/r/20261229205106.3376485-1-wahidzk0091@gmail.com
v6: https://lore.kernel.org/r/20261229194259.3341229-1-wahidzk0091@gmail.com
v5: https://lore.kernel.org/r/20261229184237.3310076-1-wahidzk0091@gmail.com
v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

Changes since v8:

 - 3/4: release the state in virtio_gpu_remove() again. The core version
   made a resume after unplug fail, which amdgpu relies on, and could warn
   after drm_dev_unregister().
 - 4/4: test ctrlq.stopped instead of the virtqueue pointer, and fail
   mmap() of VRAM blobs too.

Changes since v7:

 - 1/4, 2/4: clean up a dropped command before drm_dev_exit(), so that
   deinit cannot delete the virtqueues under it.
 - 3/4: take suspend_state with xchg() in both places, as not every resume
   is serialized against unregistration.

Changes since v6:

 - 1/4: if a capset request is dropped after its cache entry was added,
   return the error and stop using the entry.
 - 3/4: release the state in drm_modeset_unregister_all() instead of
   drm_atomic_helper_shutdown(), which not every driver calls. The Fixes
   tag now names the commit which added the reference. New title.
 - 4/4: fail modesets which use no plane too, and check handles opened on
   imported buffers.

Changes since v5:

 - 2/4: check for free space under RCU, not under the queue lock.
 - 3/4: release the suspended state in drm_atomic_helper_shutdown(), so
   that it is not left to each driver.
 - 4/4: fail display updates and dma-buf exports too.

Changes since v4:

 - 1/4: sync a dropped transfer through the drm_device's parent, as
   vgdev->vdev may be gone after unbind.
 - 2/4: wait for the workers before a queue is stopped. v4 could lose the
   release of a resource on a normal suspend.
 - 2/4: wait for running kicks before the device reset, not after it.
 - 2/4: drop the unlocked looks at the virtqueue pointers which a stopped
   queue covers, and make virtio_gpu_wait_queue() static.
 - 4/4: fail opening a buffer handle too.

Changes since v3:

 - 1/4: a resume which failed now stays failed. v3 let a later suspend and
   resume bring the device back, although the guest and the host no longer
   agreed about which resources and contexts existed.
 - 1/4: end the waits of dropped commands. mmap() of a blob slept forever
   and blocked the next suspend. A UUID request would do the same.
 - 1/4: do not cache a capset which can never become valid, give the pages
   of a dropped transfer back to the CPU, keep the panic handler out of the
   missing virtqueues.
 - 2/4, 3/4, 4/4: new.

Not handled here:

 - Other drivers keep the suspended state after a failed resume too. Fixing
   that in the core has to allow for a resume after unplug, and belongs in
   a separate series.
 - obj_restore_lock can be used after mutex_destroy() when an object is
   freed after unbind. That is older than this series and is already
   addressed by other patches on the list. Such an object can also still
   kick the deleted virtqueue, which is as old.
 - Bin Luo's "fix teardown workqueue UAF and unplug BO leak" also releases
   the objects of dropped commands. I will rebase on it if it goes in first.

Tested with KASAN and lockdep in QEMU on virtio-gpu and virtio-gpu-gl, with
failslab failing virtio_gpu_find_vqs() during resume, and with hibernation
without the fault. The lost release was reproduced with a debug patch which
holds back a completion: v4 dropped RESOURCE_UNREF in 3 of 3 runs, this
series in none of 3. The other races closed by 2/4 were not reproduced, and
the UUID, panic, PRIME import, dropped transfer and dropped capset paths are
checked by reading the code only.
