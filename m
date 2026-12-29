Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569768;
	b=F1jWFMll7oywRzioHfBqhM9xPH6DT9gVIC7sAx8FfC2lR0TfP4J2jNsDCBp/Zf30vC8L
	 i/JdZD1aOqxlOof8wnNKW0V+/cFI6f3wjBAOw/nv3wVjiyvcr263FH5rV4vqF9UMTSgc7
	 Bj6WQp7X61I9O2L5bYl2q19upMyDqUsIhqfrh1ag0AyfhmT1MdWgvwesCqcQuZ0nHMAW6
	 DJf1N88EMRgZG/R8aWk4DTsJIjogY2GSuaNQQe5dFC0aZtlVM+dUxddwaaoCGcDw0036M
	 m1d1DXk17mVr7DeHxRBQEQp/Sh3yjgy3KNsH1ZEhBcY5czYt/VJLGZE3F6FoTLkgqEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c9yRGLGp7d5tzozr5I6+AmXKrh2Z0U/0vIZsqE6q8EQ=;
	b=fI18Zu75DSMiwg1SSTSGGVZonBbdVnbMCk9uKEy+LQM1Zsr9n2e6PGbMyXTWOqI2IC7g
	 jgRuCkFr/cJGp9Qo84YMoGjwgvYK58LAg6Lkxa6RqNZQDSluMNuJe9jSKRHG6F+LafAfa
	 BrAEjB7vwERP3qM8or9kx+xJ+bv6ObAJ5nWIzw9JhpYTh9nBjoXOBxAtqce7g+zdztOx/
	 uG1P6U3js7lmVRuHGfQaSprxJVRSgTwwJ9UHlKrf2Fe9apyhAS9asu9mjub1z4jT3Fg/p
	 jcxOd72dgRhqRZFmcJah8gasu4uUfCQhhLq+hlo1WlTHYnUGmHxh8Oi2IPuhziTy/aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7pZy+5q;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5180C606A335
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 18:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5180C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7pZy+5q
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab8092b33so9990447eec.1
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 10:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569767; x=1799174567; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9yRGLGp7d5tzozr5I6+AmXKrh2Z0U/0vIZsqE6q8EQ=;
        b=g7pZy+5qgk64WSHCEhBKmYyKnEiRLy9VFEanIrs/3Pc+syjp7kF6cPcxwqJmuA3qRR
         Uv0omkq/7LHhpkZZ8wO0YpEDItbJXkDH5UxUiyet9QbJfG2RkrFeMuP1+pPlTHBX6lB6
         hwBAxQ6LUo0GuTQ8Oclj4uljyKY8qDcE244WG7Lc7NTCPJOBJ1ep8cTJZQDegUdax4ps
         LA8n1L8mc2X/AWc/S+MmIcyS8KxS+QLdETurBnW9DPkhKLhb1ofMxA/lky6J8gWXxgfr
         8KHYNjLY3rS6M4q55pBi6Bgw16t1+Fw2j+QYqpfJHgsHdzUjMze58n+ArzkuhYf9Hby/
         PpRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569767; x=1799174567;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9yRGLGp7d5tzozr5I6+AmXKrh2Z0U/0vIZsqE6q8EQ=;
        b=kb+VPGZtgHA2pVyMCs9KhydKYqPb59WGCHDYQyezecRAvz9yufgsnTSVTEiEckuF3U
         +mBmDX/7fUPiDNLKLtr7ndUoNLpahDzSLi1B3WyUJdYIzPu9uCbZ9bNvqvaygwMt4lB4
         ZTR0sSIZNgpFmMemdBAYAbVNj+lFAY0t6fYRQztybZauRpillF2GACBvR2MqRqqjiNHF
         GNigPurf7oyDZF9imMJ99ejl7PbBoQlfVojZZZLQb2u8+gnS222RqrmrqNLoSgwyBya/
         1RVjwCSBiTpMY46o0smX77c9IV4PB8jNv3SHbyjCkg3XaxypvgrQykV5j4eTldeEk+X/
         57MQ==
X-Forwarded-Encrypted: i=1; AL+hErHm+ijbBpi3KzO/fSC23RQ+mqwGAafS8jRBb2pLhzKHseV2a60Yqhi4oH/JOea5wiXPiepxSoJp1W7sPiy8Tw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFa/Lwcfg4TJ4z7zFNhST7ioAeKR2gfH3dGHi6TV7JpYTkoKVan
	d2JFQBHTy+IjC1dv/VBZsHOwPQuNqjIkq1TEq0kQLt21JX5z2RsNXo/A
X-Gm-Gg: AZFdTZcRqF5yAnWQ77w9dyH2mnn1htF9MfGT9RE40YrErDubkcKyalhWyw4aNzoHua8
	XjpkFGCwVpW2+CKHIQTAOzWrS98XEHJRuxXUjGT2Dk8ZckYtinP4+9ohoy8Bk21wXol0w9H6PyN
	znxUOBQwuaZItyFnl9AuyXO1M4N8h/O5/CB9z+RrNRMHmuoD2CAWjA2Nfz79KSMr6wUoE69QmrK
	I/2zEcfv3RUbXl8pkMCSB17pSSygMWfju35gBzF+Cx+7+JZ2OOdFIoC3dCpJp8yipQKU6iNCfPc
	aECwz0WLh2RguL8OFVmITtjIhkjzXeWl1pV5uMGPRf64p9sXBdGhNeYO0G/5p64/jD3IIo1cOS7
	woLIpSm1LH28jH+08cX8mugmcYY9MKZ3hqA2VrqifIjeFym1ktkCJPci5HfwTB3+Fi1xPnxPUy7
	aEF5BlXhIYExh40BPo0UEhJhDd+og6mB3FHLHoppFZ3MIpWyrdx7PN8PYZnpY5ZoZ3pjJI8Htj4
	XAZ+Kj5sI6ATVt999v/vfNiScvG0mdIDLrwSxCwxSNdKvBXjXnfronNURHi8W024jThYSZOk6EJ
	Jj4P3528HMjOcY20fBueiwVpf9FeRi1avs2N7d1X2ZZVENiF3ROSwZ9tVH/HKPnHjnQVwDacuii
	zYnusXXvfm3u2
X-Received: by 2002:a05:7300:1825:b0:38d:d54:5cea with SMTP id 5a478bee46e88-38d0d545ebfmr27684145eec.29.1798569767184;
        Tue, 29 Dec 2026 10:42:47 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm22381291eec.5.2026.12.29.10.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:42:45 -0800 (PST)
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
Subject: [PATCH v5 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 00:12:33 +0530
Message-ID: <20261229184237.3310076-1-wahidzk0091@gmail.com>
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
device which did not come back.

v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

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

 - KMS updates still report success on a device which failed to resume, as
   their commands are dropped.
 - obj_restore_lock can be used after mutex_destroy() when an object is
   freed after unbind. That is older than this series and is already
   addressed by other patches on the list.
 - 3/4 could instead be done in the DRM core for every user of the suspend
   helper. I kept it in the driver.
 - Bin Luo's "fix teardown workqueue UAF and unplug BO leak" also releases
   the objects of dropped commands. I will rebase on it if it goes in first.

Tested with KASAN and lockdep in QEMU on virtio-gpu and virtio-gpu-gl, with
failslab failing virtio_gpu_find_vqs() during resume, and with hibernation
without the fault. The lost release was reproduced with a debug patch which
holds back a completion: v4 dropped RESOURCE_UNREF in 3 of 3 runs, this
series in none of 5. The other races closed by 2/4 were not reproduced, and
the UUID, panic, PRIME import and dropped transfer paths are checked by
reading the code only.
