Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865387;
	b=nxkcIeiGfVajMbD12AaEv7GAS8KfpZjqo0FQgvOQkCFDFIcBPMaDsix3+sA2iIY76rWx
	 QQIo/zrkWkcZODLg3xMR77rKClU1AFGz6L+5zK/XH4rzSskeTBBDE2H2u4ml1oQcLtP5Y
	 LeTY3lLonLNU9YMk9luXjK+AQyItulk4+ue8AfUYcC73vh9XXjUk9EgwZotaLydBfaWUQ
	 P+WwFzSHmF1+/fi3kSqBVkCuD/uBfnyq9kROirrKrPBx4U5f8SQbNGeNjRJWMBQNB6qxi
	 RbmQGXVAFaZ3HAzShxvKKACH8ALi5E1a+CYUh91RW6GyJERmLr/AXSaL72Vtb/0RQIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865387;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=T25uhom9xU0nEiDaXCVFDR+VRk/4+AUK3LAwte/y234=;
	b=CIcq0m/CRmJFd2JjhZD3tFhmqpdaNojGY38DasUrF1ZIdVngm6bBaxJL6kfpvlXTCmJ8
	 Xzwt5ryzIlKvxylJSGBrFeV2ouTRpNOF3HSzPUCxgz/5b3y0bGpy4cRqzyCEjHF65XQH9
	 gyh6Wh2VUV8CvEezXGsGgn1+5UW9fAPYwt3sAgFTmy2SwSnrcTClCkGbCzvpOe4fOUak0
	 KoJjfoGRsHF4/U5MKui8mkXkHNri+p8dd28sb/XpAz1+Rfbp8/vN8JWvgNJf6Gz6Mf3jE
	 ykS+mG/trWf06BBCmm1EeNU1CZ4sxPhq0+eDR5z+dQnYZ4Z8Aax1mA6It2pZVdMpLeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eZWuXQhq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B41606A336
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 15:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B41606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eZWuXQhq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797865386;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T25uhom9xU0nEiDaXCVFDR+VRk/4+AUK3LAwte/y234=;
	b=eZWuXQhqEEg9iESGBTNGDzAnauIdByQqS8sVRK+xZDyojyJx09Oxf5vhzv3E3Gz7BEtEtB
	LszyW0AkAj+Z21WvL2g2O0Kv1XKxkI8QJnHOKYL39DTiQHJmB6l29ZM6G5/aC2U9UXD8pD
	ggbPcWx4PWG789yBO6Nr1J8zVnfybHo=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-447-dMO8Lx4HPS2ule6nF3yN5g-1; Mon, 21 Dec 2026 15:03:03 +0000
X-MC-Unique: dMO8Lx4HPS2ule6nF3yN5g-1
X-Mimecast-MFC-AGG-ID: dMO8Lx4HPS2ule6nF3yN5g_1797865382
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so3377230f8f.0
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 07:03:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865382; x=1798470182;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T25uhom9xU0nEiDaXCVFDR+VRk/4+AUK3LAwte/y234=;
        b=hqxgdRTUoJSKIWVgTK3xhF3u/E13yiCUgaCmNuCsRyt3aWfsxsyl0QV3e9dwSv2V4E
         n+JhgBAl85GmVBHNvzAGGTImAas1KYj2Emq6YrzQTJKC80afaysdr2s+YDKMGMtVLUQd
         2OvKgGwZGACnKko0I1MBbei0qCVavqx8vhfNHAYP1ZZIttz5LvDoKkIJ6p5SIU9GuNmD
         Wf/4TzHcKiDh53m8+6rgD5zCgPcoCHcAVSf6osx94Ekox46/Dxi7p2BUVUlwGqRxMotk
         lqEpI0txpqPjEYAvee4ctoCw53lGFkT1i5qloB7UeGWegL9MSITK+NgtK61GOUr0Qn2f
         LcYw==
X-Gm-Message-State: AB4q+uHJrZQTqg/8BXxjg7Om59AHsiTDvN9FeqhuV2dlnEXWZs76hobv
	GUd34FtJFmAg1+W4pibfm1NOWEGsc7T7/OAmLz4XOBusA+1cOF3hvwZx3VuZU4eJ7WQ/ku6Mr7B
	kZ3hCi40P7Sv6rYw1cgEE6LJlq7t7g7VJk7tQ630SZWTkqOLTg1Cq6mWhLzjmvkc+l1Ay
X-Gm-Gg: AZFdTZfduJh/opXyMClQ1TVB8gENszjD2ouVl+d1n2Ioqk46RJx0JIHE604/pP51EWA
	0zMdJUYQ/Wa7q9+7yWXQJjc8QTV1nwff1oaSyuJfB4brmB4kzOGuKiOPEM5qnh0xZNl0OsyOUAb
	Be/QgUs0BnVr4mBblzbcH3VxxXDCfglGYUM0F2LsDDHLfJbUH8z5MGslw/dEVB0cjBYmJmX6sZK
	Xz+aLmCNK2IEaehYLZWj9iKHA0J7ip5b2aOmDE11rYH+ShKOjDxQO2KYDWrxdGCUp+cbfPjd9vs
	QyreMf1iZROMDgtwk7vU+UkhDsIGHq2eCfhmEEukXi7ve2i3AQ5Ai0Y9JhDjAJI2u4fL/XCV6L6
	oxBqvMc0lOc+5zxWLEqJ+bCZeZ/+az1FZUkkb2/YlUP9DJWQKtP8ez4SmyOymBhDGk0n2OknJxO
	8Z+l7ock3vDAzzwqWk1vDHbIYLWCB2DhzY0hbzEkjAreLf62aieTUGoAfM/FuHqKYp0FbLIYvQ
