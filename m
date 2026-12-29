Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536385;
	b=xthFXH5KM6VcFafS/Nnjg1OwO2N1QEUfkifBz3CzLVZWS/4V60FhFzayWqEHJoV1d6di
	 yjrQHHJYogm+h9cKUK2vJ6CIRvlElw1JAXBJj1//TeK+SPdDHnOVloAX6Z4EBJenIfnxY
	 mnRLnmNc0tqCwlQ29J9Mtb6PSIyXa+5jhnKOe+fS8Q3am0qPgTFY+whXVHwnMZvmS5zi4
	 boyFn6CIhDDRniMhkaku8kHP8NXX1rWyh8TLlJQys7wxq2OHywS5Ki2HspjzVRwUOud4D
	 R2QmsNRLMyyGoegcZXVv3NfNz7ijNc6HIsrpuRQXVXNrnvAlKruN9a3KErZA5BHzZpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dWSvpfNKXGWuw5ey4oQd/3IbXBoxTnfxQkPnwv2jDU0=;
	b=2qhkpF9pLDt3NPw3Ee6Trzjltp6d1botWDjVIWfy9wGwN0dq0eeMkdVlokAIsUocOc0u
	 O52Nu8LhH8ucpFdTTLhu1HaJn3fOE4beuAI9sd82zvzxZy5WazNAPgI/JVb3oil2CBUeT
	 7xaSFJJB1L/ckRe5eIcjJt1cxSkrUxywmdMIs0UJADSxhFoX5I0KncD6X34UxzkExbsVZ
	 lGVh4OWF+Tk98xAz4vV1nfd9R4ruVDh3uPv+a8EydqHvjWXRPIYxUsDvfJQhNV97pDHD4
	 5bpPaEsP6EJAIxPcsg0Y0R0yugXRx7rWaBN4JBZQfKf3AsMFNYGYXMqWAxRsTjCJMeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3E4MhAM;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A4FF606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 09:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A4FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3E4MhAM
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso4135555b3a.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 01:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798536385; x=1799141185; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWSvpfNKXGWuw5ey4oQd/3IbXBoxTnfxQkPnwv2jDU0=;
        b=h3E4MhAMETaO9DNXqmmrHewq19AdDVeG625p57X8rFg5Ao5tEAThaaXImoLGE0ff0y
         hC9Oz8S76NgsuFRpt0Gwx/CBqY9/8KBMcLFdYlW8HEu4LNNCh+UH9r1BB1VxMwxYHaYF
         f/zJkNVBqGHwaIpOlzt7V/Dh2l2op6g0Epf4eZvTa7rUpFX2PNgaUgL6WJ8F9gEmnfHh
         I+awOfaEBmVdmRSV6ScAGRJWh9U70VcJAHzPm73xDbZst8ox19Hl6GkSnqMYCutZMsWE
         hYAx1J3K9ig1B0Zxstx11NwByddCE69bIWJhCnopYQf0kovR8Cr/4kkW3T/EbXpsTrhg
         JBnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798536385; x=1799141185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dWSvpfNKXGWuw5ey4oQd/3IbXBoxTnfxQkPnwv2jDU0=;
        b=WlRV8tAnuI1n0mWwVHeNgZEQXMupv68bpjiIUdNYyo58UvsW36KZ89u6NRg4sMMQ8I
         /1UMhPmdTcBKoD3/T//MHERYCHznUDn2d/c1QNSteTDBumTJG/uhqj4fC4GwHL/BSA/c
         5I8CF9BFrPLnrcMuO1FFU9TnnZlUFoVMEXCzkTEwQNHQxekLWYVvlU3qH03UeoEQHOku
         XpJlCmKpD2w53+EjqJSc1Mqlsr6ssI/SDT3YYWmAddoCCzleYkxlfefgl+Il6C3x6Jnr
         RsLuimQ8h55O162SIiqFb+UDzQyCw2PrRwHAxPalIbFp/9f3kYHFCtNuFOWDjqVZxuVK
         9z7g==
X-Forwarded-Encrypted: i=1; AL+hErHnc02A4CkQN9FRXJChOUnE6YM8/xyuCyl7FpUIP5svmWMj9Tx93Lp5EB/gdscrM9HoZEFcQ2tyhrEnINY6Lw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFnDAJvJnoQxz+d9o0u2Vft+A1OSbHMfp3QFCWEv54SR3Lo8Kv2
	urCwVC+c3PLDIvtK1Fvci2EoicI0R0yZY78J7vZfvjBIglZHNmu4/B5g
X-Gm-Gg: AZFdTZcIVx8R2qjYFlRIMKNbNTWXTUJZeRgI1oezHbZzWLeVNpz3oQx6ogHnBjDtM7N
	jT223DvKJvdeBaPU7xSUp5fcjnFYRK+EXo/pjp3RIgBXYmvG4yFJh5d9za6iG1UHDw3zmGiLQs/
	Js4uuoADgrh30mWFS2aw4/fF6gNKdr8viA827sAWxh/J418DbvwdEw6xlhk30rudSN9PGd5KDee
	JU0iqnwTcVl0em57crw+VufmTC5+3Lsi3YC5EP/hoY0Bymnkpbzue6Uqjy9NfhIC9yacb8nlW85
	7NBRXDN+JZjZBA++Psdw9Gd98onSp0jJb0tzQd8Qm+/pr2ame9GKOfaA8ZwkxmOOOjrRX6JqCGu
	lT1BeEz4hUwDqIpoWIsn+4UgzxJUzYVPpzxAaRv5mYo5r6pthqyhptyfbFzSxdzt4XESnYGpKOR
	u8yPNWHMYregUp9eYEbOzrY38W/NNu9MXZ8puJktsDOHf++11sRiMcH6sTyk5uz80hlXL9Bobdo
	gS/UgGTwSacFsJO3EtQVG7aYQhqLo3PhNqYxy0K7+YAHZdBThHiUthy16wps0CVDVVXbGUlrCRG
	IwelVgpI6x0Q/B19BEJPvUmM+bfZaamdKN82W3vmSlzFBINhoPHSkRg07LqypbobiS35RUwBNQ2
	sGj2ancgtnyAh53cnoebsmpAvtGJ+UE9wpA==
