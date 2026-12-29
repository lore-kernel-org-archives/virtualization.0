Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563673;
	b=5EEyxhMua7cEs4/V3FZsREqDXWI98FcSFHyHV9R0TMVU29T/e6Yl2r4iRrYgUGDDbhJI
	 mdnUGwkLVBK7dLIXZNBKR/s4VjKTF8nhF8soRNzM6N6l0f9sYhSxrWrggvI30o0rdJCTM
	 7exzNmOrcRkb41fHChIRew/tYP/XgMVL37xaE6mYOGBkvRccjiCG36Re79Xp35P65D7Gs
	 Z/NtG9u/bnfxG1NboPr1AtWgbIBza8AhFBIlhCi53qvUABFWxp0HQrcU4Fj6IMPe07/Um
	 xX4f/niimCGxVWninBbbjzcErUJcxgql4STrBqkSObjXY/j1oKaa7S3Wy9hqe73CEPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jce8q6V0Ktc4zZAfh5hpqWqFHfp8ouzivOsAzl7hLp0=;
	b=5VoxHFsUNspLAG+z9QYPBK2NW+YixdWvZZzu0OjFhqoIXQH3vX+VWUWT8yn1UoHTQLVy
	 +QXlCS8wXy+ie0GS7RkO4Ss1MU51DRUqCpZho/98dPudtsUvz86q68JB5sisWwGh+9+8w
	 ZqUYz2kPKgl+GM8PVlIflZbS0QQYc5ZOmvYf4e3UsclEHtRnmUNW0vFH1isSAaJaeC3Gm
	 AQapaYnVeheOJzH/6hcC20soBdOoYGYooO3+QbuB+t0aMVPO+Cb82Ajv9jEgcWhSS9Tn3
	 /4UjneLuUXfiMaZ971T9HAUQuWn9+bk+zU+pa9FyRjYJ4rYR7EgmqgN54G+ced1UnmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Piola5X3;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A1B606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 17:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A1B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Piola5X3
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce3cb325425so2561434a12.1
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 09:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563672; x=1799168472; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jce8q6V0Ktc4zZAfh5hpqWqFHfp8ouzivOsAzl7hLp0=;
        b=Piola5X3LP46PTjnWtChcxSShiDcc/uIsaSIfYXsNaUs9GiQ/0sOj1IR/SQQmfsQk/
         NWYqMwfYcqRb+Q2gzI/Wl8CDkQvSQnj8jbTJLpR4cKSTHcL/GIHBqnmyPIyatht6l5SF
         eK5eiGEAfUjnM5j+XVvsXLrVFHhBYW+6TfnPTN6fRPAWRfC0WhtrwFXMvUPI6MQQLTrB
         ukIt0jgNu3rHLdyw1vOLugpmVZapA5CQm4OXoJNDKnJyJPehiF7fbgbiX3uwzs7c7Naz
         V5i8si+eKwO6js36ATc/QFRcfS2FNA+ewDiohLpfkN3uWCOrTC71l0q3XPLdEyC4/s5R
         OMeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563672; x=1799168472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jce8q6V0Ktc4zZAfh5hpqWqFHfp8ouzivOsAzl7hLp0=;
        b=U9WXEotuFsdzN7YidVC9UCAeq6RyaVAmibA02vxU13Mp6LFBJ7SXVH8vMeRwVW2atB
         iO3caDiJ+pw4hZedkFyCYLqpVZhSOoqfP+kwWmxUbhj4OzI7/8D9suc/yoqThEHdV9Fu
         MEZY3lj0bw7YeC7EUgpwLM3RddSGkzuYgolOoI4lLXVNmiF/cVstWjbF6Z6PdUliHszs
         /Q+P7BpeKs8QdwHjVTBbBYXGZeJYwhCxpWByGaHgj89fdAIYjYWiLNy8WNtxUfCGCrgm
         z7kMcrmnSt4xDXLARon68lfO0JQ+Bmx7VQA0xMXj/zkiVaRYnfJZ0vzEd/fDyRY53nyK
         7fRw==
X-Forwarded-Encrypted: i=1; AL+hErH+436Txx2wmZ+TrZHkCOMQXVnvTKofye4NT0Zx2ypFcU0fnZDyy/rPGBqtNxvTmGFDrv7+H/9ZyTMsKEETUg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGWgPRImaQlCoV0JAtSS6irU13lg3opsJKYO3n7eZozbA371iSk
	hwv2dxHMz7iaJXJoOYDRZm175YTvZ6LiTsjlg/fjF19+Po3/XdSfx3dLbO87SrPpsGQ=
