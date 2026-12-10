Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922170;
	b=c8V2QVscZCwu5HZVhJ56cPLzJFttrGrfpHg7+QjNCyG6RrwY1SC0Odnu8HbHH2uVY8D7
	 NDRba14xsvYoaLDFY+MydVkUAawd6J9N2nF9Z75VM0Hyw3zOGcR25MpdGomkUeS4+mCSB
	 sW1Z914AWZTfyhhspZrPMd1PiC5ZHSBNvhnX1TMivrmhR6ftyoecJ9+klCgKKJ+jWKPtE
	 iazezbyFcH9nThfdqOohVdLlUKMhqmuSsMhxDH9gmTauh5qLLmL8OFWEiKLY7FM2hziBQ
	 FxypPw7ZE9EkHJToczn8NElkNpJkwwF+vDQl7Ul5md9K0r6P4w+t+GwNVtWEKMb8NxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922170;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=PqURHcOvXkC8AfhKDc9wW31CKvr/dVhMWoY9gvsBJZU=;
	b=mvQYWZGtt/72Uo0bta3qM+J/OJUO5qNdSU//gxs67QNzE5AMLa4MzISWynj+4MX0g3Yt
	 MN3uYXxT6AZeUSgKCO10/xzkye0yebIDkrRk4ELj23TlNlxykolsScBKDepCcjuKfhtYx
	 cAWA49QThoTwz+HAoDGpD87zH4r/5J2fSN6w219hyWuRtEK9sYJcnb6ZsXSYfZ49llXxj
	 XcfNTSnd4WxhQTVoTwbKfCW6c2ykLESXUnECCrh+zSg9c3UCDEKy3bm/rQ+71SEpFAQXS
	 zUaI7k5tPdOWT++y1N0RDj861oSKYNyFul9cZJkpjJSV/xcqHbRBNFInGTmNZD578BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Po1fp4qA;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14EA606A31D
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 17:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E14EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Po1fp4qA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796922170;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=PqURHcOvXkC8AfhKDc9wW31CKvr/dVhMWoY9gvsBJZU=;
	b=Po1fp4qA15nvW6qpNUb19wjvlzq25CQ3xOe1CLWnn/5/ot/JRxFqU41d6KcR4VsnVC4Jxh
	YIogGtXBp86sDdgRyZ3XugM82o8QxVEwUJslJ8eRH6OUykZmS2s/W8HpJUxG/GnBi/rt1a
	3uT/d48mcmD5O0kFWusd1MSdp76IMGA=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-391-hJzSYemNNE2szB2MizAT0g-1; Thu, 10 Dec 2026 17:02:45 +0000
X-MC-Unique: hJzSYemNNE2szB2MizAT0g-1
X-Mimecast-MFC-AGG-ID: hJzSYemNNE2szB2MizAT0g_1796922164
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc1be418c4so145405e9.3
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 09:02:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922164; x=1797526964;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PqURHcOvXkC8AfhKDc9wW31CKvr/dVhMWoY9gvsBJZU=;
        b=vRXImqb1SSNpknKqNzlnMhs5JI+99DmAgL8GtEeESbQ/3RBt+95BaxpCBAPDDm7eLE
         MBmetBT1Fcp7pOYVvsZUWAK9NEpVUa4W2O9DikczLg1Yv6DpjSAcESg3b6GjP7yjrM69
         lrFKZKGBlKbwPgjlH1IMVNhejgxpCuUDE7MZKWFNDZk1r4TTgnOHo4bCD7eNrW57FvKH
         zE2gKBCp09LS0mUTMAxOzxb1YhFPByEatdRtw77IowX5t5TG700WLAwT8Z1Xn5h/uQl5
         IVfKhqKsccigZzmTIXfhywwf/G5SIh//b0tmrAjkZzyOspQTZiWSCaybD5FvGsDhSYBt
         VnHQ==
