Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076145;
	b=a4zbpJqNKEK+yGe0UDIZbhAQOS/+kbxSW9RmoKc5WEWNAil/9aXcPpiNHmnNCG6Xd388
	 gkbnUC3SFbuMGVj7RwO2y1dKJ3A9S8id6BDW0wNTbUPxwg7icgunA1Ratr8LS2X3OVWF8
	 JpHqyoYH2jinGHfXuskbdkZeb+5vIBkS2yXhTT1CBR1SOiTzGRqQEMy9x1bd628xr+lgH
	 jB7e9K3G12+dE5CqA8DldTUMCbpaAIrAsgh/U/oByAgmXbxWjAwtqACUzXgBwQsiLaEUN
	 swQgsjTEHVfIXGEIln5kQDKfaQfg6QYW8QD2B6pUtf+GlzMapm+OxUW5B1YrNAVa4JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076145;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=t8vNAdCF0PXc0pJ9I80cwAav9wWMRbH0fLAa6UyjGF0=;
	b=gYnVYbjD+PH7xmzflVD0qYmBYPnEPljMCADy1mTOgzHnSdOF+zRFNmwbk9VjCd0w4Uhy
	 lp0AOCnVBu7X1xYSsWS0JPc8Tk8BAiAEtZx5mCy8dtxA3r10900fJmqZxGb5dnxSr7pnY
	 vvMs0o7kd7sCZOO3SaxYzfzRStMdC/ipCMjrt3UJlB/+2gfL0jqIIGkw2omo+MMjuC9u4
	 ia7EsAKy+Esurl5N3+P33AKJ9YjDqDybx1di/QLpQeD5yGlNC3EnA0GBhi0Y62e4VSNtH
	 mCoHTEQmVFUPJCixaYaAmJx09qYabQZrZprfhejzyU4up0SxCSwzQzc3iu9ZRWiVLfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gHyjXFqk;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2175C606A689
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 01:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2175C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gHyjXFqk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798076142;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=t8vNAdCF0PXc0pJ9I80cwAav9wWMRbH0fLAa6UyjGF0=;
	b=gHyjXFqk+tFDsefiZXloP5yRkOkYfTXQvb16cWI8Iw0oH5wYj2qi+sQVcU1zVR8VScz7qR
	czrD/8hSrRyvxt9cXCtt/S2Wb1VnrGHskbNhNbYs0zroKQDyRLs61UKcLFeT6bcda69KQD
	5WS1VLjnmRM2WRn2HxrXNBjHSamcbcU=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-384-VOKr2nMAPUCMawJqJzknYQ-1; Thu, 24 Dec 2026 01:35:40 +0000
X-MC-Unique: VOKr2nMAPUCMawJqJzknYQ-1
X-Mimecast-MFC-AGG-ID: VOKr2nMAPUCMawJqJzknYQ_1798076139
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bdbc44a234so20845995e9.3
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 17:35:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076139; x=1798680939;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8vNAdCF0PXc0pJ9I80cwAav9wWMRbH0fLAa6UyjGF0=;
        b=q2uj/tF4c1omCCxrZZxG3+J+nVkl4QlUR7T5AnJu1+uzewPpS09MwxIploJDH/qVbl
         y7Cl/N0wWsfyTlzkbjz2mw+4m4/fJy4oPtwQnEduu7rP0BFCkLbhemQk/6Js7MdBK0Np
         8q7rgM/cVZOFeubOf7egMRN1Ja3W+ZjRriFFCeXhZmP9CQ1cpmOz3i4E9R7hGM/a4EgX
         2qYu7UquIZNWJeGCmRKgSU01ROZfqzF5kyEsyA5QRXaVJQvwxoFl1Mhua8eV8KqqYqyb
         anUwDFtllQWv4c8ZeBflhoyWU/cwb1+LOTls2ZgEqPc9qMF6rMYhxHv5mx8ThRCc7JKg
         AyMw==
X-Gm-Message-State: AB4q+uEPORQ6Y8Ayy8UzqLU+RWXPeTdh2e9fgTgVQozHnk5ozhMNeIAz
	CWT9x4H5sBlGaNhy51RVgW2IY3AOP1MummLr2LPmQ/+2oWXrf2EBxu9vgEwYv77fw7SX7s3dOae
	4Y7YWlIA3nf9SWqjo0o+vhDOFREeWjhd5nkkeygj6dAlym7sdgLIB2FNugELTkle7QOhc
