Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305727;
	b=Asm7dJ7OEr/+wVbIqhvcG+aCIkHmgBzw/HYUJYj18k13AhSFrh27f2cXavmtH9SxK5Bx
	 HGgjpK6tWUzszamsNZ99kJGKWRXSxOudBeZvJHAzx9JIUyxvE2WKY3T5ZaVMicTb1Jrjv
	 rSVQgakzA6yhozqlid0R8kQZtWTE53InfOxQtkQJYYS8TqvZE2S8+EyDfOHEA9faxaTVI
	 ndyufFLbW//QteIBAcJS5BBBk+HGwP0cTzrTctSgIOAxW6W+1MwB4nyyKLEJNKJWc3Y5f
	 4VOWC7kW9W2v/UFGGCXxQXJBSWVk/+cT76fcqMdlWlvTJCH1P7JtIqgT/zhO4CZxXeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VMZ0ipFdVfPn8/irddawTV7uTVdNIk6fXAlUVFcmynY=;
	b=Loq9BcHwpvDtRfvg0AwgMzC/igf/dgDGBPk8CdpE2t/31g0040FMTUD7SpiHS3IXjQnw
	 FvVR4/1tJYX1SzeZTT0YrXlMfaU/CHcjKMjN8xYUJg/BbsVfKUtu14ocf7S1/jQYM3S8X
	 0NOpbc4p9zLMmgCND4PeJUSrsgRjm5gtBE/ccq3DVCLpNUgcRAtI1lUpsSbebsGBcCusq
	 Wff5ngahwKKZqjpGWUlHqElv/4IuqRD6+Ho1+d63tuhqdlMjKN9WyPFmOoPOyYV08thUI
	 eufPB9LZr22FANLsfuP4hZ9drOaoPy0KeHkDeKHAuFFrx/BZWQ9VKXzwEGdw612Twuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFIac1aQ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA3E606A31F
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 03:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFIac1aQ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso387605eec.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 19:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797305726; x=1797910526; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VMZ0ipFdVfPn8/irddawTV7uTVdNIk6fXAlUVFcmynY=;
        b=oFIac1aQrhnmTC/Er7ac9lKpoau4Hod+Xmv1xPZ4khPQdlL8KDcpRcoxBw1XEyF9Dj
         0mxHrhrnc/WbW3EiPgeLs55rC+2BqJZwRxQejl250ZjK34ZIdPdPNMFzt7UFHdmbRKTU
         0GSqH2qKLt+u5SER8cB0XYPwKVrMGhBA7BgL9wWAgp1vUmZjSWHmua5HgSuQP8HF+/I5
         z4HqwppMJiAzVMxrI1MeoUsRKCcl7Vx9m8vtH2sz/QbPQlKO9ecf17XvN5g0xkxlMlPA
         fCWnLdBE3443oN009O/GaOU2BEGUtdkszrrxTSpGrsdPl4zO0soceUCSj9sVs1IP1rGF
         ItiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305726; x=1797910526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMZ0ipFdVfPn8/irddawTV7uTVdNIk6fXAlUVFcmynY=;
        b=KiBGRSouVrqHdGsam6oO6uirkxFrwtyOtuGilA4covlYwaNB2NBfhtUjtghZ+jIuf3
         06VbGUKF21JYB9pRNq7HE02z1kUa9eu4XkBewH9dSSujhYCbNZ6Um3gF2gWTBl0YJqSt
         zUOVNqeDKmTVUKP/Ufn8jypDpeJ/h12KMWZWFWrMC52rq0qfLcVMkIeBL4LGKtq6OSUO
         WyBegu8RwpdF8gPoyPPWdSsTNeJxPUYVAAaSTd25jPL3e5SZGX8L3LxMPejE/kT9r1tG
         EnIPJy08FAlQNLhLOHrw1iZP8TwBStdznCUXKGkLIyNHAoHiGqeQCTGn/GzPKKlmp0/z
         +Odw==
X-Forwarded-Encrypted: i=1; AL+hErEAe/m6Uy4U7s3Cd0YcztrbSBD/O3VGx2tuB638kFI4dL0Gb6Un5MXAxkNBwH98zU1065TLzFmJAlOTWImbAw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEMmuZ2Drhmtw2llFHsFln81+pJabORx/KjCY3WpusoJkvV75xe
	EbwcF9K680ivg4yeu//OYjXPJ2wtbVqneLxcYRnnAIHFpAIE+E8wZnMf
