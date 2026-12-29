Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573389;
	b=e7pkRFcOiaYHyPVmZc2MDqaZG3t5JfpiwvX/28KPYG0JKkXVoRosW1tFKLihYj3wrOjq
	 kxIt2i/scSliE4KEEVP1cEyF/PUMHin+pWdb8iigAo0vdf0pakUQ3kpOHv90SH+MYN/ZD
	 56kUU8KUStHXAA2RWOk5av0nBKSSEKtw04D+5BQEjwTTxJjzOzH1Ek7OEqvqPR5UiLj7R
	 /vylDlXeDStb1K8R9Daxbb7VrXePPDcN7Qz1DquPcUYyR/ffm191jH0J5lNHCkp2AO3Mm
	 F2tBu2Ep9+f4atQR22U5yTdxIZhVqEUQVO63zmaauLPFdqAnAoZJ/t7g4Kqn1EEBfTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ecyXZ97jvExbAnyJkLJE1IeCqLvCmNGqJwosf7s+Coo=;
	b=KE2yIIWS0qaPCWp3A2c3cLZR6Jj+9W1mCnZXZN11H9Nvs2lQdgPVhCDbrudF7YlVkdZo
	 4uZs2BLLckyAZ1WDLece79yGKG7n+M980nvUQleWxkbnAKC+tULRJ2DoWOz48GxeyO+/f
	 5KZ38xcXbVGHiI/jsQEEDn3VRsWY5bSEtML6ThxXobeFb7w4Xz5yR7tiofY6Zy7WmLXdK
	 EMnev5QOPRhi7LGxqJJWmlwxDPJ5wkMjm13KjB8OaxAZFrHnA6C4Q8SOqKOjxsYO05wes
	 2pTkeXgHI4LaL/NFFPssEp+JfnGXPRmK/u8djzVrQX4GhL1ZUl0Ucs3VGC1G86IW+cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUpnjMdK;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B80606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 19:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUpnjMdK
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa699ce1cso11012175eec.1
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 11:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573388; x=1799178188; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ecyXZ97jvExbAnyJkLJE1IeCqLvCmNGqJwosf7s+Coo=;
        b=zUpnjMdKHf2uFpDrH3UQL+WuYy25CX6b/n8/ALO+OoHDlwoWaDexgQ8RRM0JAfIjp7
         UkFG2pL23ed9F9ut5lhQimEPOvUzpJXabx8fVnKmhFn3s0S7HigFFPRJn1TlkcfbYLbS
         u+WlAODhAPKAnEjmavrDHiAz1If8w3xcXEgPITWRQC/WCI1EVOQwZk0T8KxuV5pLUYrY
         znaG0/7eE4AecNGWIN2cfUh2Q8vcKh+toj0lKqB+9yGbrayREhU8XzeMdwbVvdbSWQax
         NrLtSWUtcB+PyQ8G+xHoTMOOZ6R8VEgBGRXw5Faa8tu2USlU7Y4+IqY9bLCpQ7sl6qZg
         fFbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573388; x=1799178188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ecyXZ97jvExbAnyJkLJE1IeCqLvCmNGqJwosf7s+Coo=;
        b=EUoqj8ikVAyAaLycn3PDghwIK6FVAjMegbKT1ZhpoKsAog1BO7sRhu5O/RTxSQEwEw
         /18/TuMc7l0ZPOcNdrOnWy9bULeS7urUDfixe7pMM6C3wi1f59ZGeM6c80v4KlkqE8Cq
         pMlMrslk5p1HUk7qPKBa94LuFO6LIib8ySiPjYXXaOS26XS1fMaxSGounvGCME7M5Q0f
         bihZPeTBlRGddQgRV3upJERnip+tWvzFgAfg4gXV5JcrCcysT8nzNqrUq12NGY8R0SGD
         uGsARCfhYFsmNRppbk+pF2pv0IQOxm5Wf8noD5QRgHhW5oFGmG61s9lF1sGE03O+Y0Co
         o0yQ==
X-Forwarded-Encrypted: i=1; AL+hErH1eyTCVUU32P5lC1GnxbbGvXn6Ea3+BMG0rLr9ywvLpesAOQv9vVnzCT1KDG+DQJrRA75ubtjnNc9nyiKGhw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFE1O7bVsT48Ie/DZYyhPYdd7wOD31ih2AYGKhrFd5W30hAKWhb
	iglpWmTe9JPR6sYCGvtXYCMcvT6LYQp+wSmOrS+qU0PrIyylvR/UeNVP
X-Gm-Gg: AZFdTZfXWj8K3ATLDiefk0mphACNFhU2yzJiNHOipCXg9vFAN6ELUVdB6uhuVympgC2
	JXyzayg5aiFjo74aK3Y7dN4guNbisy9jy7DU/r/NqO5A6WKgJAxaxEKP3h5BuzjhoOfq0vapF3z
	QhMnvakJgp+qcJeNGQLkKnXOTl4hR+7f7gPxRd+shgeDbo68369o+Bb07A4lPGu1c4CUpjMqvYy
	uKaV2KuSpBYLc8tvKcPzKI49SYgEjruw1ng6IhXSqwi+VmQqrvTcayKLesTqTyasJt9UQE8Uch7
	Fe+IGXC/uJkaGF+F9zLUpPGjQovXcU66Xpv8WJvSPPLOgLE1NWOHIVNQsggoHmFtCgVl+L3vahm
	uo4LiGWm/fuQJEQgT5zMg8BGLNMZeOgNyAhsdar0NvVCLLU7bc57DjJhV8l1gNj9cut5i3kDyPl
	N+Fav+hJJlqjOvpWHORVk5fZuOjLzzRSomoKiioyFC5er3eZsyq+oxmxGZY1HSjcf31IFcqkuOT
	lxbqB7RZvCN/kHozTK8I0Aej9SL5r1PApcPquJhSAdDIdBhZ87Qf6iHr0ZZd5Jy7pklbge29E+n
	2WscpMHsnLSuEPVOyHlD8lfc69r+6mPeNB1xkDezkT5tqOKwNP3eAEMvT0iLi5i6i5Ezxkq8isG
	QzHOpZOfALCvp0Q==
X-Received: by 2002:a05:7300:7312:b0:386:bc19:6a30 with SMTP id 5a478bee46e88-38b278b98b8mr36037400eec.20.1798573387711;
        Tue, 29 Dec 2026 11:43:07 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm38169039eec.18.2026.12.29.11.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:43:07 -0800 (PST)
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
Subject: [PATCH v6 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 01:12:55 +0530
Message-ID: <20261229194259.3341229-1-wahidzk0091@gmail.com>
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
device which did not come back. Patch 3 is now in the DRM core.

v5: https://lore.kernel.org/r/20261229184237.3310076-1-wahidzk0091@gmail.com
v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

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

 - obj_restore_lock can be used after mutex_destroy() when an object is
   freed after unbind. That is older than this series and is already
   addressed by other patches on the list.
 - Bin Luo's "fix teardown workqueue UAF and unplug BO leak" also releases
   the objects of dropped commands. I will rebase on it if it goes in first.

Tested with KASAN and lockdep in QEMU on virtio-gpu and virtio-gpu-gl, with
failslab failing virtio_gpu_find_vqs() during resume, and with hibernation
without the fault. The lost release was reproduced with a debug patch which
holds back a completion: v4 dropped RESOURCE_UNREF in 3 of 3 runs, this
series in none of 3. The other races closed by 2/4 were not reproduced, and
the UUID, panic, PRIME import and dropped transfer paths are checked by
reading the code only.