X-Received: by 2002:a05:6000:310e:b0:4ef:dad9:583e with SMTP id ffacd0b85a97d-4efdad958demr4766049f8f.44.1797865382132;
        Mon, 21 Dec 2026 07:03:02 -0800 (PST)
X-Received: by 2002:a05:6000:310e:b0:4ef:dad9:583e with SMTP id ffacd0b85a97d-4efdad958demr4765983f8f.44.1797865381735;
        Mon, 21 Dec 2026 07:03:01 -0800 (PST)
Received: from dbassey-thinkpadp16vgen1.tpbc.csb ([212.20.115.140])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f461f8sm19217104f8f.13.2026.12.21.07.03.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:03:01 -0800 (PST)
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
Subject: [PATCH 2/2] drm/virtio: Add DMEM cgroup support
Date: Mon, 21 Dec 2026 16:02:30 +0100
Message-ID: <20261221150245.3362462-2-dbassey@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221150245.3362462-1-dbassey@redhat.com>
References: <20261221150245.3362462-1-dbassey@redhat.com>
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
X-Mimecast-MFC-PROC-ID: 0rr0A2vkvO-agZ7Fo9NTIveJT-dOP-0m02QUhXVmoIk_1797865382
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
Changes since v1:
- Add retry loop to handle -EAGAIN from dmem_cgroup_try_charge()
- Use DIV_ROUND_UP() to avoid zero-page truncation
- Cap nr_to_scan with min_t() to prevent unsigned int truncation
- Fix reclaim return value to match contract
- Guard reclaim with drm_dev_enter()/drm_dev_exit()
- Add drm_mm_node_allocated() check in evict
- Reset map_state to STATE_INITIALIZING after eviction
- Clear vram->cgroup_pool in error path to prevent double uncharge
---
 drivers/gpu/drm/virtio/virtgpu_drv.h  |   6 ++
 drivers/gpu/drm/virtio/virtgpu_kms.c  |  14 ++++
 drivers/gpu/drm/virtio/virtgpu_vram.c | 101 +++++++++++++++++++++++++-
 3 files changed, 120 insertions(+), 1 deletion(-)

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
index 3067c7ea5b68..14c9dd503daa 100644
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
@@ -161,6 +167,66 @@ bool virtio_gpu_is_vram(struct virtio_gpu_object *bo)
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
+	spin_lock(&vgdev->host_visible_lock);
+	if (!drm_mm_node_allocated(&vram->vram_node)) {
+		spin_unlock(&vgdev->host_visible_lock);
+		return false;
+	}
+	spin_unlock(&vgdev->host_visible_lock);
+
+	virtio_gpu_cmd_unmap(vgdev, bo);
+
+	spin_lock(&vgdev->host_visible_lock);
+	drm_mm_remove_node(&vram->vram_node);
+	vram->map_state = STATE_INITIALIZING;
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
+	unsigned long nr_pages = DIV_ROUND_UP(target_bytes, PAGE_SIZE);
+	unsigned int nr_to_scan = min_t(unsigned long, nr_pages, UINT_MAX);
+	unsigned long remaining = 0;
+	unsigned long freed;
+	int idx;
+
+	if (!drm_dev_enter(vgdev->ddev, &idx))
+		return -ENODEV;
+
+	freed = drm_gem_lru_scan(vgdev->ddev, &vgdev->vram_lru,
+				 nr_to_scan, &remaining,
+				 virtio_gpu_vram_evict);
+
+	drm_dev_exit(idx);
+
+	return freed ? 0 : -ENOSPC;
+}
+
+const struct dmem_cgroup_ops virtio_gpu_dmem_ops = {
+	.reclaim = virtio_gpu_dmem_reclaim,
+};
+
 static int virtio_gpu_vram_map(struct virtio_gpu_object *bo)
 {
 	int ret;
@@ -168,17 +234,43 @@ static int virtio_gpu_vram_map(struct virtio_gpu_object *bo)
 	struct virtio_gpu_object_array *objs;
 	struct virtio_gpu_device *vgdev = bo->base.base.dev->dev_private;
 	struct virtio_gpu_object_vram *vram = to_virtio_gpu_vram(bo);
+	struct dmem_cgroup_pool_state *pool = NULL;
 
 	if (!vgdev->has_host_visible)
 		return -EINVAL;
 
+	if (vgdev->cg_region) {
+		struct dmem_cgroup_pool_state *limit = NULL;
+		unsigned int retries = 16;
+
+		do {
+			ret = dmem_cgroup_try_charge(vgdev->cg_region,
+						     bo->base.base.size,
+						     &pool, &limit);
+			if (ret != -EAGAIN || !retries--)
+				break;
+
+			ret = virtio_gpu_dmem_reclaim(limit,
+						     bo->base.base.size,
+						     vgdev);
+			dmem_cgroup_pool_state_put(limit);
+			limit = NULL;
+		} while (!ret);
+
+		if (limit)
+			dmem_cgroup_pool_state_put(limit);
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
@@ -196,12 +288,19 @@ static int virtio_gpu_vram_map(struct virtio_gpu_object *bo)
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
+	if (pool) {
+		dmem_cgroup_uncharge(pool, bo->base.base.size);
+		vram->cgroup_pool = NULL;
+	}
 	return ret;
 }
 
-- 
2.55.0

