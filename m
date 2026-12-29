Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577483;
	b=Vu2as+WP8KHdbC5ylYV2R9M6AnpjlKIQBobjLLeSumqg6f2oql3LChNjbeWcjhhRReMa
	 Th5CYfBPsH70lSd03jR/Y+k6xRBIbeScp2MufSpdz6It5pDjF51/R0qAz4NUy/RdC9ADb
	 nI/uoXWUsVrpbG5PbUyJZm+NWCc+ifeer4vh7lGwrP39/hryvMA25yPWWpyCkmxrSt5eR
	 xHJaubGBfy5CquBnxUAmTOVreJl3qKdVg7G3pL/8+/T1pN9AvN5VGXhsGoDTfGUKoLcST
	 qUlOSH7TLCi1u6Tf7+GOCRPocoij/6sEhsMV+/PoQ1b9hLQeYBLhswMFCDCsiV23UbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Z/h7UogEi519iP0lj954lTvQ2jDbmY47GirJ7zQnDc=;
	b=yNjPsqCWeb1P29m9Ag2EDBiljT3c6Gcru/ECtLHslvZ0hew3MPVz3UYoDhJiU6MJVzSn
	 RbFMo704szX0v8MSHPNj1rw4GJFsB7aY+s8BwvX1/I+HzjhCAqsRE5VGqkxkP4reEHZGS
	 TS8wr1ChKrBP+6Jn5gPgHw9lnyKhdytf9ZEskTCltO2IGmznD5zaAxOIWCjHvkN9BJ3VO
	 GN2cTBNceAU5QiNgqKoRbTRgEi/RQoHGI9bzTbQzoQsK5XKEjyYxD6m49bLFmdDNbXGpR
	 eQXL7qokV5GM5z1/1fYY2achQGaZ+rnWfHcoBsJDKJGkzdWUNnZF/s7UgB479hprfTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnM7apwe;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B44606A682
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 20:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B44606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnM7apwe
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38af265f23cso14520497eec.1
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 12:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577481; x=1799182281; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Z/h7UogEi519iP0lj954lTvQ2jDbmY47GirJ7zQnDc=;
        b=tnM7apweTzDRSHADW/vQ185kXqrefsj3rmX2DlRYCNNcCnrnKCi0SFi8MgQlo/qIIa
         +3OeWVsRcHifAIwRZQ2dMvsbiA5XE5PwhrOUg+xoNELa9trFFqh0UvJhl+kIn4PStJV5
         Ye7ruWw9l638j+L+yzPJ1lW3oGGmRpIfgHOswqnUFKlo6cMq9JbVG2bj0E3e08lvAb0y
         8ikflWX/EgNuo1FEwmhpje3H7M0dpfijchqbTX9+zzt4m1mH7DqIHiGdpEbu5iQDV2IG
         ZNmejBZsrYwD/cxUevwkN+P0Dc0wXp3TJzDBtvq9Yymd/PxjDMt4TL4VbFG80/ZRwE8Z
         9I6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577481; x=1799182281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Z/h7UogEi519iP0lj954lTvQ2jDbmY47GirJ7zQnDc=;
        b=GG1jNLbg/23obxXMrStT/1HDBU3BHLiprDMLkIjhRfM3EnwfROgf3nqHgpbIi29IRb
         cxO8DqzN92vYzZsXY7ma9QjluOW8ECXMTMw9vGGY7UP5G8SdzlW902TFc8h3JX5Kf0Q9
         NqmvalDSckhluJtWjhSvKvImd/yaG5aWQgePeI9J6TZl/7EuFAnvT0Ya71cz4DxTEnhv
         a1JUITOXODYPqYeQcCgDLIV5DgL+LyD49tqvaZCQS3VLLguztuDyONyiDYGs/s7WqYm4
         /+yA+hUKD1gsfApdhmbdCiho4XWyu3ckytDmmUt7bE8sG7AofgWn0L15JbIThVJALW3Z
         N5OA==
X-Forwarded-Encrypted: i=1; AL+hErFgdbeboyYJ56fT6/dOHF7tbaz6Y2Ss4IGuvhZlPBekBro9F51JrngIZtoneiJDTNXY4A0M5VgJOa/eLzmRZg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGVooa+i4pcVfxEgRWfA1EFbr/2uGK96EIJFjeuYiLP7cyNWQLo
	y2YVNuRMfYj2YWb5RODzkcZymZ4tvI4HPoL1acIeBu5RfIkEWzOGgoZH