X-Gm-Gg: AZFdTZfL9D4Imv5fXVv7nPsdaNXsux/JugJwwVA/LYMEOgJiKrsnX18IbX87oHxk9SF
	NjtwSltT/ZFwL0j/9crZl0bGDJz8909G5Zi0GVmLwiclvyroNI4kDZMacRSzh5kWcPjt9eRVjNj
	xlaD5WI0TSnXAOovKFvx7umaQ2zggdlzOzMv9ShwlfIfQnuICQg9gXshv6u5W95qT3/ZqK6JBSr
	TcyvpNJ2bYMQMXYnMpV4Kyy7grSR39SlRDnsOxTc8r0PhycfQ6jgTval/03i2NirTQtCRSfTFKG
	5Uoo4z7rRsuOsx9IuYrxuQm1bwwIUDzeaJ3ZLYdhCmIRtiD04hKXLQ6QXrEGUYk7Ni/al02q6l5
	dHnKL/cCahB3TG6S+JB78AoC0OPGfbWAdjwpwFHlJrxSUiX+wVxV77rnfIKntyanG2NXvvmQqXf
	b/qLKKHj1mF0zLHCeaxGPK84abOa2jKliC4PVwXD7bkharmj6SxrwkEl8swfwMYg1K2mKhQElvr
	nqPlHJOjlvJRrvfW8uwaPQvrWcrAGKZjMnYoKkK5f6nDMLkCGVRRb5k2fv8C19gckW5/fqrAkuK
	4NH025FcKAnRiZtCXbK/B+1arWEiJnHEv9pifNcXt2ylr/QVX4BFMkYquSstyP+Vi9jSTOk37dh
	vS4k+5dhgL592
X-Received: by 2002:a05:7300:1485:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-389fc93a7admr8721541eec.16.1797305725905;
        Mon, 14 Dec 2026 19:35:25 -0800 (PST)
Received: from pop-os.tail4adac7.ts.net ([2601:647:4080:d44b:6a5f:662a:7c7d:1692])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm1471461eec.6.2026.12.14.19.35.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:35:25 -0800 (PST)
From: Cong Wang <xiyou.wangcong@gmail.com>
To: linux-kernel@vger.kernel.org,
	David Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: Gurchetan Singh <gurchetansingh@chromium.org>,
	Chia-I Wu <olvaffe@gmail.com>,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	Cong Wang <cwang@multikernel.io>
Subject: [PATCH] drm/virtio: Report blob_mem 0 for objects that are not blobs
Date: Mon, 14 Dec 2026 19:35:23 -0800
Message-ID: <20261215033523.583131-1-xiyou.wangcong@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Cong Wang <cwang@multikernel.io>

blob_mem is an output of DRM_IOCTL_VIRTGPU_RESOURCE_INFO, but the ioctl
only writes it for blob objects. For any other object it is left
untouched, so the caller gets back whatever it passed in instead of a
value from the kernel.

This breaks minigbm, which allocates Android's graphics buffers. Its
variant of the structure overlays an input field and the first plane's
stride on blob_mem, and it takes a stride of 0 to mean that the kernel
has none to offer. With its input value 1 handed back, Android's DRM
composer creates its framebuffers with a pitch of 1 and the kernel
rejects them:

  [drm:drm_internal_framebuffer_create] bad pitch 1 for plane 0

Objects are allocated zeroed and only the creation of a blob sets
their blob_mem, so report it for every object. An object that is not
a blob then reports 0, which no VIRTGPU_BLOB_MEM_* value uses.

Fixes: 4429b5de01ad ("drm/virtio: implement blob resources: report blob mem to userspace")
Signed-off-by: Cong Wang <cwang@multikernel.io>
---
 drivers/gpu/drm/virtio/virtgpu_ioctl.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_ioctl.c b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
index 81e70a12b356..0d8e3e5ffaae 100644
--- a/drivers/gpu/drm/virtio/virtgpu_ioctl.c
+++ b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
@@ -218,8 +218,7 @@ static int virtio_gpu_resource_info_ioctl(struct drm_device *dev, void *data,
 
 	ri->size = qobj->base.base.size;
 	ri->res_handle = qobj->hw_res_handle;
-	if (qobj->host3d_blob || qobj->guest_blob)
-		ri->blob_mem = qobj->blob_mem;
+	ri->blob_mem = qobj->blob_mem;
 
 	drm_gem_object_put(gobj);
 	return 0;
-- 
2.43.0

