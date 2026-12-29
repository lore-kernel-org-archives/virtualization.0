Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581210;
	b=oB6l+nxNfrV1yHme16CP6OSPWM8XswCf8emP8JCvV/wa6Xv7fXk8Qei+TLF1D6OXFy2g
	 r+NdNaotzl/6KoZ7qjeDwD6lppTwApfFn+ayNFZZJmo44lzsL3VhI7a7yCtrf7MP9id4j
	 shJ+hv6XxPvpVTRWjFSA7xWy170RjdN0t2YZrwDjXkNYNVsRXyks5i0476KVTZsbFRTEJ
	 VxxvH2T9kpiTN64Uuz0dmFaQQfz+jzmhMzc1fO/eYpgbh9S7H4oOWXHVEbP2UoWtLDTn1
	 x6DXvK8GoA9w/tGD7/0ecc+Ukf2QmtKPY+bxWYma9c8KT8r5lzYDSnwYg56rN/EFrUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zoHLJZQLI7Af6kb4G9t3l43cUZDHjqyEauZoa/ZJt8E=;
	b=bEvTiSo99vIaSqsJ3vxEKTPB7DwQ5B328zU4llg4jxphFT5dXQEuaNadOfahv7fnveM+
	 aUiREN46+vRqjl7ylORVij0bcq8gK1MnroNH8ht2u7cKZoCjGC58jpmLcGoRJ++LDWvNF
	 nD2UwTbxs3NZuAkGOHhUKykzkgMbnPOCqN4kj4uH2K0oAW2qK/kuUKqjm83MFgqWXf0Lq
	 qxUh5NcijVRwpXqppIx0TUah1Yfw30ofykuLEAjSG6ZxDkCMouS4CqAdg+bweihm4qnb2
	 Dy4Jc0ef0oMO+uXIRdtSJiqiuQXS/NAFUWIcNCkp2p+Uxmdo8BsHIKrU+OzqwfL9vbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDTapnaL;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46F1606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 21:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDTapnaL
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso12605151eec.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 13:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798581209; x=1799186009; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zoHLJZQLI7Af6kb4G9t3l43cUZDHjqyEauZoa/ZJt8E=;
        b=rDTapnaLSU7HgXujXq5fdsOfFaVBKc3QOcW2lSlDad7U3sAnmYHg/w8mXlmGVjQi9S
         I8KKdTA+aWSK0blF4px5XVceXg1uqNPQeSWXeyys1VnhMqqZRP4a/uz6LZNofMeCKs/k
         1EcAV02OAoHEg1uReO9ruUvdQf9Y6Q1gSOFy+0NRAM1ec540P/lUHtyC9MADJS1S2lMr
         6kjd/tGffE5LJQoMJWoB5XF4uXCqfERaARSN1n/eBdYq2vMAI8/hkglECSyYZa4+L1it
         ofi4dhqrz/iqSET4rcEoP7Cvfy6YvblCOzcEn6ULRj+Z8UACwls3YKvqvT54dgFDUWH8
         458g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581209; x=1799186009;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zoHLJZQLI7Af6kb4G9t3l43cUZDHjqyEauZoa/ZJt8E=;
        b=ktBvPMm49TkhXFklYB+lPA2WD1plYwtk4u7n3QbGpLgHCaYD8iP60yrmn6Y90X37+Z
         5dnrXYP2YUl4v5iH7aDYiUQTdHCjbhXTtm+9PF/ecMa+8w8oJqr3ahY/VRFwivmWkVvo
         oLey1vA4muIgqU0r/j1XMt7OQ5Wq8ZdWMBH7X5LH5SqxBlYFcZN12fIOHGfLH7DdafUA
         jIuR5POjg3ijqowHA8c8rqT65V84hHp5aecGRoc8D3NkIze4O4PFm/bHy5tNzDTGtblF
         qwfQazUAkRD+Jp6RVaJ5NhezJysfJ89UCX9nV59s+RC4DWx/pM9ZsWkFekIPROP8NhDF
         87rw==
X-Forwarded-Encrypted: i=1; AL+hErHC8Rer4Ey2gts2B4t8ZXBEnx3JPW/z2vaWtp3q72XQt2c4SyWPrOTp6i5cHzziNo4cIPq9psVFDJctLXyj3A==@lists.linux.dev
X-Gm-Message-State: AB4q+uH5VYWutspS1q1M3TsLQYvGe5DuJCWyJHaHMaTf2eE60kT7DUVf
	WrjOF5ERVI5OgVEMeToxLuRHT9c7mknEl7DhOwWjnUuPLDKkJnSYctud
X-Gm-Gg: AZFdTZcxAY0My59MnHf162SW75/Ox/w6vTPLwlpWWXG0NP2+NaHND529+qwaeTCT69Z
	6kYaDwRw+aR5L5bPCoIuJ5pI3/5eOFDCmtlTS0qf5zYSafD64e6CUMUnzyA4kzC5ZhkfwhnNVI3
	8DHKwpPvjWqUoq9Yjz2gGB/w8jbjogwEGTNXFGTXFH/7Gc3lOsXQwvELmTPUqlY5cOurNjEOHJR
	rgf+wxEbCPsQ7x6Nh5ZVL90IbuNvIAAqYWUbl7haX2/qlQLujBLE7hz/HlzWDd2nFIXKZKkASem
	NmLIh6NppoeuWg48axsr3ovSg4j1hfSqB9EVn7DX1leRZoak1ZlabJpgJNUPRUxTdmgoe5nZlXr
	tlX43edT0pHWuI+JrRG4j1yKDq3ZztxrptKL0BlgYzahYYW6cI7/rM9jpmEdrW1LmQPnZyFWocS
	wAeIOibKfB++QuPrYwSOrmnRYs5LSreLCjUguiwBHdETzkNpNRc+NtQP2neC5qw1hxRodXtYOIa
	FyHttmP5ugqgk1e0AGoTMFimQY/tIKzybUgjF13vJ4snB2SiLzrdhnMDlQhm/FGD9ilf22+Uz1d
	a20SVT1NC2gkajd4NVXsnAF5YSuSgWXig7fbAchNgFWNkbdER24t0D7GC6nmNizB7NVZvmJ6ivd
	RzZfsZpeUa46M
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr35751036eec.1.1798581208980;
        Tue, 29 Dec 2026 13:53:28 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm66359840eec.12.2026.12.29.13.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:53:28 -0800 (PST)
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
Subject: [PATCH v8 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 03:23:15 +0530
Message-ID: <20261229215320.3412961-1-wahidzk0091@gmail.com>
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

v7: https://lore.kernel.org/r/20261229205106.3376485-1-wahidzk0091@gmail.com
v6: https://lore.kernel.org/r/20261229194259.3341229-1-wahidzk0091@gmail.com
v5: https://lore.kernel.org/r/20261229184237.3310076-1-wahidzk0091@gmail.com
v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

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
checked by reading the code only. Patch 3 was tested with virtio-gpu only.
