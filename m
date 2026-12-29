Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569780;
	b=LxzDZEOJ3w5QwZ05Gr9rfxOo2uTWDG6e7l85Cor8ZKQUYoIeGZkg3imsryKlIYWC3uHL
	 wwIxhRwXg9x+NvW9RDx338PFugLmCnszO9t5B4KavMHhwMQuC8I4OJlP+En5Dg4IkoFWb
	 A1M6cV5GtlqR7po4VbuH00PJ7raEDwgqpxd49L7OuqDx3APad5zjhb0Sn6mcr0DjSGfcA
	 VGbQgKl/Pc/oWQr7lpuPVxrlLVgOwr/2c+wKrKUGbW4HrhsgsDERsn1SghJhqoXchUUcc
	 EZUXcZmJMmus3KzhizSxQVGXQ28sK3xSRsb7dld5gL0YEMvwNBo+3vHnajT0dB+g7sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZLf9pYxtYL/oB3p6IWKZW3STYd970NaTFrObZxyP9CM=;
	b=SUnBk9g3+iHkHN4nNrhDZz+y43cjlRMUroepD30lMvFi/Ara1nihOF7ua+4ImCBEgG69
	 R7j25Ns9j1/GmVhEiCLomtdfd/HvGsY5t1FcmmaPBQG5sb4jJ934IWBeCCDZsP1umxlAK
	 5nqZWPNuHBTE03iV9CEo9Jio9opcJsUUFYdId5NEGZU5POvyCWWz9IxdankI6L81EOZ1w
	 PTCPmLemm4Xp9QPXjR5Zm2AWg1bFIlDW80Wnq3QMb8X+9DzOBOtY0Z32wsdg2MVtHwUkI
	 dBgG/Drie26iSCic4slV9s5tfEHIxLzHNPbf2AnufROyrCUxcHq0ETrD+rfFymYwsBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1l7FyuI;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F93606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 18:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F93606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1l7FyuI
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1dc305320baso1383533c88.1
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 10:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569779; x=1799174579; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZLf9pYxtYL/oB3p6IWKZW3STYd970NaTFrObZxyP9CM=;
        b=w1l7FyuIVXyFWxHmguXuS1i/cqedvfHrgNGlRkdvZXa+zYpz2T4UxyA2xPw+Ece8q4
         YthMJEo+z8x4bRf7oKLouq2TWyZMtdGGzDlSPNPHpni3v972J3CMLWbwl6MCgJu8AuAT
         iAZIRFRFeNEjh93wdsppy2ZqYnVnzKwlHiguF1SBopLS6gMARpeQFoOkn2nzFU1pPQDW
         zzTzxA8g4EjR+zamr/F8nzKwbYw5lmMZBbxDmWaoeCH7+Z5l2hss5ba5Q0+bJpz1GDyg
         9B/umZ5UgIZOsV390DZLb54PPKWwMYIcBc3Akzq9+4jRnfU/Londt+5XUeOgePCUaKhZ
         GhTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569779; x=1799174579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZLf9pYxtYL/oB3p6IWKZW3STYd970NaTFrObZxyP9CM=;
        b=s5E1M5q33q/9d3uGiF5nhmqAEB9QARjFgvPtHjxNHvrBDAwZPdJoWBF/8LSTzpS9aw
         lkEmQDGE/ZMnKFzpVvSZ3wd1gjV1v49x061GOQD1Kj4rGwYDTyVJHZ1KF1PUXALfpQ/9
         YvM4cDXM5JZGMgu08p2w8I4e+HUHv+n1+ep4uMGq/aIRKSJFLk4iV8I+ahDHHts9Mnjf
         PItwTO+w7nuAjtS7m9gZkry88mzntTKM2j7wm2KW/Ud+jYwRz00aeTM/MFtS4rWdEyRY
         VZILPQc96+3a7GwkbyFqNlw6uxOcubFKCiRy5x12sBxtdt5S0KWqdT/1dlljQi5ld6WF
         AZ1Q==
