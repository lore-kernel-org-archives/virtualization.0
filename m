Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531799;
	b=2LzZNpe8F72E/U6DHbnUoNfJyWVTPRfuvnFXZ/+KAlAU5iWZCp8CGH6x6PTna1co3t4I
	 E5GofCEgfi+QU0cELr1inBNU0HhPLTVbqHsipWc6EnJQhFjYar6+HB9QDlNgmUDWGJfeI
	 /fUMt64a4e+PeQ1BQcWyNgQn1JSEfGcdO2Qs46Z4c0uGX63pqkEoAUbSK0PyuZ81BJMEp
	 LqpanfIIDqv0SuPAZlhUGA8TS4RfgjOVxx4c7LnVIkP8dvb7z5ej+qBgZgEdkQE2cBC7K
	 cfQ5jgLMpP6qga2X6pyMI+3BrUFfMVItNwo7wX609l1mRr/IH6s5lNEdgKt76+g3wOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QIbeX99xpBFAWS7XMe6flLIW/UanxlE/pXfHpYSnoJM=;
	b=UOsNI5NTgmEjpc9HQCVuSsomW98y6IYIwAhGGbb2gAlCL+4vJH+TV4vUnlHVcglIwgvq
	 gA4Fr+3/0qZ/7Q12kwsBzFWPIBE4aFVck0mDi6EsfSUhg2EpQIOd0vyVJauhtYmvckTJj
	 vnJAdbLGVe6fH+n90Ua0qn/8T7yOEu8NAMlQI93waphLhMlmwDANhMvCMbPb/z8RBtab4
	 03Am2hS7wjew2dUUWkEe0qqsAhV39Xp+busSDJ+N4/QcEP0XFp9+9Zyc17EvgfiYd5myX
	 e/MgtKvd4SwGvmywrLVpZcyZhK9JnxIjENjpC8wwdlmMqtLsHRs7Rs74jtRfmC6D3KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k25bpQ0U;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E804606A335
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 08:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E804606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k25bpQ0U
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f775b08c86so33467965ad.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 00:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798531797; x=1799136597; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QIbeX99xpBFAWS7XMe6flLIW/UanxlE/pXfHpYSnoJM=;
        b=k25bpQ0UhFjvdaBRMHzjAuzg3AgsbQUjbgW+xHgQuW/UslJt+70IMuSnJWrVa7cEDH
         +udXuEphuOFP83HJzBHIQ732Ru61EBou9n6HSuR5ZBoLkGuVT/F0Bc1M+lLE0WJmoQZr
         slWBDJwXjIV7/lnNepCRxbpWYNJrKuMj7hM2ZWM5QgraF0QnpDfFxSsyOnRIwl/m5vtv
         w0b5compUaxSbx/23A2BjACFkFdViqUrfZ0hu64Ndn8WDNuYy/vwEcOhO/LtooLB+RZY
         D+eBBllT11NU4xIVzY/OOI/eT8RoUCbubhPPA2DgPJOX4fVvyaYSdQQ+LbDLMG+tMsVU
         E8QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798531797; x=1799136597;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIbeX99xpBFAWS7XMe6flLIW/UanxlE/pXfHpYSnoJM=;
        b=OyT54P9Z1BfPA9X+IM7O4QJT+PXm58QM+OqjBWIR4hfZy4TpgBAckJc8/dDWPKkpyr
         A3gP5vRqCM8H7gYlur0e+IA/H9JeQx+WdxYl9IfG1n3d1C/s4FivVfuYx81YG9XiLrTS
         W3/CJDRzZ3UyPhgzHz6CqO/+I/l681/5x0FQveS6Pp3ZjttCzkgJVYP++Ozyc+x8ueTc
         Ik+2wluH0rHG+7SQwx3rv4/0oDRViZWIhKtiZfIlFn8ROYQL0IdWFHHpPXrbxt76tiHG
         aKsxF9ArdVYLjSKSVpBV+6K7AZdwAIje2gsONYO0AvfIpygxILrWoRX3RlJw4ZO/gcGl
         Fg5g==
X-Forwarded-Encrypted: i=1; AL+hErFB2twIXLO3+WO3OI58LiVTdZJMclS550zNNRLQR0TTSobRdezSChZmSjzZpTEHh0c2p+4tAwQp8LTpx/9+zg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFb8EE2t/BuWJSG9SUe5eyAO0d4AosZoykDK3gYC8mS+Jon7R9i
	dsRbepiw+/hwQbz10wOLR9jKQRA8KsnnDA94VlQBBBnwbtBVAblEtLkW