X-Gm-Message-State: APuU4Z/ezgxI1q+NxR38OyUbI7iDH9L5GNbScPLEVYecfF/mVtsQOyCg
	amwah4ZuhytrElcjEwPmP1eGe5hihN+xg9IQiw5xsAFC0mLxNIz3zdTovetu1SPmbHMTUUFFykp
	Pcje8UTBzr4AQXKqKYgAxmQdGA580hSAPTNwJh09asdBA6x3LWAr6Gps1w8TCWC2P47VD
X-Gm-Gg: AZFdTZdKBrzCvaQu6pAW1RXo0fm4Jf0Z6lZUsqmdHhBgNBN/cHdC5urm7ZmGj/iTTIJ
	eI4ZvRa/ucsjbIodk0gk51jbVzVIDj5n1Adjo1I7dxVOZlv6jcd4QGvfbqWQAQaphWJ9eRbEl9X
	sR+mrMI+fqV4Siy8Kf3npHSnfwrm0cwxxsL51+4dk9WxBVjb54w6JmUtLBCxDd7r7tBLkdRlxbL
	HIWBQEa9Wutim4ZHxFllMnS5houdQvhPHEQ1F7SjdkNea5WIp8jdxqIt+2hL/25F0X5hEa0t37a
	edTX5428YJZACoqZvLFxzZA99SHi8eZrp++02WdLpNCiiJvfZJ3leA9R4PtVVzH4hrmt4t4LK4M
	3AZN0fGgyUdqH8PPQARaNDoOvVtqxQ52CH7B/+bCHKR0vm/MYfrFQrv25q+lOQ3pzjucrmFrMdL
	osNVUu583dXdOQEdHP/xvgezjrStLMcN4C1/wUoU6zZzEFjpbZkwCID24ZUohqdrPzOl4JikC7N
	hNWcg6zM+kSlwG3C3t43HI=
X-Received: by 2002:a05:600c:a107:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bc277f0442mr440385e9.0.1796922163941;
        Thu, 10 Dec 2026 09:02:43 -0800 (PST)
X-Received: by 2002:a05:600c:a107:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bc277f0442mr440015e9.0.1796922163515;
        Thu, 10 Dec 2026 09:02:43 -0800 (PST)
Received: from dbassey-thinkpadp16vgen1.tpbc.csb (185-219-167-200-static.vivo.cz. [185.219.167.200])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27319405sm1779715e9.13.2026.12.10.09.02.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:02:42 -0800 (PST)
From: Dorinda Bassey <dbassey@redhat.com>
To: dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev,
	airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com,
	gurchetansingh@chromium.org,
	slp@redhat.com,
	mripard@kernel.org,
	Dorinda Bassey <dbassey@redhat.com>
Subject: [PATCH] drm/virtio: Add DMEM cgroup support
Date: Thu, 10 Dec 2026 18:00:02 +0100
Message-ID: <20261210170002.2046098-1-dbassey@redhat.com>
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
X-Mimecast-MFC-PROC-ID: Hs52HLyl0dFQS7-3t07tGwkRplgQYlinPC0NaCiL9G0_1796922164
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Add DMEM cgroup integration to virtio-gpu to enable per-cgroup VRAM
accounting and limits.

Register the host_visible region with drmm_cgroup_register_region()
and add charge/uncharge calls in the allocation and free paths. When
allocations would exceed a cgroup's dmem.max limit, the reclaim
callback uses drm_gem_lru_scan() to evict idle buffers, following
the pattern used by msm and panthor drivers.

If sufficient VRAM cannot be freed through eviction, allocations
fail with -ENOSPC.

Signed-off-by: Dorinda Bassey <dbassey@redhat.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.h  |  6 +++
 drivers/gpu/drm/virtio/virtgpu_kms.c  | 14 ++++++
 drivers/gpu/drm/virtio/virtgpu_vram.c | 68 ++++++++++++++++++++++++++-
 3 files changed, 87 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h b/drivers/gpu/drm/virtio/virtgpu_drv.h
