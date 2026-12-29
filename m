Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573395;
	b=Ny7BNsckl8hVJ6mlz3qa/F7of+g0EWklf5Th5sGCayIMQimGQcdbK0yl5Uryok2w6o9a
	 6vNkXNN4cWGlJKke6LI+k40xkw+WNfpPO0Dfb7GM1DEy9rhlgTlqsZ0gcs3+F5wG1Qgee
	 QX3KLgiZruS8f1WtXP9ioTpWTdpplqaqML9+iZFjUTAf/f2YcCil7ukDTEEg7QDrAw0fg
	 kKyyJ4dG53M1sm7sppYSegi6TU6l2RT5QSBy+DwnsYawdJs90bvR3N+5gGhkyTnctmvaZ
	 TLRxdLwNCxvDw/+fndRf+D0976dDoc3fX0wVFbAYS8F/kDiPWhBYm70OppG8cEIo21w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qxQiNe6+0WluuXUHh28vydA4JOoTi7Apjvz5x0R2aMM=;
	b=2aGWT2LSIgsrSRH6W1EwVjGoMl2KL/0N6b36FG/CJBSkBStO3NrAKdOutD0H+/RJSGnF
	 NyxCFmHdKGXLv0ZtaMEfpNcX0blxYv4X9low1/xv21JLDDTs+TgOJYOingPNn/TTCrs/+
	 TJFvO+hkTx8+7ZGIfNSUj7ufzSrEid7fnZF13mZf7owBmsG2zOAipLiUhR01Q42o53IW4
	 /sn8SnMpjCn4ECNsLnoI9/QI50k2YBxAK/E6X6oZgFj953zVxETC1Trikid5xKAsROGQ/
	 9K0ZFJKpi2M5MIlWzqNRVq4QVb+kNaPxS3H4koIFiKAS5Kq/Ne8BG0UM9Xb1TJGFOfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RW10/DuU";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A48E606A335
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 19:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A48E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RW10/DuU
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab58f2d41so15516091eec.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 11:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573393; x=1799178193; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxQiNe6+0WluuXUHh28vydA4JOoTi7Apjvz5x0R2aMM=;
        b=RW10/DuU43uv9Yar7VL2iAH/dIs8ImAB1uMWnYBc9UI5lenoo9S7FLTHI7UjOAa8dm
         bUcKYgCWxts9SE/d/tiw1mr83Df7uDkWnxMCSObxDxIyNcpY5aANOS9QfYE8NAS5dYt8
         eP0/Pm4ltyr/hKwSUvaUuAeP0Uhz/cxR6G/Kpba4F01d4yR3KVhu29K2ZQjvhxpKQ2qr
         czGqyOeJDElAVESxiWSlkr9Shx/7qZ2OAbYavxXtFnNxEaCDAT1Rm/FxoOkCobrpRTPh
         6AQSqwBpdWlLYK+N5A9D7cs6OqJaIVng212FKrE9XqztQvX7ZHUt49PyBHdwmSZGp8dA
         BuwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573393; x=1799178193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qxQiNe6+0WluuXUHh28vydA4JOoTi7Apjvz5x0R2aMM=;
        b=gC0m0fGpYm1WCqvHhJTwC6Mx2YXBicYCFnKoy0xzC6Zhcl2e0MfksJRLB252C+JAeH
         A9cA6tC74VM6LdkqxmVLYMWvXrYTiE/7epcXq0u7baSreCjkhVQNHp8EU1OByMRMUjRG
         M9c1K8AwImad3ghoFE/qFLTtXolPVr5XglX6ShB1T2oj+E73hEOi9L5quFHOWhMu88p3
         +EoLbg/ubKD9QW93TWCzyzZgp8q8M9bRSoNssApE/5xa2C7FXwfl72FYZgcEPF/5I+od
         qF8gSBuDpuxw4j5h0kTTNsTDYMU4a/l/sbZecrsvyDPAU5IBsaNuuqzqvOUkAA1utehB
         yruA==