X-Forwarded-Encrypted: i=1; AL+hErEbbfH5xy8Oe1vfp2bbCkgpPvp8xusfOha4HkFZ64agxZozauPhww4EShUYU3XSVYGaYvvS6mRZt7GgyMBWiA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHL9i5Rg1mqVmZ3FE5bZ8LCipotMmRyBP7Fb7iOWwh75kWJcTla
	0403OG+s2wsFcczBUUmU/dn7CJZ/d9bBHPnXKeXf1+syFtNvyp/euxVy
X-Gm-Gg: AZFdTZcq0AFMaBPAJg1PoK59EyYRZRqXG3EC3OfP41W8s7CNZbetUIiOdOVcP/P+GzT
	YMAfZBWlbxjvLD9o0yIaES5w3Qz8hgEx8PJ+P9zOUkDeUsHvXyVJDZRotDsIsnvCFju16ctzsSg
	NiGJoqqFlKFW8Bfn1N2LH0bqLwDX2Q3EVoYTkngrbd4FUYmZFIhBc3vxLrI8Tt6/2vZXY+8cOSL
	GwyR/LAFIzWF2DPdtWW+7y8x4fumHhMhHKOqS2whljA/4Y/ay9ok6koXEOFR5r15Q74Dv14FvOs
	WMXs65luMrALZeljw5fgwhupQRpmM51XWFDzkjM2r0LIcM3Se8A5B5Dwpr5Jbjewjpb+9hB5xyT
	8p1MYW3o9J2T3n70lToKtfB1Y7dAheFhpkpEg4j6b033Bl1m/U8w11ab5sw6/LRny+a5dEwzoxh
	2Um7z+DZ3L74cWUUi8QeEP/oOLt0FGgJrk6oKdFB5IVgDZw01lQy7LINsM2EIeKjPMh/OzUPIFJ
	DuicadkzDad6YjOncyqES/wiko9SZ+FEP2DdD6sO5Z+mchP4oHoTFWHSsUIBFlepOLafuXnYw54
	JxRk/btD/xQ/I/wYbWVWEC4mr3lv+0ZOhP6mjCcjdGambAfcXXoRWGsMi44qQbpdu7cicB7SGCU
	sEh4/sYQXD12wMElgZALEpBaq3JWLhl5ffQ==
X-Received: by 2002:a05:7300:2d07:b0:38d:1698:8bd7 with SMTP id 5a478bee46e88-38d16989053mr28920740eec.23.1798569778629;
        Tue, 29 Dec 2026 10:42:58 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm22381291eec.5.2026.12.29.10.42.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:42:58 -0800 (PST)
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
Subject: [PATCH v5 2/4] drm/virtio: stop the queues before deleting them on suspend
Date: Wed, 30 Dec 2026 00:12:35 +0530
Message-ID: <20261229184237.3310076-3-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229184237.3310076-1-wahidzk0091@gmail.com>
References: <20261229184237.3310076-1-wahidzk0091@gmail.com>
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

The queue also looks empty before the completions which emptied it have
released their objects, so wait for the workers as well before stopping it,
or the release of a resource would never reach the host.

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

Found by review. The lost release was reproduced in QEMU by holding back
the completion of a transfer until suspend waits for the queue. The other
races were not reproduced.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c   |  24 +++++-
 drivers/gpu/drm/virtio/virtgpu_drv.h   |   6 +-
 drivers/gpu/drm/virtio/virtgpu_plane.c |   4 +-
 drivers/gpu/drm/virtio/virtgpu_vq.c    | 111 ++++++++++++++++++++++---
 4 files changed, 127 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index edd287e03e8..09b0d1bf5ba 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -219,19 +219,32 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	flush_work(&vgdev->cursorq.dequeue_work);
 	flush_work(&vgdev->config_changed_work);
 
-	error = virtio_gpu_wait_queue(&vgdev->ctrlq, vgdev->ctrlq.vq->num_max);
+	error = virtio_gpu_stop_queue(vgdev, &vgdev->cursorq);
 	if (error) {
-		DRM_ERROR("ctrlq wait failed: %d\n", error);
+		DRM_ERROR("cursorq wait failed: %d\n", error);
 		goto err_resume;
 	}
 