X-Gm-Gg: AZFdTZe4ajTsdn+cKM2pAi12yFNDqzR1X6m7jM0tAY6wscaSKuFI+GLANp8vBaVGX+X
	N5AJCEWW9YiXGzlVhraPfb+VYKM4XXfVFFepZE44ncA2my7h1ZhcU6h53jNdB1JidiFH0Qy25AQ
	kTa9F2a7HKf4ZiE4oIt8X92ovOn1yGE/d9oGj3cAIfaXyy8KEnu/QcUwS1Mq8FtNEUyYeakvaN7
	irQwxED72xJ+OrKtnTttprrXTUq9yXGiLPpAYedMEubFMRUxrrVruT7lfA+R8mzqXI5i/7k+fZU
	CTRD+DPIYZpuhYWzOYKGT1fbpV93gLI4TG7KbGgATJLXffmuB8nzuV+laQw1hwcBExPM4uVN2Jl
	gWjR3vD/9DS9Mwva9k7mbmVixOXEmq37QZKly1ZQP+ICNnmRB/b957To7EWWP3hTZdd0gEyagly
	hzkulCZWEptnobCbZl2QXj9WsfAFgMspvhto/AT8GVfDNCgQQnruLCf7Nx4cI0FIj3IVlbgHay3
	OH8
X-Received: by 2002:a05:600c:3b89:b0:4bd:cc48:250c with SMTP id 5b1f17b1804b1-4bdcf8a25f9mr120718925e9.15.1798076139135;
        Wed, 23 Dec 2026 17:35:39 -0800 (PST)
X-Received: by 2002:a05:600c:3b89:b0:4bd:cc48:250c with SMTP id 5b1f17b1804b1-4bdcf8a25f9mr120718825e9.15.1798076138770;
        Wed, 23 Dec 2026 17:35:38 -0800 (PST)
Received: from dbassey-thinkpadp16vgen1.tpbc.csb ([2a02:830a:b201:7a00:f3a2:3756:f33a:f586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm277797315e9.0.2026.12.23.17.35.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:35:38 -0800 (PST)
From: Dorinda Bassey <dbassey@redhat.com>
To: dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev,
	airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com,
	gurchetansingh@chromium.org,
	slp@redhat.com,
	mripard@kernel.org,
	echanude@redhat.com,
	aesteve@redhat.com,
	Dorinda Bassey <dbassey@redhat.com>
Subject: [PATCH v3 1/3] drm/virtio: Fix silent error in vram_map_deferred()
Date: Thu, 24 Dec 2026 02:31:52 +0100
Message-ID: <20261224013529.3536069-1-dbassey@redhat.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: xue2foXuqqQPQ0AeZrPXuDfZswT7Za5rwrbiPl-2NBQ_1798076139
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

virtio_gpu_vram_map_deferred() discards the return value
from virtio_gpu_vram_map(). If the map fails (e.g. blob
larger than host_visible_region), map_state stays at
STATE_INITIALIZING and the subsequent wait_event() in
virtio_gpu_vram_mmap() hangs forever in uninterruptible
sleep.

Set map_state to STATE_ERR on failure so callers detect
the error immediately.

Signed-off-by: Dorinda Bassey <dbassey@redhat.com>
---
 drivers/gpu/drm/virtio/virtgpu_vram.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virtio/virtgpu_vram.c
index 01241ce4d07c..20bba087e8f5 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vram.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
@@ -245,11 +245,16 @@ int virtio_gpu_vram_create(struct virtio_gpu_device *vgdev,
 
 void virtio_gpu_vram_map_deferred(struct virtio_gpu_object_vram *vram)
 {
+	int ret;
+
 	if (!(vram->base.blob_flags & VIRTGPU_BLOB_FLAG_USE_MAPPABLE))
 		return;
 
 	mutex_lock(&map_lock);
-	if (!drm_mm_node_allocated(&vram->vram_node))
-		virtio_gpu_vram_map(&vram->base);
+	if (!drm_mm_node_allocated(&vram->vram_node)) {
+		ret = virtio_gpu_vram_map(&vram->base);
+		if (ret)
+			vram->map_state = STATE_ERR;
+	}
 	mutex_unlock(&map_lock);
 }
-- 
2.55.0