X-Gm-Gg: AZFdTZfsTF5XUHYaGXjIcpkkhNhtzGgwoKal1x6EaHVAqW/L5IOr3/NTu2doaRRNL8s
	FdrF9UM/hwxRT4WAFz+7/IdfWUG2k4EOAcmbvJWrclmd4gsWzADZAw9VP61qYs2ec4q7ghSkCRI
	gu0RU60C0n+SEt6SOgyjePXwZDvZprtCcTEPbrlDEOc9z7hiAbG7VzkDDv4BnnaR1BAOaGNH0XU
	OgZuduDAY0CGDCuajh5ZmGy0YabiPNjbF2UGufex+R2H5NfnHaPjrqaQeeOIHrPzG3aWGzJNr3B
	uq5tOQj7KnJI6QcnjeuqtwBjQz9mIltRsC+zFt5wKT8f5OJo4bG6KZRTiSlqpgE4Z5i1wLf8xXI
	bul7OAMiuXeYw65FTE7FvxhixLlA7UnJyruRUmNcoRFk/BDU9pQF0FEr7xXLhTjpYKtNkPD4qHN
	ObVkQ4K1JtET6bS6p1YJgYSaxPHx4UQApV1CbAwSg96Dk+Ksa534XXAOlLNG4pN2bzOvZhQuCSN
	/gm/NnfZQFQ+55Kae5ko8X/73nONebO7KUbLuZ1LSRe/IXWIVR6/zBxS9i0isVlKBbcW/attj5J
	m8jryaqw8URLd85CONbOUJ/PNGbxLIDLKR1l2sVNzECQGEFCdqPKOT2wRqFwVp+XGI7Tz7OSjqh
	9/e4PJ67z6JTs
X-Received: by 2002:a17:903:2f8d:b0:2f7:349f:a766 with SMTP id d9443c01a7336-2f772395afemr170343295ad.33.1798531797414;
        Tue, 29 Dec 2026 00:09:57 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f840ffc8aasm18171225ad.58.2026.12.29.00.09.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:09:56 -0800 (PST)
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
Subject: [PATCH] drm/virtio: don't use freed virtqueues after a failed resume
Date: Tue, 29 Dec 2026 13:39:49 +0530
Message-ID: <20261229080949.2868013-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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
succeeds sets the pointers again.

A dropped command never released the objects it carried. That happens on
unplug too, but now userspace can reach it, so release them. Without this,
unbinding after such a later resume warns "Memory manager not clean during
takedown".

Reproduced with KASAN in QEMU: suspend with pm_test=devices and use
failslab to fail the allocations under virtio_gpu_find_vqs(). With this
patch there are no reports after the failed resume, on unbind, or when a
second suspend and resume brings the device back. Suspend and hibernation
without the fault still work.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c |  7 +++++++
 drivers/gpu/drm/virtio/virtgpu_kms.c |  7 +++++--
 drivers/gpu/drm/virtio/virtgpu_vq.c  | 28 ++++++++++++++++++++--------
 3 files changed, 32 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 52c174f9bff..5b80a2c72e0 100644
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
@@ -227,6 +231,9 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 
 	virtio_reset_device(vdev);
 	vdev->config->del_vqs(vdev);
+	/* Commands must fail until virtgpu_restore() finds new ones. */
+	vgdev->ctrlq.vq = NULL;
+	vgdev->cursorq.vq = NULL;
 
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
index d99fb9e326e..9975c917909 100644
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
 
@@ -425,6 +428,19 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
 	return 0;
 }
 
+/* A command which cannot be queued still has to give up its objects. */
+static void virtio_gpu_drop_vbuf(struct virtio_gpu_device *vgdev,
+				 struct virtio_gpu_vbuffer *vbuf,
+				 struct virtio_gpu_fence *fence)
+{
+	if (vbuf->objs) {
+		if (fence)
+			virtio_gpu_array_unlock_resv(vbuf->objs);
+		virtio_gpu_array_put_free_delayed(vgdev, vbuf->objs);
+	}
+	free_vbuf(vgdev, vbuf);
+}
+
 static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 				     struct virtio_gpu_vbuffer *vbuf,
 				     struct virtio_gpu_fence *fence,
@@ -436,10 +452,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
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
 
@@ -459,9 +473,7 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 		 * synchronize_srcu() wait in drm_dev_unplug().
 		 */
 		if (vgdev->vqs_released) {
-			if (fence && vbuf->objs)
-				virtio_gpu_array_unlock_resv(vbuf->objs);
-			free_vbuf(vgdev, vbuf);
+			virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 			drm_dev_exit(idx);
 			return -ENODEV;
 		}
@@ -620,7 +632,7 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
-- 
2.56.1