-	error = virtio_gpu_wait_queue(&vgdev->cursorq, vgdev->cursorq.vq->num_max);
+	error = virtio_gpu_stop_queue(vgdev, &vgdev->ctrlq);
 	if (error) {
-		DRM_ERROR("cursorq wait failed: %d\n", error);
+		DRM_ERROR("ctrlq wait failed: %d\n", error);
 		goto err_resume;
 	}
 
+	/* Kicks are sent without the queue lock, wait for any still running. */
+	synchronize_rcu();
+
 	virtio_reset_device(vdev);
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
index 7ff4ba6de92..2d46daca22b 100644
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
@@ -464,7 +466,9 @@ void virtio_gpu_dequeue_ctrl_func(struct work_struct *work);
 void virtio_gpu_dequeue_cursor_func(struct work_struct *work);
 void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev);
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev);
-int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem);
+int virtio_gpu_stop_queue(struct virtio_gpu_device *vgdev,
+			  struct virtio_gpu_queue *vgvq);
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
index 9899b91db3a..81d60cb18ee 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -406,7 +406,7 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	if (vgdev->has_indirect)
 		elemcnt = 1;
 
-	if (!vq)
+	if (!vq || vgdev->ctrlq.stopped)
 		return -ENODEV;
 
 	if (vq->num_free < elemcnt)
@@ -423,7 +423,8 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	return 0;
 }
 
-int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
+static int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq,
+				 unsigned int num_elem)
 {
 	int ret;
 
@@ -437,6 +438,67 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
 	return 0;
 }
 
+/*
+ * Wait for the queue to drain and, with nothing left in flight, stop it so that
+ * it can be deleted. Workers can queue commands until then.
+ */
+int virtio_gpu_stop_queue(struct virtio_gpu_device *vgdev,
+			  struct virtio_gpu_queue *vgvq)
+{
+	bool empty;
+	u32 seqno;
+	int ret;
+
+	for (;;) {
+		ret = virtio_gpu_wait_queue(vgvq, vgvq->vq->num_max);
+		if (ret)
+			return ret;
+
+		spin_lock(&vgvq->qlock);
+		empty = vgvq->vq->num_free == vgvq->vq->num_max;
+		seqno = vgvq->seqno;
+		spin_unlock(&vgvq->qlock);
+		if (!empty)
+			continue;
+
+		/*
+		 * The queue looks empty before the last completions have
+		 * released their objects, which queues more commands.
+		 */
+		flush_work(&vgvq->dequeue_work);
+		flush_work(&vgdev->obj_free_work);
+
+		spin_lock(&vgvq->qlock);
+		if (seqno == vgvq->seqno)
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
@@ -470,10 +532,10 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 				     int outcnt,
 				     int incnt)
 {
-	struct virtqueue *vq = vgdev->ctrlq.vq;
+	struct virtqueue *vq;
 	int ret, idx;
 
-	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!drm_dev_enter(vgdev->ddev, &idx)) {
 		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 		return -ENODEV;
 	}
@@ -484,11 +546,20 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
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
@@ -625,18 +696,26 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev)
 
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 {
+	struct virtqueue *vq;
 	bool notify;
 
-	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
+	if (!atomic_read(&vgdev->pending_commands))
 		return;
 
 	spin_lock(&vgdev->ctrlq.qlock);
+	if (vgdev->ctrlq.stopped) {
+		spin_unlock(&vgdev->ctrlq.qlock);
+		return;
+	}
+	vq = vgdev->ctrlq.vq;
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
@@ -648,12 +727,12 @@ static int virtio_gpu_queue_ctrl_buffer(struct virtio_gpu_device *vgdev,
 static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 				    struct virtio_gpu_vbuffer *vbuf)
 {
-	struct virtqueue *vq = vgdev->cursorq.vq;
+	struct virtqueue *vq;
 	struct scatterlist *sgs[1], ccmd;
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
@@ -664,11 +743,19 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 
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
@@ -686,10 +773,12 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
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

