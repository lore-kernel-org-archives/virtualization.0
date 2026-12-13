Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143908;
	b=iB8OO2dSdnS/s0oxIad5XU246WClO//fzbWTBeIvVE25AGZAqCmEVKQiobLZ/wD2Y79P
	 WeKoyPX9lp7YgA2DY7uEcmOEcAuPsUVAYzjmw9SfnTcsaz7+aBpQ9fLB7371kA8HLJpHA
	 tcFGwqrsKIz8+f8mk7pkECb/q2XTaKhFWBFPeA0dcARJYof8+6M6Psqw/GTnMq7jbDMLe
	 ar3LPsCMNViKzjShEsPrDip23QHEkrz4XF+92VTIZ4kMgZRiXRYo5HKnvhpdaZhK9E75A
	 kfT1xaNLVyalg32cjB9zVynOqqIwSGCIgqI0iTWTXcHUFvl6GYMqbqT2yNEMQch/JOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FMJdhkon3cVSCXLxwQztfFzJosVFrzRf12RJCchMWQg=;
	b=tXoe3R3rgWq73tG7CpaarKSkLYnYpSt5fzTTpWuWUZhN0mAgF6vIilGfEnO2GLYD+1gL
	 CmBJGUSYbe521PpAUJSh8mPMWhCqD6R/JmzfmumC17h9EaTyNrDoT83TnB02Tla6v4PNN
	 1cIRTSWGAZqtldEhSxjKgIr1vvHXSQzSDYvX0jNiq9mWMMcOGnQSC6TX+IGWqhXVo6GRp
	 36zkA6jDdcisGqbb1q0MX2Kzj/WVsaCdM5vqeMelmucFid+8+mgluaeEOFfbvzM/UI/UQ
	 jlnn5qimFLINWX9netNNoETjKwLagCCYsMLG7ZjQhTrk5HX4LnOqr03mmM7oB8lBYYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+E5ONuB;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA37606A327
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 06:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA37606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+E5ONuB
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86430b4ab3aso1466237a34.2
        for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 22:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143907; x=1797748707; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FMJdhkon3cVSCXLxwQztfFzJosVFrzRf12RJCchMWQg=;
        b=m+E5ONuB2kL1PPUwodNnqtM4PDX3mP+YUCrGmJDlRC+KbCP9wqfodTtOzq97krz9rF
         L2jbO6fSWUgZBjgaYF2X4pg4Ha7NlgjntpLGkpoKvt1SS5ds0Ld7K6yZYXkF91GZXiXk
         gXzrZyxIz+e1kaci9TWyWP+lPVYd8RGLDAlaN8rbPy8WjjxyKqoN0EoaiqmQY/KGgChm
         09mXF2Nn8dzielNQIuXkjJm8wlHkFFkyw1xIf1cTihZVP1MNcTgkDE8RF/GdKVjwKVV2
         AG0iI9fxhCuNkP0zWrt4mxfFapWMYmtIi9m2sH3Prkn5Ic+GXhJwEcr3WhGrLSq0U0g+
         EWAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143907; x=1797748707;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FMJdhkon3cVSCXLxwQztfFzJosVFrzRf12RJCchMWQg=;
        b=Lnn/JGDJo59vin2zVKk8sJDlAv/0nYRZs26dNX2OaJ0wk3I6bbGMRiyn2MLF0FhUWH
         U1yoJo+wCdsZsNgidN2Du1+4FFLYr1loPsPK6ECB0yfZurpHLaddQmW3zYHz65R0iOYO
         zcesHQXxhVxmYHOqpJdjsAXWUmBf2M2cskam1OHwz3IVLFkNU7cDN1nNjOPjVrDB2ni0
         B9MafbGLgxHq93a5Afd6Wa6UOm7oZKMAoxdZThxsVpW0qW0VGDDKTxeCtTL/0/pZZDGz
         xccBthmmyHId+9RqrWYnUmC+UwdzoeCA11r319/41iJXKpnpoGEuy3TSuqpcguV/YIIw
         osBw==
X-Forwarded-Encrypted: i=1; AL+hErHaPH2GWt0KcpRP0XgY+sexG9X9cPZhyR0zfOy76ooTT8Tg67uAkYHcMq1D4vNCIm2B1qB4ngWZWviZb1vNuw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8VocSAkQk0vzbQsm9fWUz+Hp0NKr8qWfceL8qNefesVDL+6jt8
	L4dNDZdoys/8Z7HR5KRus5xuUgckoFVsqVKEcehwTKAOcYB54kjAhQiQ
