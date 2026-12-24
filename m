Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076176;
	b=gpzFJIAszcfjctS14vZWENhB/a4H+j0ofQkcNyrX70Pkmt+DbDT6MuKDAd+YtzsOa1kd
	 9OKWwBytNktL1xCjKVueEmW2ynfc2zZ3/a48Y/IlI8OyIHnQ70w3nQ3iz5veo5Zrag8fx
	 27uGuCq+KRW+zyjLBMf4VOJ7hF7hI0dZfBg405E7QRnch/cUfEV0CRbWTNwh/dv948G6k
	 wmSy+ViuNAAs2rGHb+vi/h3LMsCHJN+dr+yaIEOoL+xd1D2p3HVvwPAO6h1ViuIRT22Lp
	 DxnOW4fCeytQxiHQoNuFBR5FbTJjSbu6V6VzXUSQTQey8OuPMN//zkeuyGkw3Ei2nFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076176;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=5kklgHPVDSUd8dEbDz10DuCfCyAvHG4fPjZl95VBhwo=;
	b=bkGd/THmYCaLeyZ90VOZigPgHHMMDswp+KY2pAaw8TpyqI7AcuuOGxOuVjDH6Qd6vrmV
	 bkPFgsOIUqcNz3iufVJyPUH9ANGsZker8LQn0vgiFfIKYsaU7JqX6E2PBGgXvXBTEmP5S
	 vdsqxP7ZIlY3KB2nKEUd8DA8p16Lp1t0HofaLKlsyq0ED0tAFgcPaRWUxQjN0s3EsECTm
	 ZJ/6gGbmqvfYLzpLPki8e/xGtVeYbOcDMRCrLddjMKm9nlbPFx2NkYa6kO/fCr6QrOQlY
	 WRgUHBRSKfoZqpys/DaSE6nXwKBmxQLVks2uNU76CnSLoCdk7ulaHkkuW+RuYJ5iszQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hOPZ36Y6;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E52D606A68E
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 01:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E52D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hOPZ36Y6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798076175;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5kklgHPVDSUd8dEbDz10DuCfCyAvHG4fPjZl95VBhwo=;
	b=hOPZ36Y6bLvZl4KdordjEbplS2VjSW8eEdZaqpa1S2v+AvGyXPpKly7ftYi8dbie4Re+IP
	emJJLJ+mW5Dk8IFe/JlrI1MSfMkpM+GNZIczKcMbWlBaj0fvHQeWnyUiyDtrDIH2/Vxen/
	4EJx9NOhHV2bL8O0UyM6g32mUTVO6sA=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-196-KlLeGVQ_NkuTyfTc4ZwOYw-1; Thu, 24 Dec 2026 01:35:42 +0000
X-MC-Unique: KlLeGVQ_NkuTyfTc4ZwOYw-1
X-Mimecast-MFC-AGG-ID: KlLeGVQ_NkuTyfTc4ZwOYw_1798076142
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so19421125e9.2
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 17:35:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076141; x=1798680941;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kklgHPVDSUd8dEbDz10DuCfCyAvHG4fPjZl95VBhwo=;
        b=W4VHYamEOaCNOj/nBRdOnBuusudjh6/7rQBZssTSSIOWaiz8blU8VIF7W5mFZaBNRT
         BjMau7R4IEhk2iRhStj4HgRvNuU+pSYjEioEbyYJwbEwOv+bnm/umERdxI7/3OUtvsP7
         UoMOIrW14ouF+mr6bKF9EM1ZOzP9PTMVuPfaWlc+dRgI2FvR0j5AE+FyBqZoyCr75B3S
         VyzI/f4MnYEPU60qc2tGtEI445kk560IffpVK9nKWAhaK6jPnO2lflaH43yQfV9ICgT3
         Fqub89O+LRxedmGh9TGBTSwlXXkkrrQbDcKvyfNpOOQQlQbj/Qvmt9hPiwFd5budChzd
         qWfQ==
X-Gm-Message-State: AB4q+uH12DLxAUDvIQxDK08EKi4x1g8JBtHaqe18NbfnP4G3dzSnrmhE
	CXWRBgBwZrmMtETdfjleUzni5f4Z1AI2/8wj6TJCsiqbaSKefzJ8UdOC1RDaqz8RYZJ4GIv4hf2
	8p44y9225H0rNIiljvN5o3nt7RaRN9XM7LY/MIkc7B1MlkRDILnCPjBw2iwHU2VdKjIpwsHkjxW
	5qEOA=
