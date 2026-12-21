Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865384;
	b=A7jyxRqLQou/PNVtehnKRdWtV4XZME2XHifS6cElDR1nUyqsgk6U6kj/14KG0q27TtIt
	 fxWZtaBNDyi//Wby4GxGy7zJBTGe9RsWfxXa62Zk7e5HhXyoToKbmmfxB0H7K8ziOABu+
	 GzLN+xORSk0D0yut/r2V3OQbxGyCABITQbFgu1t8sDrZAkhJHbYNqghrddM1vFGiqb+/a
	 dgXlYDSCYTSrqh+Mv3CrFDcQ1fLfoCURxGp5jlRFPikoxKAHaB3U2kpE2EiDZMXt/7hZa
	 BDy5IlK6Rg/VWAK9AMcPp0DBRVBowk5MTS1UtPkuWXVcga5yAVl9djR4EpT0SKbPL1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865384;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=SQY5COGVC2bgISzyre4gWC3ljOT3SGavVmkjEvxrWSo=;
	b=4DU7wEt8wKfSE+PWZbxb9CG+49rLGRhybJAjqK5mkUN5OcpL1k+8Pvx7+iC3/H9OsnUL
	 MBhZF5KDFXkCbHhifCj7Cw6U2XXpsL6jiwlxtS5vELTNF+dEYMAY8QYGT2sAgkE3pOGr7
	 oFaU5PPrXfDAs3lst8ejGQ3FyonN/m45rvPnijCbDZ9S7+4bYtLlmklA43b0AkHN7Cq/r
	 vaGJ9tt4r4TK9LZU8DVNddFwIzXIqzKt6qBwhUUNPmf9XlUqtzJYfDG79AxMlFIPZ2fCU
	 KHddRunIBMH229SWOXuWkcb53FnIpLe071uWhBU99KrO0m5vzsoBI0BVuZeCDeTyNIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=epgl87iz;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F0A606A31A
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 15:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F0A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=epgl87iz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797865383;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=SQY5COGVC2bgISzyre4gWC3ljOT3SGavVmkjEvxrWSo=;
	b=epgl87iziypSIx5Y/ivajdqJZqhMz/I3QXe+QfH8rh61xAknTQsu2Iyl+1vOSPwpe4VRgu
	YwhqQlzCPEYmnY0P+d+cOnwynsYPt5nJwkbo3e6GUWO0ESQ0lmI0mrxV6oM0SWjutxtxzI
	W+ph8wzHZs59nk6NC2K8bMcVTkoid14=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-187-aKF95dpuNMOBqv8mI5M9cg-1; Mon, 21 Dec 2026 15:03:01 +0000
X-MC-Unique: aKF95dpuNMOBqv8mI5M9cg-1
X-Mimecast-MFC-AGG-ID: aKF95dpuNMOBqv8mI5M9cg_1797865380
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4efa6a4bd2dso720964f8f.3
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 07:03:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865380; x=1798470180;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQY5COGVC2bgISzyre4gWC3ljOT3SGavVmkjEvxrWSo=;
        b=ggC0zTJZYYn+T2myqskPpdNgVlnuEYNz4YwZ46p+DJkNx7Sri6dJuFtcncEANr1MAs
         WRG4Im9uKZgeQjTHCEG6zfKgZCvVn773SCjVCaTT8u6T/SKQn7VLEq0xKQGaa25O+z9p
         DtAr54bwlK/2+X6MLBs/vEspZhlGcV9upKCOG3iC5UJ5mqgRZRm5u835TV6z4wl+BEBu
         8JFQWZnb4Y4ysGTGVjrNXpgA2egLTIeuwSrfhVTXXIxYqwdSjy6qPzZmgXwXTaNppvHB
         yZ7lIhSXs/DHX2Gvc3rbPxL0f8t7hY292T1hIlP92q1oV4AY0qCRtra+qmev5BlyMGYQ
         6Abg==