X-Gm-Gg: AZFdTZclQTf5rqPAESp4QTBMw+dCGzGJqg1snEY5WFLVdyEwTV3GmTHNjWusEyh7h9e
	1I1DKPeY2m9k3Oi9PlQLgjai/4UwRHr2JPqaJc05DWmZ4VDoIdbwWJY2KYTlMF3bzQCieJjMwBH
	1qs633/Qjfzu2PKPEO9c0CgzmgXa0OaToyvqh6XrkHvechlWYiG506sPEnAsu7dnQsrjRvqqTE0
	zdW7wwM73gitgxABZ4xu2qVG4kX0F1IBkyVkQaWzDOfOagvxztI5U7mIRtysjD5QhPu2SxOor8+
	rw93R2o1sYto40pYYYFIYJcM+QDx1Hl9fTNOcCVVlUpV/eMgfRjKm4XIzgw6NAcXKEdwQVBaczS
	xMbDI4Fwdyk2pGVcQ6Aq2TOrqZN9nYvtmjyZ61mN9IuNQCu1cWDfZhUxEC5dTg/zaTotX/9YVty
	a9nnVWpIKs6WzVE4cXjvEEN5kB/wDCm1ysrjkxPnqBhhs+e2zJz128/SI0nzbqHKXP08LyCI5Kw
	UnpTpAWqGCPqkFWAgR9F3ZjK9hc5XeM33fSTSpFcCE5F3fxDKP7u2jEsekEN9SKcIHDtazGOE0M
	5whPp6HR29M+1bOzANe8/evqpiTgta4j0hQ2xCGaIg1rlBek+W9PM7xWDeNrq63myom5Sg35AiC
	HK5Ug8IvgSjch3nGFKq78P1z0MmO+TQLJ247aKQdCF9cZ2TdIXwJYySCKSgShAGcNSzw=
X-Received: by 2002:a05:6820:1505:b0:71b:3f6d:6149 with SMTP id 006d021491bc7-71c623d1914mr2614435eaf.62.1797143906847;
        Sat, 12 Dec 2026 22:38:26 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3963301eaf.3.2026.12.12.22.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:38:26 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jean-Philippe Brucker <jpb@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	virtualization@lists.linux.dev,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] iommu/virtio: Set vdev->priv before filling the event queue
Date: Sun, 13 Dec 2026 06:38:22 +0000
Message-ID: <20261213063823.1524567-2-oss.patchbox@gmail.com>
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

viommu_probe() posts the event buffers after DRIVER_OK, but sets
vdev->priv only after iommu_device_sysfs_add().  If the device reports a
fault in between, viommu_event_handler() gets a NULL viommu from
vdev->priv and dereferences it.

Set vdev->priv before the device is made ready.

Fixes: edcd69ab9a32 ("iommu: Add virtio-iommu driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6) with KASAN, in a QEMU/KVM q35 guest
with virtio-iommu-pci. A test-only QEMU change reports one fault as soon
as event buffers are available, and a test-only 100 ms delay right after
viommu_fill_evtq() widens the window. Without this patch (3/3):

  KASAN: null-ptr-deref in range [0x0000000000000038-0x000000000000003f]
  RIP: 0010:viommu_event_handler+0x2bc/0x440
   vring_interrupt+0x204/0x560
   vp_vring_interrupt+0x83/0xf0

With it, the guest logs "unknown fault from EP 0" and boots (3/3).
Without the delay, the fault came after vdev->priv was set in 3 of 3
runs, so the real window is narrow.

 drivers/iommu/virtio-iommu.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
index 7fde3ddf231a..d8883316cc51 100644
--- a/drivers/iommu/virtio-iommu.c
+++ b/drivers/iommu/virtio-iommu.c
@@ -1221,6 +1221,7 @@ static int viommu_probe(struct virtio_device *vdev)
 		viommu->first_domain++;
 	}
 
+	vdev->priv = viommu;
 	virtio_device_ready(vdev);
 
 	/* Populate the event queue with buffers */
@@ -1233,8 +1234,6 @@ static int viommu_probe(struct virtio_device *vdev)
 	if (ret)
 		goto err_reset_vdev;
 
-	vdev->priv = viommu;
-
 	iommu_device_register(&viommu->iommu, &viommu_ops, parent_dev);
 
 	dev_info(dev, "input address: %u bits\n",

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
prerequisite-patch-id: 640a8ecb80e9f0b97e932e872245fe9c16bbfc40
prerequisite-patch-id: 016f14204e4b6b3f4aaa0d3f4085e271ad7c133d
prerequisite-patch-id: 139db41572727219f1a4125ee6e454da0865b04a
prerequisite-patch-id: 065a07a3e95732911c550f9ab6c82c5311d70c59
-- 
2.56.1