X-Gm-Gg: AZFdTZeMfaqbvUEGz/xE1SfbLkBDLKpfxvZiwoVJvQxuQA2Y/YlwRiWU+Sma0/CK91v
	K9Gy3pOncnJtcJcu5Q0icv3PInufdlSFqb80El7WLa7Vh3pYMUwSkOm0tphHEDsAK6QXAPQdmaa
	ed06aOVT/g7GrEdBVbrB7AMrJBttWmNvPm1M8TptRCtiItsXUCSkxlVIaQJwnw2EopoHph1IC+L
	OljG4mi+lXFJs0pkCT85gBSoNr5/nt6G01M2mBI9tSNXnJRMBJfoeCOHH+XlPqAk7HPRer0zNBG
	8vgtgPm4UKfGFs5zbQgC1MH/p+OzjWsgN+PuBp3Lk527AuJluJqcqiray5mxvZ2gzxvXqPH7ZAI
	Kq38bFSdJyt25yGhGnYZgqupeuwZIUzr5Mqe1eoVUybd8yJPovVxaWq5qD5ypeu+y/FIt9Hl63N
	rOkjmtpvOTn5cVRwE76FAbsYimPnknRt1mJNvYDmM5IXY54OASPNUpxvJoFZuc5+zLlAFiM7fJS
	s5k
X-Received: by 2002:a05:600d:82c5:b0:4bd:b7be:f2d7 with SMTP id 5b1f17b1804b1-4bdcf8dc9a2mr121792185e9.32.1798076141739;
        Wed, 23 Dec 2026 17:35:41 -0800 (PST)
X-Received: by 2002:a05:600d:82c5:b0:4bd:b7be:f2d7 with SMTP id 5b1f17b1804b1-4bdcf8dc9a2mr121792025e9.32.1798076141469;
        Wed, 23 Dec 2026 17:35:41 -0800 (PST)
Received: from dbassey-thinkpadp16vgen1.tpbc.csb ([2a02:830a:b201:7a00:f3a2:3756:f33a:f586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm277797315e9.0.2026.12.23.17.35.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:35:41 -0800 (PST)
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
Subject: [PATCH v3 2/3] drm/virtio: Hold reservation lock in vram_mmap
Date: Thu, 24 Dec 2026 02:31:53 +0100
Message-ID: <20261224013529.3536069-2-dbassey@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261224013529.3536069-1-dbassey@redhat.com>
References: <20261224013529.3536069-1-dbassey@redhat.com>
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
X-Mimecast-MFC-PROC-ID: Qr5ZaNkurWAlPptBx3msmqQ2GlvTaNAQLb3muCV8YyM_1798076142
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

virtio_gpu_vram_mmap() calls virtio_gpu_vram_map_deferred()
and io_remap_pfn_range() using vram->vram_node without holding
the reservation lock. Any concurrent operation that modifies
vram_node can race, causing stale BAR mappings.

Hold dma_resv_lock_interruptible around deferred map and io_remap
sequence to serialize against concurrent vram_node modifications.
Lock ordering is now safe: mmap_lock -> dma_resv_lock is the
standard DRM convention.

Signed-off-by: Dorinda Bassey <dbassey@redhat.com>
---
 drivers/gpu/drm/virtio/virtgpu_vram.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virtio/virtgpu_vram.c
index 20bba087e8f5..8b9674eac027 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vram.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
@@ -45,14 +45,20 @@ static int virtio_gpu_vram_mmap(struct drm_gem_object *obj,
 	if (!(bo->blob_flags & VIRTGPU_BLOB_FLAG_USE_MAPPABLE))
 		return -EINVAL;
 
+	ret = dma_resv_lock_interruptible(obj->resv, NULL);
+	if (ret)
+		return ret;
+
 	virtio_gpu_vram_map_deferred(vram);
 
 	if (vram->map_state == STATE_INITIALIZING)
 		virtio_gpu_notify(vgdev);
 
 	wait_event(vgdev->resp_wq, vram->map_state != STATE_INITIALIZING);
-	if (vram->map_state != STATE_OK)
+	if (vram->map_state != STATE_OK) {
+		dma_resv_unlock(obj->resv);
 		return -EINVAL;
+	}
 
 	vma->vm_pgoff -= drm_vma_node_start(&obj->vma_node);
 	vm_flags_set(vma, VM_MIXEDMAP | VM_DONTEXPAND);
@@ -65,15 +71,21 @@ static int virtio_gpu_vram_mmap(struct drm_gem_object *obj,
 	else if (vram->map_info == VIRTIO_GPU_MAP_CACHE_UNCACHED)
 		vma->vm_page_prot = pgprot_noncached(vma->vm_page_prot);
 
-	if (check_add_overflow(vma->vm_pgoff << PAGE_SHIFT, vm_size, &vm_end))
+	if (check_add_overflow(vma->vm_pgoff << PAGE_SHIFT, vm_size, &vm_end)) {
+		dma_resv_unlock(obj->resv);
 		return -EINVAL;
+	}
 
-	if (vm_end > vram->vram_node.size)
+	if (vm_end > vram->vram_node.size) {
+		dma_resv_unlock(obj->resv);
 		return -EINVAL;
+	}
 
 	ret = io_remap_pfn_range(vma, vma->vm_start,
 				 (vram->vram_node.start >> PAGE_SHIFT) + vma->vm_pgoff,
 				 vm_size, vma->vm_page_prot);
+
+	dma_resv_unlock(obj->resv);
 	return ret;
 }
 
-- 
2.55.0