X-Received: by 2002:a17:90a:6c97:b0:3bb:bc7d:417 with SMTP id 98e67ed59e1d1-3bbbc7d06ffmr11716472a91.32.1798536384518;
        Tue, 29 Dec 2026 01:26:24 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm20208371a91.1.2026.12.29.01.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:26:24 -0800 (PST)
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
Subject: [PATCH v3] drm/virtio: don't use freed virtqueues after a failed resume
Date: Tue, 29 Dec 2026 14:56:16 +0530
Message-ID: <20261229092616.2927058-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229084509.2891465-1-wahidzk0091@gmail.com>
References: <20261229084509.2891465-1-wahidzk0091@gmail.com>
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
dropped as they are once the device is unplugged, a second suspend returns
early, and deinit leaves the virtqueues alone. A later resume which
succeeds sets the pointers again. virtio_gpu_resource_create_ioctl() queues
without notifying, so the notify functions check the pointer too.

A dropped command may carry a fence which would never be signaled, and
userspace or the driver may be waiting for it. Signal it with -ENODEV.

A dropped command never released the objects it carried. That happens on
unplug too, but now userspace can reach it, so release them. Without this,
unbinding after such a later resume warns "Memory manager not clean during
takedown".

Reproduced with KASAN in QEMU: suspend with pm_test=devices and use
failslab to fail the allocations under virtio_gpu_find_vqs(). With this
patch there are no reports after the failed resume, on unbind, or when a
second suspend and resume brings the device back. Suspend without the
fault still works, on virtio-gpu and virtio-gpu-gl.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
v3, from the Sashiko review of v2:
- Signal the fence of a dropped command. After a failed resume an
  unprivileged execbuffer waited on its fence forever with v2.
- Call drm_dev_exit() before releasing the objects, as releasing an
  imported buffer can queue a command and wait for it.

v2, from the Sashiko review of v1:
- Release the objects of a dropped command directly. v1 scheduled
  obj_free_work, which on unplug could be after virtio_gpu_deinit() had
  flushed it, and then run on a freed vgdev.
- Check the pointer in virtio_gpu_notify() and virtio_gpu_panic_notify().
- Clear the pointers before del_vqs(). This narrows, but does not close,
  the window against a reader which does not hold the queue lock. That
  window was there before this patch.

Not covered: after a failed resume the ioctls still run and their commands
are dropped. A blob mmap or a resource UUID query whose command was dropped
still waits forever, and a dropped capset query leaves an invalid cache
entry. Should restore() also stop userspace, for example with
drm_dev_unplug()? That would not help when the virtio core fails the resume
before calling restore().

Also tested with a client which keeps its fd and a buffer open across the
failed resume, closing before or after unbind. Closing after unbind warns
on the destroyed obj_restore_lock, with or without this patch.

 drivers/gpu/drm/virtio/virtgpu_drv.c |  7 +++++
 drivers/gpu/drm/virtio/virtgpu_kms.c |  7 +++--
 drivers/gpu/drm/virtio/virtgpu_vq.c  | 43 +++++++++++++++++++++-------
 3 files changed, 45 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 52c174f9bff..5a1d7dcde76 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -199,6 +199,10 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	int error;
 
+	/* A failed resume left nothing to suspend and no virtqueues. */
+	if (!vgdev->ctrlq.vq)
+		return 0;
+
 	error = drm_mode_config_helper_suspend(dev);
 	if (error) {
 		DRM_ERROR("suspend error: %d\n", error);
@@ -226,6 +230,9 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	}
 
 	virtio_reset_device(vdev);
+	/* Commands must fail until virtgpu_restore() finds new ones. */
+	vgdev->ctrlq.vq = NULL;
+	vgdev->cursorq.vq = NULL;
 	vdev->config->del_vqs(vdev);
 
 	return 0;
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
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index d99fb9e326e..3dd657c703a 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -397,6 +397,9 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	if (vgdev->has_indirect)
 		elemcnt = 1;
 
+	if (!vq)
+		return -ENODEV;
+
 	if (vq->num_free < elemcnt)
 		return -ENOMEM;
 
@@ -425,6 +428,30 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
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
@@ -436,10 +463,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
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
 
@@ -459,10 +484,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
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
@@ -580,7 +603,7 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev)
 {
 	bool notify;
 
-	if (!atomic_read(&vgdev->pending_commands))
+	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
 		return;
 
 	atomic_set(&vgdev->pending_commands, 0);
@@ -594,7 +617,7 @@ void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 {
 	bool notify;
 
-	if (!atomic_read(&vgdev->pending_commands))
+	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
 		return;
 
 	spin_lock(&vgdev->ctrlq.qlock);
@@ -620,7 +643,7 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
-- 
2.56.1