index f3bbbe4468bf..cfd9bf6e1059 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.h
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.h
@@ -138,6 +138,7 @@ struct virtio_gpu_object_vram {
 	uint32_t map_state;
 	uint32_t map_info;
 	struct drm_mm_node vram_node;
+	struct dmem_cgroup_pool_state *cgroup_pool;
 };
 
 #define to_virtio_gpu_shmem(virtio_gpu_object) \
@@ -309,6 +310,9 @@ struct virtio_gpu_device {
 
 	struct notifier_block pm_nb;
 
+	struct dmem_cgroup_region *cg_region;
+	struct drm_gem_lru vram_lru;
+
 	/* protects uuid state when exporting */
 	spinlock_t resource_export_lock;
 	/* protects map state and host_visible_mm */
@@ -551,6 +555,8 @@ int virtgpu_dma_buf_obj_resubmit(struct virtio_gpu_device *vgdev,
 void virtio_gpu_debugfs_init(struct drm_minor *minor);
 
 /* virtgpu_vram.c */
+extern const struct dmem_cgroup_ops virtio_gpu_dmem_ops;
+
 bool virtio_gpu_is_vram(struct virtio_gpu_object *bo);
 int virtio_gpu_vram_create(struct virtio_gpu_device *vgdev,
 			   struct virtio_gpu_object_params *params,
diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virtio/virtgpu_kms.c
index 1d4d3bf46a20..03b58906af9c 100644
--- a/drivers/gpu/drm/virtio/virtgpu_kms.c
+++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
@@ -27,6 +27,7 @@
 #include <linux/virtio.h>
 #include <linux/virtio_config.h>
 #include <linux/virtio_ring.h>
+#include <linux/cgroup_dmem.h>
 
 #include <drm/drm_file.h>
 #include <drm/drm_managed.h>
@@ -237,6 +238,19 @@ int virtio_gpu_init(struct virtio_device *vdev, struct drm_device *dev)
 		drm_mm_init(&vgdev->host_visible_mm,
 			    (unsigned long)vgdev->host_visible_region.addr,
 			    (unsigned long)vgdev->host_visible_region.len);
+		drm_gem_lru_init(&vgdev->vram_lru);
+
+		vgdev->cg_region = drmm_cgroup_register_region(dev, "vram",
+					 &(struct dmem_cgroup_init){
+						.size = vgdev->host_visible_region.len,
+						.ops = &virtio_gpu_dmem_ops,
+						.reclaim_priv = vgdev,
+					 });
+		if (IS_ERR(vgdev->cg_region)) {
+			DRM_WARN("Failed to register dmem cgroup region: %ld\n",
+				 PTR_ERR(vgdev->cg_region));
+			vgdev->cg_region = NULL;
+		}
 	}
 
 	if (virtio_has_feature(vgdev->vdev, VIRTIO_GPU_F_CONTEXT_INIT))
diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virtio/virtgpu_vram.c
index 01241ce4d07c..67b33b98dc06 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vram.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 #include "virtgpu_drv.h"
 
+#include <linux/cgroup_dmem.h>
 #include <linux/dma-mapping.h>
 
 static DEFINE_MUTEX(map_lock);
@@ -20,6 +21,11 @@ static void virtio_gpu_vram_free(struct drm_gem_object *obj)
 		if (unmap)
 			virtio_gpu_cmd_unmap(vgdev, bo);
 
+		if (vram->cgroup_pool) {
+			dmem_cgroup_uncharge(vram->cgroup_pool, obj->size);
+			vram->cgroup_pool = NULL;
+		}
+
 		virtio_gpu_remove_from_restore_list(bo);
 		virtio_gpu_cmd_unref_resource(vgdev, bo, false);
 		virtio_gpu_notify(vgdev);
@@ -149,6 +155,51 @@ bool virtio_gpu_is_vram(struct virtio_gpu_object *bo)
 	return bo->base.base.funcs == &virtio_gpu_vram_funcs;
 }
 
+static bool virtio_gpu_vram_evict(struct drm_gem_object *obj)
+{
+	struct virtio_gpu_object *bo = gem_to_virtio_gpu_obj(obj);
+	struct virtio_gpu_object_vram *vram = to_virtio_gpu_vram(bo);
+	struct virtio_gpu_device *vgdev = obj->dev->dev_private;
+
+	if (dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP,
+				   false, 10) <= 0)
+		return false;
+
+	virtio_gpu_cmd_unmap(vgdev, bo);
+
+	spin_lock(&vgdev->host_visible_lock);
+	drm_mm_remove_node(&vram->vram_node);
+	spin_unlock(&vgdev->host_visible_lock);
+
+	if (vram->cgroup_pool) {
+		dmem_cgroup_uncharge(vram->cgroup_pool, obj->size);
+		vram->cgroup_pool = NULL;
+	}
+
+	drm_gem_lru_remove(obj);
+
+	return true;
+}
+
+static int virtio_gpu_dmem_reclaim(struct dmem_cgroup_pool_state *pool,
+				   u64 target_bytes, void *priv)
+{
+	struct virtio_gpu_device *vgdev = priv;
+	unsigned long nr_pages = target_bytes >> PAGE_SHIFT;
+	unsigned long remaining = 0;
+	unsigned long freed;
+
+	freed = drm_gem_lru_scan(vgdev->ddev, &vgdev->vram_lru,
+				 nr_pages, &remaining,
+				 virtio_gpu_vram_evict);
+
+	return (freed >= nr_pages) ? 0 : -ENOSPC;
+}
+
+const struct dmem_cgroup_ops virtio_gpu_dmem_ops = {
+	.reclaim = virtio_gpu_dmem_reclaim,
+};
+
 static int virtio_gpu_vram_map(struct virtio_gpu_object *bo)
 {
 	int ret;
@@ -156,17 +207,27 @@ static int virtio_gpu_vram_map(struct virtio_gpu_object *bo)
 	struct virtio_gpu_object_array *objs;
 	struct virtio_gpu_device *vgdev = bo->base.base.dev->dev_private;
 	struct virtio_gpu_object_vram *vram = to_virtio_gpu_vram(bo);
+	struct dmem_cgroup_pool_state *pool = NULL;
 
 	if (!vgdev->has_host_visible)
 		return -EINVAL;
 
+	if (vgdev->cg_region) {
+		ret = dmem_cgroup_try_charge(vgdev->cg_region,
+					     bo->base.base.size,
+					     &pool, NULL);
+		if (ret)
+			return ret;
+		vram->cgroup_pool = pool;
+	}
+
 	spin_lock(&vgdev->host_visible_lock);
 	ret = drm_mm_insert_node(&vgdev->host_visible_mm, &vram->vram_node,
 				 bo->base.base.size);
 	spin_unlock(&vgdev->host_visible_lock);
 
 	if (ret)
-		return ret;
+		goto err_uncharge;
 
 	objs = virtio_gpu_array_alloc(1);
 	if (!objs) {
@@ -184,12 +245,17 @@ static int virtio_gpu_vram_map(struct virtio_gpu_object *bo)
 		goto err_remove_node;
 	}
 
+	drm_gem_lru_move_tail(&vgdev->vram_lru, &bo->base.base);
+
 	return 0;
 
 err_remove_node:
 	spin_lock(&vgdev->host_visible_lock);
 	drm_mm_remove_node(&vram->vram_node);
 	spin_unlock(&vgdev->host_visible_lock);
+err_uncharge:
+	if (pool)
+		dmem_cgroup_uncharge(pool, bo->base.base.size);
 	return ret;
 }
 
-- 
2.55.0

