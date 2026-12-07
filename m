Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642236;
	b=338caBiowQhTnP4J/Z8u95Q20IaO1PoD+HUItt87Wqra2N4twZGjIrqwUHuZ+lozwG2f
	 gqnkNnXMahMkOR0rcQNLM3f76P2/FNsekiQlVMVO8QAb5O6Vyue7FHoPZgsRoChAB2Q5o
	 QuJvK07iCbHvtXs6ppAL+/x9HrhTxQvw84tGaQvsAqMyXFM3bpdqrM1dxMDlkvJZT+Wb0
	 odQ0GAdHIKUV/8ojZjMlZ4Gx5U3ZPoVtvbi1ZtnZzk6iUwfNVYQ0a/DiIa+Duto1lsS3N
	 hmON2JYx9+LZWofuySIoLqUTBpzV96Mw0i/LgDs1rABhb5LTTMuanPVFekwUoMYjHLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642236;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=LO1JqgUl+gbB1/RLIMUwp1oczmy94L9j4J7bkZr4XTM=;
	b=soXqMy5YQZQVzLDGdeh2dt44UH0MbJxNaiHY3XeTRKMZVSzP43HwJj7U5EshoGs8p9f3
	 1iVCr1Ht592WLDen6PZGUy7cFzhUZ1uq2ijNhghbJb46SkqSofT7Bp2brc8vRH6ofRqNs
	 kX91EbJftzoqM0ldx8WgVCu5XN6G3Mav9SzkEGmbvC/YSCts9kGnxWIhvt/qDjxUXWwki
	 +v7l2KjVQC83ZgldI9MM49/DegHHoplQPyzJa7+Fa5/euAXsPu9DCmWsClhqLOEaqQfuk
	 xf8/mP+h34KH5yx3t2JH0BohbSaam2dZ0nvOamadokjrWNuQJPE1oIopSJWA7S8liWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OrMcU9+a;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B517C606A336
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 11:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B517C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OrMcU9+a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796642235;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=LO1JqgUl+gbB1/RLIMUwp1oczmy94L9j4J7bkZr4XTM=;
	b=OrMcU9+aX5uNBUTwGhanoEysWbpxndf+vkc9+ZqCDUfjBirQjakkJ44Sj1jM8kNZWIr5ZM
	ZzCUhdPRxN+KL5Qaip9/IUs739shMkJt+KdR2Y3IbD7z2ZfujgsWzqHl/R+QMpP4n+X3PA
	sYltcK5IPH/mAMWWUNlzj5zWjEVMFX4=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-106-RzAHAGt6OvG8mNgFhNQyqg-1; Mon,
 7 Dec 2026 11:17:11 +0000
X-MC-Unique: RzAHAGt6OvG8mNgFhNQyqg-1
X-Mimecast-MFC-AGG-ID: RzAHAGt6OvG8mNgFhNQyqg_1796642229
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DA961195FCEE;
	Mon,  7 Dec 2026 11:17:07 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 4F1D818011F5;
	Mon,  7 Dec 2026 11:17:03 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: David Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Dmitry Osipenko <dmitry.osipenko@collabora.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Simona Vetter <simona@ffwll.ch>,
	Dongwon Kim <dongwon.kim@intel.com>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Gurchetan Singh <gurchetansingh@chromium.org>,
	Chia-I Wu <olvaffe@gmail.com>,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev
Subject: [PATCH] drm/virtio: Restore objects after suspend-to-RAM, not only hibernation
Date: Mon,  7 Dec 2026 12:16:53 +0100
Message-ID: <20261207111654.524381-1-thuth@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: bQvOaUlmrVIpoK6q4HJxa5fDmO0PuI-U-5u1ex6dslI_1796642229
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

This patch fixes a problem that occurs when doing a S3 suspend of a
VM that has a virtio-gpu device:

The virtio-gpu device does not advertise PCI_PM_CTRL_NO_SOFT_RESET,
virtio_pci_suspend() handles suspend-to-RAM through the same
virtio_pci_freeze()/virtio_pci_restore() path as hibernation. That path
calls virtgpu_freeze(), which resets the device, and
virtio_device_restore() resets it again on resume. Such a reset destroys
all resources on the host side.