X-Gm-Message-State: AB4q+uFtGuB+oGr5pba7vauWalY84+1EWppqWeuR+vLg8/GWEKn7VOZR
	RffMadviG743pZ3yBMLHux7Ny2mqjxLzPB4uxY32bfLpwhAlpdVKmDrtsDBKg2e1CH9l4mfFGIV
	P99aQqCnIPU0RI66VIgPUCRgNwe+fje5v3EhW41ZX9x5BjR7PqV8nauAy4Xc4QGr/Rmrq
X-Gm-Gg: AZFdTZf4Urm02wNyLkLq7O6qsiCKgGpUcjwsTPYAoN0/RV2ES5W++fevZbqbzg6w0gB
	NaSAggOY24KBkEHuu8kFvzS0Gv/g81veMu/FjByOl9tnnZw+mobBgkweKiBCM5tsCXsL7LaTtXJ
	UHDVW2oJyF2CnupH2eBErnKTAQj3UMtri03kv398MFvjid0PVEDrd3e4CYfVSb3tvxPyvK43PYX
	pLUJgc0D0A2JdT0x+dm7SVWVn3Mppuac2LCkyYrzRW941Lsew9eackul0WLHgWKa2IToMJhYLKz
	hQgQ/+otJv/Jjok4lUo/Iq2p5ISNwQtTk3QrFO//KApLUDi+FFrGmFb1GlWc+2RS3T2t29nnLi1
	4lPdYf/Qd07NymS5EPS1guRUyo107Phe6/QEOmsuOmjONLUBJHoH9J5XfZhPFGNfG1rQ7+6H7nW
	dvmn99ye9wTIMLQwazDGSpZ8+d1tTHyWdLU9XfXcwb6Nl77SCpDi82DJo7jMcSOee7uK7sb6kC
X-Received: by 2002:a05:6000:310d:b0:4ed:e0f1:11e7 with SMTP id ffacd0b85a97d-4eee300eef0mr11796677f8f.19.1797865380079;
        Mon, 21 Dec 2026 07:03:00 -0800 (PST)
X-Received: by 2002:a05:6000:310d:b0:4ed:e0f1:11e7 with SMTP id ffacd0b85a97d-4eee300eef0mr11796618f8f.19.1797865379705;
        Mon, 21 Dec 2026 07:02:59 -0800 (PST)
Received: from dbassey-thinkpadp16vgen1.tpbc.csb ([212.20.115.140])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f461f8sm19217104f8f.13.2026.12.21.07.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:02:59 -0800 (PST)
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
Subject: [PATCH 1/2] drm/virtio: Hold reservation lock in vram_mmap
Date: Mon, 21 Dec 2026 16:02:29 +0100
Message-ID: <20261221150245.3362462-1-dbassey@redhat.com>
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
X-Mimecast-MFC-PROC-ID: vijK06wUam675wAZL5afUHrp7hBfeIZ11GT_vb_j888_1797865380
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

virtio_gpu_vram_mmap() calls virtio_gpu_vram_map_deferred()
and io_remap_pfn_range() using vram->vram_node without holding
the reservation lock. Any concurrent operation that modifies
vram_node can race, causing stale BAR mappings.

Hold dma_resv_lock around the deferred map and io_remap
sequence to serialize against concurrent vram_node modifications.
Lock ordering is now safe: mmap_lock -> dma_resv_lock is the
standard DRM convention.

Signed-off-by: Dorinda Bassey <dbassey@redhat.com>
---
 drivers/gpu/drm/virtio/virtgpu_vram.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virtio/virtgpu_vram.c
index 01241ce4d07c..3067c7ea5b68 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vram.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
@@ -45,14 +45,20 @@ static int virtio_gpu_vram_mmap(struct drm_gem_object *obj,
 	if (!(bo->blob_flags & VIRTGPU_BLOB_FLAG_USE_MAPPABLE))
 		return -EINVAL;
 
+	ret = dma_resv_lock(obj->resv, NULL);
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