X-Gm-Gg: AZFdTZfkewRww+cVlDVNdpaVyITMSwRGMBlJ+CJrn1XG0jqUqyadB+09c74iGqL9ciM
	cC2CrHl6Xpup0eyYCrVQF7rl4EAMop+DR0SWvxdzrNf8xy5Dy8/cqb333Fnqw62+YpHAVg7hR77
	ShbsVfgjkb77nWJiMkx/TyI15FOw52NzDQYyutU49Djn0WGcuEgdMeZ4luCB2QPnEuw2KMac4JL
	VXoT901yN68qTQdSA+fCxReYvpdCsAfJAaOUnZoedVUAx4JDkewwHI4hQEUUj4aJeG12UfF9i4J
	4xCKeRPrldZhfWe57A9hFe84zLRQ+5fUvEhMrDa7P8av7IElUrryKDo/O8zdo3i7bP/R8YMMt8U
	qsZTYDyrPU58iv8OySPJWwUpBNLQu23Ml1eYJkfPcqutIVTZx15cISUxFz18c0AjbHIzi/YQEvA
	1gKs/uE3+okEKsPKJ1PJ+RI40MCKJpzmUbLzTT35xM0b7lpYs5op1v53wwRUfa2Y6nIrCkw6dS+
	MBES1aVcM2dPMzPYkR7xinnY7xlCiGsWXaq0jvwJeOuGljJ8k6xWdAbFhUZgEWh8uiOgfkVb7dk
	zoPV9d1DC91VC5+eJGlvGN0zfXVpDjlONu4QvDK8TxaWFxzNUMGM9Ha0zYzUUDSOr2XnTNddp4O
	V2adh4oEx4zKL
X-Received: by 2002:a05:6a20:7fa3:b0:42f:5df7:7088 with SMTP id adf61e73a8af0-430de1f1614mr22312315637.51.1798563672150;
        Tue, 29 Dec 2026 09:01:12 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm22173201a12.23.2026.12.29.09.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:01:09 -0800 (PST)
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
Subject: [PATCH 2/4] drm/virtio: stop the queues before deleting them on suspend
Date: Tue, 29 Dec 2026 22:30:47 +0530
Message-ID: <20261229170049.3268035-3-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229170049.3268035-1-wahidzk0091@gmail.com>
References: <20261229170049.3268035-1-wahidzk0091@gmail.com>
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

virtgpu_freeze() waits for the queues to drain and then deletes them, but
nothing keeps the queues empty. A completion which arrives during the wait
schedules the dequeue work, which can schedule obj_free_work, and releasing
an object queues a command. A worker can then use a virtqueue which is
being reset or deleted.

Stop each queue under its lock once it has drained, so that no command is
added afterwards, and after the device reset wait for the workers before
deleting the virtqueues. Reopen the queues on resume once the device is
ready. Stop the cursor queue first: at this point only the control queue is
still fed by workers, so no command is lost if the suspend is abandoned
because a queue does not drain.

Two users touch a virtqueue without the lock. A kick is sent after the lock
is dropped, so send it inside an RCU read-side section and wait for a grace
period before deleting the virtqueues. A caller waiting for free space can
wake after the virtqueue is gone, so check for space under the lock.

Found by code review. Not reproduced.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c   | 24 +++++--
 drivers/gpu/drm/virtio/virtgpu_drv.h   |  4 ++
 drivers/gpu/drm/virtio/virtgpu_plane.c |  4 +-
 drivers/gpu/drm/virtio/virtgpu_vq.c    | 91 +++++++++++++++++++++++---
 4 files changed, 107 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index edd287e03e8..1b5ca5e3ce1 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -219,19 +219,32 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	flush_work(&vgdev->cursorq.dequeue_work);
 	flush_work(&vgdev->config_changed_work);
 
-	error = virtio_gpu_wait_queue(&vgdev->ctrlq, vgdev->ctrlq.vq->num_max);
+	error = virtio_gpu_stop_queue(&vgdev->cursorq);
 	if (error) {
-		DRM_ERROR("ctrlq wait failed: %d\n", error);
+		DRM_ERROR("cursorq wait failed: %d\n", error);
 		goto err_resume;
 	}
 
-	error = virtio_gpu_wait_queue(&vgdev->cursorq, vgdev->cursorq.vq->num_max);
+	error = virtio_gpu_stop_queue(&vgdev->ctrlq);
 	if (error) {
-		DRM_ERROR("cursorq wait failed: %d\n", error);
+		DRM_ERROR("ctrlq wait failed: %d\n", error);
 		goto err_resume;
 	}
 
 	virtio_reset_device(vdev);