X-Gm-Gg: AZFdTZeZbyh/EbQFwLXw6Hzi5/dYL18S4/zDOiv1l1kgOB4ABnmXlmfMtg+OoSh3Fvn
	7Aj/d0QzAO6ZCs1iROHo/zoj93dEDDY/cRNB9JFVp3ELuf18glpA1Bb+vlW9Rlr749AN9J09fbD
	AlU79bYnpJpzBlUBiQEja7bgAwt4e3+I+GIJNA3GGicOUZDzP7JxtwAAM7TgA45skXxehXSg/Em
	jWSGipopMpkz8rMdwid4WfaD65FQa7ya7bUIDiap40OlMbsmSfVZ0p4eMjM0wRRfKo6499ldOV9
	FwOjy3El1mVjECcR0hI0sCyYqOTtiJDsiJ+WcX6AknwKS83n3qlqnrprEf3GOe8FCro0k+aPUiB
	HCsgkgNfUQoWwcGRyfXGY3B84fsKW3W3PJBU5Wey2aAU7XESH9zeuAq2qMUOIy91+9Mmp2/hWGQ
	uwEv/ZC6bqItsH+ym+R4KWePqSsTvFKmdfXry7L/wK0hoBff1AL2BQpVrPeP4EvBnia+/bnFhgf
	cHvuFhio+6hmtyU+SBncckFrAe3fVVppu/ydLz/PfMRn2kq38t9kC7hMo2KUoqyp+GrFKHBNYMQ
	3hAxVu7l1iYQHGfgP6dF43c8q7lYSL5fr/lRwH98jTACCxqyLrYVNdaCReq42J914zt4rs8aVg1
	KG2qkDOrw2y5n
X-Received: by 2002:a05:693c:2297:b0:38d:a31:3ab6 with SMTP id 5a478bee46e88-38d0a314168mr31355117eec.18.1798577481110;
        Tue, 29 Dec 2026 12:51:21 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm33117185eec.17.2026.12.29.12.51.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:51:20 -0800 (PST)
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
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v7 1/4] drm/virtio: don't use freed virtqueues after a failed resume
Date: Wed, 30 Dec 2026 02:21:03 +0530
Message-ID: <20261229205106.3376485-2-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229205106.3376485-1-wahidzk0091@gmail.com>
References: <20261229205106.3376485-1-wahidzk0091@gmail.com>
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

virtgpu_freeze() deletes the virtqueues but keeps ctrlq.vq and cursorq.vq,
and virtgpu_restore() replaces them only when virtio_gpu_find_vqs()
succeeds. If it fails, or if the virtio core fails the resume before
calling it, the driver stays bound and the render node stays usable, so
the next command is added to a freed virtqueue. An ioctl from an
unprivileged client of the render node does that:

  BUG: KASAN: slab-use-after-free in virtio_gpu_queue_fenced_ctrl_buffer+0x1146/0x13e0
  Call Trace:
   virtio_gpu_queue_fenced_ctrl_buffer+0x1146/0x13e0
   virtio_gpu_cmd_create_resource+0x326/0x420
   virtio_gpu_object_create+0x883/0xa10
   virtio_gpu_resource_create_ioctl+0x431/0x9e0
   drm_ioctl_kernel+0x1e8/0x3d0
   drm_ioctl+0x5f7/0xbc0

Unbinding the driver afterwards hits a BUG_ON() in
virtqueue_detach_unused_buf().

Clear the pointers when the virtqueues are deleted. Commands are then
dropped as they are once the device is unplugged, a second suspend
returns early, and deinit leaves the virtqueues alone. The guest and the
host no longer agree about what exists once commands have been dropped,
so do not let a later resume bring the device back.
virtio_gpu_resource_create_ioctl() queues without notifying, so the
notify functions check the pointer too.

No reply will arrive for a dropped command, so end what would wait for
one: signal its fence with -ENODEV, fail a pending blob mapping or UUID
request, do not cache a capset which can never become valid, and give the
pages of a transfer back to the CPU. Do not let the panic handler queue
into the missing virtqueues either.

A dropped command never released the objects it carried. That happens on
unplug too, but now userspace can reach it, so release them.