X-Forwarded-Encrypted: i=1; AL+hErETgaL42hUqjQpmYfxniOeL/+oOoL9l7vsEc9DWY2CBTx8TFvgCGsiOaSoeYjcDSyDHEJsgdvhzCv1J4Efk4w==@lists.linux.dev
X-Gm-Message-State: AB4q+uG4i155ynAqS9szbwFOPNwhD41OAWzveHHCzpDC6dgxiUc5L/S7
	y6vrhQVezyYdIEV+NB0y9fMA0wktMLfFHzC32iITdiRM8zKVM+4CNjfa
X-Gm-Gg: AZFdTZeRr1dpFQ0vymWTZReHrScCXb8cuxphU6iYheodVfU/sjeUGbsy2bP8EF5o61d
	m6CxZ+1wQiP/RSLa8TTevpytwmwUwta0OBQUv1T5X0XCW7Dw0QGRjnGsL/R9E/BsILgk4NY4yOq
	u+cMq/3ATsizibVm8MJRJWwFR+XwwzFhz/4UP8b5HrQ18r+CbK/IsV5qxT++ZbtNh6fVudyL8KP
	aX73B+sDoEE4BjmYY/C23TAZ6Fs43PqHhTi9jbM5jbE4fQzdQVXJ7qlrQRgjqHuUKIJO78nsHQZ
	IBmFYLtRq7MYtEkxK3/TX5QmLIVhEVpEo0o2vSDdnF4ZYossYhaaQaK7kzJ+JozaRRaig+1iXwB
	zlD+WKprUFSCne7/WEuKoTh1DhxATqA7953if5Z7+YhTLtLkHE7tQDP/2AS99Nkk//h0TvTYkfI
	CCXbVyq7R69wUROMNtK7NpI0bqSQ0W1KZWXpJ+mxxnXfjS7/RDvrz4NCZd7TZGc+P2AnpTQejj6
	hiQY73h3HekRi+6KYs9yVGuiHt3AmxOs0j6KZYifi40fPyzxHAcUVSFlV3ficgr4PLD3Hq0UUJW
	BQgNGqX072U0Lspj8ATN99Cyyesakbvuz+44dIueJoCqR31Gje0tk4C7ffV5Hg+CIoIehG2T02Y
	/ppVic1iMtd+g
X-Received: by 2002:a05:7300:3b1a:b0:38d:8e2:1cae with SMTP id 5a478bee46e88-38d08e2207fmr29767771eec.26.1798573393002;
        Tue, 29 Dec 2026 11:43:13 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm38169039eec.18.2026.12.29.11.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:43:12 -0800 (PST)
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
Subject: [PATCH v6 1/4] drm/virtio: don't use freed virtqueues after a failed resume
Date: Wed, 30 Dec 2026 01:12:56 +0530
Message-ID: <20261229194259.3341229-2-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229194259.3341229-1-wahidzk0091@gmail.com>
References: <20261229194259.3341229-1-wahidzk0091@gmail.com>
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
 drivers/gpu/drm/virtio/virtgpu_vq.c    | 113 ++++++++++++++++++-------
 5 files changed, 109 insertions(+), 33 deletions(-)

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
index d99fb9e326e..9899b91db3a 100644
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
@@ -1073,6 +1106,10 @@ int virtio_gpu_cmd_get_capset(struct virtio_gpu_device *vgdev,
 	if (version > vgdev->capsets[idx].max_version)
 		return -EINVAL;
 
+	/* The entry for a dropped command would never become valid. */
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	cache_ent = kzalloc_obj(*cache_ent);
 	if (!cache_ent)
 		return -ENOMEM;
@@ -1455,7 +1492,13 @@ virtio_gpu_cmd_resource_assign_uuid(struct virtio_gpu_device *vgdev,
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
 
@@ -1504,7 +1547,15 @@ int virtio_gpu_cmd_map(struct virtio_gpu_device *vgdev,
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