+
+	/* Kicks are sent without the queue lock, wait for any still running. */
+	synchronize_rcu();
+
+	/*
+	 * The queues are stopped and the device cannot interrupt any more. Wait
+	 * for workers which may still be using a virtqueue before deleting
+	 * them, obj_free_work last as the ctrl dequeue work can schedule it.
+	 */
+	flush_work(&vgdev->ctrlq.dequeue_work);
+	flush_work(&vgdev->cursorq.dequeue_work);
+	flush_work(&vgdev->obj_free_work);
+
 	/* Commands must fail until virtgpu_restore() finds new ones. */
 	vgdev->ctrlq.vq = NULL;
 	vgdev->cursorq.vq = NULL;
@@ -240,6 +253,7 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	return 0;
 
 err_resume:
+	virtio_gpu_start_queue(&vgdev->cursorq);
 	virtgpu_hibernation_restore(vgdev);
 
 	drm_mode_config_helper_resume(dev);
@@ -267,6 +281,8 @@ static int virtgpu_restore(struct virtio_device *vdev)
 	}
 
 	virtio_device_ready(vdev);
+	virtio_gpu_start_queue(&vgdev->ctrlq);
+	virtio_gpu_start_queue(&vgdev->cursorq);
 
 	virtgpu_hibernation_restore(vgdev);
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h b/drivers/gpu/drm/virtio/virtgpu_drv.h
index 7ff4ba6de92..0d8120c7205 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.h
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.h
@@ -235,6 +235,8 @@ struct virtio_gpu_plane_state {
 struct virtio_gpu_queue {
 	struct virtqueue *vq;
 	spinlock_t qlock;
+	/* Set under qlock: the queue takes no more commands. */
+	bool stopped;
 	wait_queue_head_t ack_queue;
 	struct work_struct dequeue_work;
 	uint32_t seqno;
@@ -465,6 +467,8 @@ void virtio_gpu_dequeue_cursor_func(struct work_struct *work);
 void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev);
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev);
 int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem);
+int virtio_gpu_stop_queue(struct virtio_gpu_queue *vgvq);
+void virtio_gpu_start_queue(struct virtio_gpu_queue *vgvq);
 
 int
 virtio_gpu_cmd_resource_assign_uuid(struct virtio_gpu_device *vgdev,
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index ca6f9202fd4..60768f06f94 100644
--- a/drivers/gpu/drm/virtio/virtgpu_plane.c
+++ b/drivers/gpu/drm/virtio/virtgpu_plane.c
@@ -551,8 +551,8 @@ static void virtio_panic_flush(struct drm_plane *plane)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	struct drm_rect rect;
 
-	/* No virtqueues after a failed resume, queuing would only leak. */
-	if (!vgdev->ctrlq.vq)
+	/* No usable virtqueue, queuing would only leak. */
+	if (!vgdev->ctrlq.vq || vgdev->ctrlq.stopped)
 		return;
 
 	rect.x1 = 0;
diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index 219fa859204..dca1d9826be 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -402,7 +402,7 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	if (vgdev->has_indirect)
 		elemcnt = 1;
 
-	if (!vq)
+	if (!vq || vgdev->ctrlq.stopped)
 		return -ENODEV;
 
 	if (vq->num_free < elemcnt)
@@ -433,6 +433,50 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
 	return 0;
 }
 