However, the objects on obj_restore_list are only unreferenced and
recreated when vgdev->hibernated is set, and that flag is only set from
the PM_HIBERNATION_PREPARE notifier. After an S3 cycle the guest keeps
using resource IDs the host no longer knows about, and the first use
after resume fails with VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID for
SET_SCANOUT, RESOURCE_FLUSH and TRANSFER_TO_HOST_2D:

 [drm:virtio_gpu_dequeue_ctrl_func [virtio_gpu]] *ERROR* response 0x1203 (command 0x103)
 [drm:virtio_gpu_dequeue_ctrl_func [virtio_gpu]] *ERROR* response 0x1203 (command 0x104)
 [drm:virtio_gpu_dequeue_ctrl_func [virtio_gpu]] *ERROR* response 0x1203 (command 0x105)

Whether the objects have to be recreated depends on whether the device
is reset, not on the kind of system sleep. virtgpu_freeze() always
resets it, so always unreference the objects before the reset and
recreate them in virtgpu_restore() and on the freeze error path.

This leaves vgdev->hibernated without users, so remove it and reduce
the PM notifier to the check that refuses hibernation with virgl 3D.

Fixes: 78e434bdc0ab ("drm/virtio: Add PM notifier to restore objects after hibernation")
Cc: stable@vger.kernel.org
Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c | 15 +++------------
 drivers/gpu/drm/virtio/virtgpu_drv.h |  1 -
 drivers/gpu/drm/virtio/virtgpu_kms.c | 16 +++-------------
 3 files changed, 6 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 52c174f9bff7f..32d82da93bc1e 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -185,14 +185,6 @@ static unsigned int features[] = {
 };
 
 #ifdef CONFIG_PM_SLEEP
-static void virtgpu_hibernation_restore(struct virtio_gpu_device *vgdev)
-{
-	if (vgdev->hibernated) {
-		vgdev->hibernated = false;
-		virtio_gpu_object_restore_all(vgdev);
-	}
-}
-
 static int virtgpu_freeze(struct virtio_device *vdev)
 {
 	struct drm_device *dev = vdev->priv;
@@ -205,8 +197,7 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 		return error;
 	}
 
-	if (vgdev->hibernated)
-		virtio_gpu_object_unref_all(vgdev);
+	virtio_gpu_object_unref_all(vgdev);
 
 	flush_work(&vgdev->obj_free_work);
 	flush_work(&vgdev->ctrlq.dequeue_work);
@@ -231,7 +222,7 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	return 0;
 
 err_resume:
-	virtgpu_hibernation_restore(vgdev);
+	virtio_gpu_object_restore_all(vgdev);
 
 	drm_mode_config_helper_resume(dev);
 
@@ -252,7 +243,7 @@ static int virtgpu_restore(struct virtio_device *vdev)
 
 	virtio_device_ready(vdev);
 
-	virtgpu_hibernation_restore(vgdev);
+	virtio_gpu_object_restore_all(vgdev);
 
 	error = drm_mode_config_helper_resume(dev);
 	if (error) {
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h b/drivers/gpu/drm/virtio/virtgpu_drv.h
index f3bbbe4468bf1..98c05ea49f389 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.h
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.h
@@ -289,7 +289,6 @@ struct virtio_gpu_device {
 	bool has_host_visible;
 	bool has_context_init;
 	bool has_blob_alignment;
-	bool hibernated;
 	struct virtio_shm_region host_visible_region;
 	struct drm_mm host_visible_mm;
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virtio/virtgpu_kms.c
index 1d4d3bf46a202..b113c7a0f524c 100644
--- a/drivers/gpu/drm/virtio/virtgpu_kms.c
+++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
@@ -145,19 +145,9 @@ static int virtio_gpu_pm_notifier(struct notifier_block *nb, unsigned long mode,
 						struct virtio_gpu_device,
 						pm_nb);
 
-	switch (mode) {
-	case PM_HIBERNATION_PREPARE:
-		if (vgdev->has_virgl_3d) {
-			DRM_ERROR("S4 not allowed when VIRGL is enabled\n");
-			return notifier_from_errno(-EPERM);
-		}
-
-		vgdev->hibernated = true;
-		break;
-
-	case PM_POST_HIBERNATION:
-		vgdev->hibernated = false;
-		break;
+	if (mode == PM_HIBERNATION_PREPARE && vgdev->has_virgl_3d) {
+		DRM_ERROR("S4 not allowed when VIRGL is enabled\n");
+		return notifier_from_errno(-EPERM);
 	}
 
 	return NOTIFY_DONE;
-- 
2.56.1