Reproduced with KASAN in QEMU: suspend with pm_test=devices and use
failslab to fail the allocations under virtio_gpu_find_vqs(). With this
patch there are no reports after the failed resume, on unbind, or on a
further suspend and resume, and mmap() of a blob created afterwards fails
instead of sleeping forever. Suspend without the fault still works, on
virtio-gpu and virtio-gpu-gl.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c   |  16 ++++
 drivers/gpu/drm/virtio/virtgpu_drv.h   |   2 +
 drivers/gpu/drm/virtio/virtgpu_kms.c   |   7 +-
 drivers/gpu/drm/virtio/virtgpu_plane.c |   4 +
 drivers/gpu/drm/virtio/virtgpu_vq.c    | 128 ++++++++++++++++++-------
 5 files changed, 122 insertions(+), 35 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 52c174f9bff..edd287e03e8 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -199,6 +199,12 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	int error;
 
+	/* A failed resume left nothing to suspend and no virtqueues. */
+	if (!vgdev->ctrlq.vq) {
+		vgdev->vqs_lost = true;
+		return 0;
+	}
+
 	error = drm_mode_config_helper_suspend(dev);
 	if (error) {
 		DRM_ERROR("suspend error: %d\n", error);
@@ -226,6 +232,9 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	}
 
 	virtio_reset_device(vdev);
+	/* Commands must fail until virtgpu_restore() finds new ones. */
+	vgdev->ctrlq.vq = NULL;
+	vgdev->cursorq.vq = NULL;
 	vdev->config->del_vqs(vdev);
 
 	return 0;
@@ -244,6 +253,13 @@ static int virtgpu_restore(struct virtio_device *vdev)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	int error;
 
+	/*
+	 * Commands dropped since the failed resume leave the guest and the
+	 * host disagreeing about what exists, so do not bring the device back.
+	 */
+	if (vgdev->vqs_lost)
+		return -ENODEV;
+
 	error = virtio_gpu_find_vqs(vgdev);
 	if (error) {
 		DRM_ERROR("failed to find virt queues\n");
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h b/drivers/gpu/drm/virtio/virtgpu_drv.h
index f3bbbe4468b..7ff4ba6de92 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.h
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.h
@@ -266,6 +266,8 @@ struct virtio_gpu_device {
 	struct virtio_gpu_queue ctrlq;
 	struct virtio_gpu_queue cursorq;
 	bool vqs_released;
+	/* A resume failed and left no virtqueues, for good. */
+	bool vqs_lost;
 	struct kmem_cache *vbufs;
 
 	atomic_t pending_commands;
diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virtio/virtgpu_kms.c
index 1d4d3bf46a2..368b45779d0 100644
--- a/drivers/gpu/drm/virtio/virtgpu_kms.c
+++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
@@ -352,8 +352,11 @@ void virtio_gpu_deinit(struct drm_device *dev)
 	flush_work(&vgdev->cursorq.dequeue_work);
 	flush_work(&vgdev->config_changed_work);
 	virtio_reset_device(vgdev->vdev);
-	virtio_gpu_reclaim_vbufs(vgdev);
-	vgdev->vdev->config->del_vqs(vgdev->vdev);
+	/* There are no virtqueues left after a failed resume. */
+	if (vgdev->ctrlq.vq) {
+		virtio_gpu_reclaim_vbufs(vgdev);
+		vgdev->vdev->config->del_vqs(vgdev->vdev);
+	}
 	mutex_destroy(&vgdev->obj_restore_lock);
 }
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index 20aa3d108ec..ca6f9202fd4 100644
--- a/drivers/gpu/drm/virtio/virtgpu_plane.c
+++ b/drivers/gpu/drm/virtio/virtgpu_plane.c
@@ -551,6 +551,10 @@ static void virtio_panic_flush(struct drm_plane *plane)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	struct drm_rect rect;
 
+	/* No virtqueues after a failed resume, queuing would only leak. */
+	if (!vgdev->ctrlq.vq)
+		return;
+
 	rect.x1 = 0;
 	rect.y1 = 0;
 	rect.x2 = plane->state->fb->width;
diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index d99fb9e326e..5e260a24c7d 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -237,6 +237,32 @@ static void reclaim_vbufs(struct virtqueue *vq, struct list_head *reclaim_list)
 		DRM_DEBUG("Huh? zero vbufs reclaimed");
 }
 