+/*
+ * Wait for the queue to drain and, with nothing left in flight, stop it so that
+ * it can be deleted. Workers can queue commands until then.
+ */
+int virtio_gpu_stop_queue(struct virtio_gpu_queue *vgvq)
+{
+	int ret;
+
+	for (;;) {
+		ret = virtio_gpu_wait_queue(vgvq, vgvq->vq->num_max);
+		if (ret)
+			return ret;
+
+		spin_lock(&vgvq->qlock);
+		if (vgvq->vq->num_free == vgvq->vq->num_max)
+			break;
+		spin_unlock(&vgvq->qlock);
+	}
+	vgvq->stopped = true;
+	spin_unlock(&vgvq->qlock);
+
+	return 0;
+}
+
+void virtio_gpu_start_queue(struct virtio_gpu_queue *vgvq)
+{
+	spin_lock(&vgvq->qlock);
+	vgvq->stopped = false;
+	spin_unlock(&vgvq->qlock);
+}
+
+/* The virtqueue can be deleted and replaced while a caller sleeps. */
+static bool virtio_gpu_queue_has_room(struct virtio_gpu_queue *vgvq,
+				      unsigned int num_elem)
+{
+	bool ret;
+
+	spin_lock(&vgvq->qlock);
+	ret = vgvq->stopped || vgvq->vq->num_free >= num_elem;
+	spin_unlock(&vgvq->qlock);
+
+	return ret;
+}
+
 /*
  * A command which cannot be queued still has to give up its objects and
  * signal its fence, which would otherwise never happen.
@@ -466,10 +510,10 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 				     int outcnt,
 				     int incnt)
 {
-	struct virtqueue *vq = vgdev->ctrlq.vq;
+	struct virtqueue *vq;
 	int ret, idx;
 
-	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!vgdev->ctrlq.vq || !drm_dev_enter(vgdev->ddev, &idx)) {
 		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 		return -ENODEV;
 	}
@@ -480,11 +524,20 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 again:
 	spin_lock(&vgdev->ctrlq.qlock);
 
+	if (vgdev->ctrlq.stopped) {
+		spin_unlock(&vgdev->ctrlq.qlock);
+		drm_dev_exit(idx);
+		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
+		return -ENODEV;
+	}
+
+	vq = vgdev->ctrlq.vq;
 	if (vq->num_free < elemcnt) {
 		spin_unlock(&vgdev->ctrlq.qlock);
 		virtio_gpu_notify(vgdev);
 		wait_event(vgdev->ctrlq.ack_queue,
-			   vq->num_free >= elemcnt || vgdev->vqs_released);
+			   virtio_gpu_queue_has_room(&vgdev->ctrlq, elemcnt) ||
+			   vgdev->vqs_released);
 		/*
 		 * Set by virtio_gpu_release_vqs() to unblock
 		 * synchronize_srcu() wait in drm_dev_unplug().
@@ -621,18 +674,26 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev)
 
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 {
+	struct virtqueue *vq;
 	bool notify;
 
-	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
+	if (!atomic_read(&vgdev->pending_commands))
 		return;
 
 	spin_lock(&vgdev->ctrlq.qlock);
+	vq = vgdev->ctrlq.vq;
+	if (!vq || vgdev->ctrlq.stopped) {
+		spin_unlock(&vgdev->ctrlq.qlock);
+		return;
+	}
 	atomic_set(&vgdev->pending_commands, 0);
-	notify = virtqueue_kick_prepare(vgdev->ctrlq.vq);
+	notify = virtqueue_kick_prepare(vq);
+	rcu_read_lock();
 	spin_unlock(&vgdev->ctrlq.qlock);
 
 	if (notify)
-		virtqueue_notify(vgdev->ctrlq.vq);
+		virtqueue_notify(vq);
+	rcu_read_unlock();
 }
 
 static int virtio_gpu_queue_ctrl_buffer(struct virtio_gpu_device *vgdev,
@@ -644,12 +705,12 @@ static int virtio_gpu_queue_ctrl_buffer(struct virtio_gpu_device *vgdev,
 static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 				    struct virtio_gpu_vbuffer *vbuf)
 {
-	struct virtqueue *vq = vgdev->cursorq.vq;
+	struct virtqueue *vq;
 	struct scatterlist *sgs[1], ccmd;
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!vgdev->cursorq.vq || !drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
@@ -660,11 +721,19 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 
 	spin_lock(&vgdev->cursorq.qlock);
 retry:
+	if (vgdev->cursorq.stopped) {
+		spin_unlock(&vgdev->cursorq.qlock);
+		free_vbuf(vgdev, vbuf);
+		drm_dev_exit(idx);
+		return;
+	}
+	vq = vgdev->cursorq.vq;
 	ret = virtqueue_add_sgs(vq, sgs, outcnt, 0, vbuf, GFP_ATOMIC);
 	if (ret == -ENOSPC) {
 		spin_unlock(&vgdev->cursorq.qlock);
 		wait_event(vgdev->cursorq.ack_queue,
-			   vq->num_free >= outcnt || vgdev->vqs_released);
+			   virtio_gpu_queue_has_room(&vgdev->cursorq, outcnt) ||
+			   vgdev->vqs_released);
 		/* See comment in virtio_gpu_queue_ctrl_sgs(). */
 		if (vgdev->vqs_released) {
 			free_vbuf(vgdev, vbuf);
@@ -682,10 +751,12 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 		notify = virtqueue_kick_prepare(vq);
 	}
 
+	rcu_read_lock();
 	spin_unlock(&vgdev->cursorq.qlock);
 
 	if (notify)
 		virtqueue_notify(vq);
+	rcu_read_unlock();
 
 	drm_dev_exit(idx);
 }
-- 
2.56.1

