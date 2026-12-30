Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591312;
	b=vgdiq0ej7RMY/RA/VQIOh1flzIjsNAnqWFRIEWpqGgmIo0rdSOlWZRyE3FDd0YkHnHdM
	 EYEsu56CsuC0JpA8k2TaCBqOnJ0K9jNjm/UMcUjTV1+DX7SRpJ5RIw5owO4M64uQ/A16U
	 o7+9mxLli8vhDsGPX9AtRE8hnm1+0vkrgxYW6JdVyqbKNP1GCEwo3FdWj9khJSRpz4FOH
	 zbcl+jyNra7bQ1XpsbilHlj9wUNgwCYlwnHkULlTc5hKOW2LRz28ewvQmyq4MuSr8c9xg
	 sb15SLswfoQxtn8MDbL5kuKOrEgl/CU7QCaRYo9AFRocZP5OhQy4+pHJyC2RUsmuBiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lbcXyyEFO5hjESyjXhPGENF9T15czHnJ7GblBLXVdXc=;
	b=Wyvfvyoev6aAqpOsukJqDqF7gf+326TfBO5lChPzXtjz72WBL/0R//JKd9jkOESGF1ZZ
	 7JMrqoyjhLJFt6dwq23PKsNxrMKD2eqkSV4CzXiTUiwTZ5q8533/Hm71P2gn7Yha28uRe
	 Dxs3pIyab0EQ6pJALpSg/WoYc36yB8cFltWu0kXr3vhatYhgHUbNDOayxCOcObmrAqhzB
	 XGvXshGjbHdlcIz3iDo7dcXpbZoiP7yTItqGC/N+YlrGxADlXyznntJxbJsTRVW64svJK
	 jSym34WiFjwVAH9+ea2G8s51Cso1tNuMTjUxnyhopo9CWmsFqckgzPBquyBYzTZ9/Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JN7dQKpo;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013D1606A335
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 00:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 013D1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JN7dQKpo
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f715e64388so40409045ad.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 16:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798591311; x=1799196111; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbcXyyEFO5hjESyjXhPGENF9T15czHnJ7GblBLXVdXc=;
        b=JN7dQKpoRQM6NNrmTAn9zIkdw8UUZtsDB2UHXllsOgEi+P8j7Ef1JCSCgq558MFryO
         wYoTncNrqJYQnZMi17ZxA1gIZh2MAyJtGcqn9p9ab4YfXVvftg3NX+iuYXD7RE+nToNR
         IfcI6MSyCREWnN/92L0eF1kuir1cDrAej3Rhu/pAgLcenivKsKUUlJ9wv2negyykmTr7
         T07aMK13tjLiVstxVG7n76Zxx7WECYEl0u2D+pfNQgYuirXtHZo0i3iKVp1lUydNF5WV
         4cprUsATrvr8eICnLmxa96WShJiT89oq6x/k0Xu42SkyUhHFYHZz/D8YSxM7/1QfA5c0
         rqsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591311; x=1799196111;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lbcXyyEFO5hjESyjXhPGENF9T15czHnJ7GblBLXVdXc=;
        b=YeSG+gMfNSGj8r3CB2MG+bFx6keGiWqEy5ViRoHNHfsr6FPWALhjn2+PGBtVl5Iy6Y
         O+eAL+W6tM2KD6m2uS8xu23mo0UwyEYpGfuIlMVsocrcKSZZ4tKbRXdTNXhgKI3ttqCR
         OSMN+nD83TamrWjh9nfkHBOzIabPitgicb4W/rFkOQEcIjeUwzIlMLWNV8RnH3IdbgwQ
         zt/20Wi6zeZTN3F8N5bLJVYlU0wU4GOj3FjL3s6/sOLFmhtXcWNUMRqtHClicNJ/i/IF
         cuuAAxT6hUuSSoVku8qQ2VNjndbvXdTeQ2+6N30Y6LEtWCNI8s2KabwRAuCCTYViFMOG
         FyJg==
X-Forwarded-Encrypted: i=1; AL+hErHQu30eZOwF//G7rFJbfhvXY8ZxBNQ5YrvLeoqOr40RZU84p/RZHzVyufeh/QmGaD7Q3cdbPolfeOv8Hr7v+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHiSmHzcn0PJ0JdNhkciUFNmbtpkIsVzsxdMXMCNLaRGOED6cDR
	6BueBPijkHoJ9ipOc7jjnobhiT1gCTYp4G50QMXVJlRuhFuxfN0CWjpf
X-Gm-Gg: AZFdTZe7SDX5sKF+I+oDPwyoORCHQlrQOnfvTFzNY+PNXA5sYD7onBx/2xMMXWXaFCt
	21xt3bb9FXWxBlFksV7MwBpCrL2OUBDraSP4jv/kIUQfPbYP5TWLur3Xtz49CF6YzsW0wfybPYj
	QUsyfe+XEASIyjdk1c/CRuVh8CeN0viMr19rz1DHY9M8sLPAutrxnAoPv37aZXzQG5O8tnYssaW
	0NhpVUoSwUdRsfeCIJ9kShR/pVWuMeyx8xpQqVUh8Lsl6A1f+irY9Qm1mRm0bZaHJNCgxa+SP57
	JQg9Lw6CE8pvRBY+oZXm1xNzjHyA1D6dgsKdLqJak3h25kHDFJW0eNWjiqO+3UK4/qmDhQZs8Yy
	r0l/FoGQdQdAfjBcPLLEflXbI4dx3WRg/4mSywK7geF2FJApQhahYiBGmzQmxse5uE3vFtvfBAB
	ae48im6DfOepEwZ5zJ2QDFHHp+6mqLR4PWGIWfJEw1tWSy2SOP6guhMbLVnaTGUS02FzNHh9fTE
	svCd4mmGlgnMcjQIWdEUeiZLT+a3tqgWKtNEXtn0Qg+iPn67hpbH2Pvthx8fOu+z1KUWkIT/BOS
	y3MXzOZxNaglnXVWzKSz1RCUUAf2Q465a10phqeqPIUNyuYPz9+OUDczpsYqzwXmCHnSJZZ3dlm
	D9+nY0kNQS1ofm8hN/p4bbp877E3mBv31kA==
X-Received: by 2002:a17:90b:17c5:b0:3bb:f479:e25e with SMTP id 98e67ed59e1d1-3bbf479e3camr15692232a91.4.1798591310954;
        Tue, 29 Dec 2026 16:41:50 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0993963sm2669604a12.3.2026.12.29.16.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:41:50 -0800 (PST)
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
Subject: [PATCH v10 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 06:11:37 +0530
Message-ID: <20261230004141.3556022-1-wahidzk0091@gmail.com>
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

v9: https://lore.kernel.org/r/20261229225139.3461470-1-wahidzk0091@gmail.com
v8: https://lore.kernel.org/r/20261229215320.3412961-1-wahidzk0091@gmail.com
v7: https://lore.kernel.org/r/20261229205106.3376485-1-wahidzk0091@gmail.com
v6: https://lore.kernel.org/r/20261229194259.3341229-1-wahidzk0091@gmail.com
v5: https://lore.kernel.org/r/20261229184237.3310076-1-wahidzk0091@gmail.com
v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

Changes since v9:

 - 3/4: discard the state through a new DRM helper instead of reaching into
   mode_config from the driver.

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

 - Other drivers keep the suspended state after a failed resume too. They
   can call the helper added by 3/4, left to a separate series.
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