+static void virtio_gpu_vbuf_sync_for_cpu(struct virtio_gpu_device *vgdev,
+					 struct virtio_gpu_vbuffer *vbuf)
+{
+	struct virtio_gpu_object *bo;
+
+	if (!vbuf->sync_for_cpu)
+		return;
+
+	bo = gem_to_virtio_gpu_obj(vbuf->objs->objs[0]);
+	/*
+	 * A dropped command can get here after unbind has freed vgdev->vdev.
+	 * The drm_device keeps a reference on the same parent device.
+	 */
+	dma_sync_sgtable_for_cpu(vgdev->ddev->dev, bo->base.sgt,
+				 DMA_FROM_DEVICE);
+	/*
+	 * Release, so a transfer the other way that skips its wait on the
+	 * strength of this cannot go on to read the backing pages before the
+	 * sync above is visible. Nothing orders the two otherwise: where the
+	 * mapping bounces on a coherent device the sync is a plain copy, and
+	 * dma_direct_sync_sg_for_cpu() emits its barrier only for the
+	 * non-coherent case.
+	 */
+	smp_store_release(&bo->from_host_pending, false);
+}
+
 void virtio_gpu_dequeue_ctrl_func(struct work_struct *work)
 {
 	struct virtio_gpu_device *vgdev =
@@ -263,25 +289,8 @@ void virtio_gpu_dequeue_ctrl_func(struct work_struct *work)
 	 * virtio_gpu_fence_event_process() also signals every earlier fence in
 	 * the same context, so any entry there may signal this entry's fence.
 	 */
-	list_for_each_entry(entry, &reclaim_list, list) {
-		if (entry->sync_for_cpu) {
-			struct virtio_gpu_object *bo =
-				gem_to_virtio_gpu_obj(entry->objs->objs[0]);
-
-			dma_sync_sgtable_for_cpu(vgdev->vdev->dev.parent,
-						 bo->base.sgt, DMA_FROM_DEVICE);
-			/*
-			 * Release, so a transfer the other way that skips its
-			 * wait on the strength of this cannot go on to read
-			 * the backing pages before the sync above is visible.
-			 * Nothing orders the two otherwise: where the mapping
-			 * bounces on a coherent device the sync is a plain
-			 * copy, and dma_direct_sync_sg_for_cpu() emits its
-			 * barrier only for the non-coherent case.
-			 */
-			smp_store_release(&bo->from_host_pending, false);
-		}
-	}
+	list_for_each_entry(entry, &reclaim_list, list)
+		virtio_gpu_vbuf_sync_for_cpu(vgdev, entry);
 
 	list_for_each_entry(entry, &reclaim_list, list) {
 		resp = (struct virtio_gpu_ctrl_hdr *)entry->resp_buf;
@@ -397,6 +406,9 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	if (vgdev->has_indirect)
 		elemcnt = 1;
 
+	if (!vq)
+		return -ENODEV;
+
 	if (vq->num_free < elemcnt)
 		return -ENOMEM;
 
@@ -425,6 +437,31 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
 	return 0;
 }
 
+/*
+ * A command which cannot be queued still has to give up its objects and
+ * signal its fence, which would otherwise never happen.
+ */
+static void virtio_gpu_drop_vbuf(struct virtio_gpu_device *vgdev,
+				 struct virtio_gpu_vbuffer *vbuf,
+				 struct virtio_gpu_fence *fence)
+{
+	virtio_gpu_vbuf_sync_for_cpu(vgdev, vbuf);
+	if (fence) {
+		dma_fence_set_error(&fence->f, -ENODEV);
+		dma_fence_signal(&fence->f);
+		if (fence->e) {
+			drm_send_event(vgdev->ddev, &fence->e->base);
+			fence->e = NULL;
+		}
+	}
+	if (vbuf->objs) {
+		if (fence)
+			virtio_gpu_array_unlock_resv(vbuf->objs);
+		virtio_gpu_array_put_free(vbuf->objs);
+	}
+	free_vbuf(vgdev, vbuf);
+}
+
 static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 				     struct virtio_gpu_vbuffer *vbuf,
 				     struct virtio_gpu_fence *fence,
@@ -436,10 +473,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	struct virtqueue *vq = vgdev->ctrlq.vq;
 	int ret, idx;
 
-	if (!drm_dev_enter(vgdev->ddev, &idx)) {
-		if (fence && vbuf->objs)
-			virtio_gpu_array_unlock_resv(vbuf->objs);
-		free_vbuf(vgdev, vbuf);
+	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 		return -ENODEV;
 	}
 
@@ -459,10 +494,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 		 * synchronize_srcu() wait in drm_dev_unplug().
 		 */
 		if (vgdev->vqs_released) {
-			if (fence && vbuf->objs)
-				virtio_gpu_array_unlock_resv(vbuf->objs);
-			free_vbuf(vgdev, vbuf);
 			drm_dev_exit(idx);
+			virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 			return -ENODEV;
 		}
 		goto again;
@@ -580,7 +613,7 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev)
 {
 	bool notify;
 
-	if (!atomic_read(&vgdev->pending_commands))
+	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
 		return;
 
 	atomic_set(&vgdev->pending_commands, 0);
@@ -594,7 +627,7 @@ void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 {
 	bool notify;
 
-	if (!atomic_read(&vgdev->pending_commands))
+	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
 		return;
 
 	spin_lock(&vgdev->ctrlq.qlock);
@@ -620,7 +653,7 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
@@ -1064,6 +1097,7 @@ int virtio_gpu_cmd_get_capset(struct virtio_gpu_device *vgdev,
 	struct virtio_gpu_drv_cap_cache *cache_ent;
 	struct virtio_gpu_drv_cap_cache *search_ent;
 	void *resp_buf;
+	int ret;
 
 	*cache_p = NULL;
 
@@ -1073,6 +1107,10 @@ int virtio_gpu_cmd_get_capset(struct virtio_gpu_device *vgdev,
 	if (version > vgdev->capsets[idx].max_version)
 		return -EINVAL;
 
+	/* The entry for a dropped command would never become valid. */
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	cache_ent = kzalloc_obj(*cache_ent);
 	if (!cache_ent)
 		return -ENOMEM;
@@ -1125,9 +1163,19 @@ int virtio_gpu_cmd_get_capset(struct virtio_gpu_device *vgdev,
 	cmd_p->capset_id = cpu_to_le32(vgdev->capsets[idx].id);
 	cmd_p->capset_version = cpu_to_le32(version);
 	*cache_p = cache_ent;
-	virtio_gpu_queue_ctrl_buffer(vgdev, vbuf);
+	ret = virtio_gpu_queue_ctrl_buffer(vgdev, vbuf);
+	if (ret) {
+		/*
+		 * No reply will make the entry valid. It may already have been
+		 * looked up, so keep it, but under an id which no capset has.
+		 */
+		spin_lock(&vgdev->display_info_lock);
+		cache_ent->id = 0;
+		spin_unlock(&vgdev->display_info_lock);
+		*cache_p = NULL;
+	}
 
-	return 0;
+	return ret;
 }
 
 int virtio_gpu_cmd_get_edids(struct virtio_gpu_device *vgdev)
@@ -1455,7 +1503,13 @@ virtio_gpu_cmd_resource_assign_uuid(struct virtio_gpu_device *vgdev,
 	cmd_p->resource_id = cpu_to_le32(bo->hw_res_handle);
 
 	vbuf->objs = objs;
-	virtio_gpu_queue_ctrl_buffer(vgdev, vbuf);
+	if (virtio_gpu_queue_ctrl_buffer(vgdev, vbuf)) {
+		/* Dropped: no reply will end the wait on uuid_state. */
+		spin_lock(&vgdev->resource_export_lock);
+		bo->uuid_state = STATE_ERR;
+		spin_unlock(&vgdev->resource_export_lock);
+		wake_up_all(&vgdev->resp_wq);
+	}
 	return 0;
 }
 
@@ -1504,7 +1558,15 @@ int virtio_gpu_cmd_map(struct virtio_gpu_device *vgdev,
 	cmd_p->offset = cpu_to_le64(offset);
 	vbuf->objs = objs;
 
-	virtio_gpu_queue_ctrl_buffer(vgdev, vbuf);
+	if (virtio_gpu_queue_ctrl_buffer(vgdev, vbuf)) {
+		/* Dropped: no reply will end the wait on map_state. */
+		struct virtio_gpu_object_vram *vram = to_virtio_gpu_vram(bo);
+
+		spin_lock(&vgdev->host_visible_lock);
+		vram->map_state = STATE_ERR;
+		spin_unlock(&vgdev->host_visible_lock);
+		wake_up_all(&vgdev->resp_wq);
+	}
 	return 0;
 }
 
-- 
2.56.1

