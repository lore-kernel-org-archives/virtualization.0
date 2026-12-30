Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591333;
	b=H/NoC+QR6Ci733qM1OH6hAZIpVSXcD6pNbkwrJZuBqSnabudyCxzvtvJRRnH//ryvvfB
	 auFOZOb4hRlbg2FzR8KJBWkwY69qPZ/0eeKKCFmJSM/9j8RYR+lR+8714O/+5AP+u28Q5
	 hswMHGZ/G0/kBP/bfM1gYBKZ1y8vMp7F3OqHlvrnPuf5KeNf7mz+CzWj4QRidXOwy1ZV6
	 gXRGxJYycQ9I+ufgS5y3dD1EFd7OFhiI8kA8JPf6qg/+hcbrWtjVY8wFIkGM38+eY8stR
	 idqcEANhNBmLzIjIPzllmfnbmgqzxCz4fQ/1KWP9CT14ZuDJ19o0ntj3ORzebiUy9vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xU0lGaeWlYcDLVixeqjrUs5uHa86MQVhzhj+1n3FTJY=;
	b=K9qFuCngG/sxD6ny198ZbsKqA+AHnQ/gsjeKuGHUWiOj+IA/+hIyCOYF2sQK2X5TckS0
	 XSuTyvBYfl1YcBerH95p+QHcr22aOPukMn96fV8bhVAgjPaJNiv7NTz6nBwN5CTUlkJA0
	 JG3URwSeUJmmm+w9BDC+gs6LN4Ubyl8SAGbVLIgvSAfvdqGK25naU4+i4BnBA8vAC1z+G
	 Cld0GGLctXTimYrhf1rpCBSyUYMeHeOfuidhiRPObHObwUyIeTjFRBbtxNhc3RH94K55Y
	 2uW0lLIvlkFKMiipFXEdRhwXc64oEwDmqhZUvBla9X5yzg8YO4fGiYrDnhThMsIWRAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLutvMF8;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F951606A689
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 00:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F951606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLutvMF8
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7a7d28898so41450365ad.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 16:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798591333; x=1799196133; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xU0lGaeWlYcDLVixeqjrUs5uHa86MQVhzhj+1n3FTJY=;
        b=pLutvMF8oZ4qYjI1WV9jmzGy/YV5ofT+evyF44r2E/DAuxeg+q4KalO0TP4wV6UeHH
         njXZSgCdsL/zkHyCQyC/wMK/gbx3jbJ0gOn677N1ben0PUG0e9dOKZUXxHY9mYQz3QG9
         5XM2U9c1hzZIu7ldZ5aAAF6BaRmMYOAapt9uGCnL4+fNDeM+IaInRkxgtSOZ7yzAm0da
         OP/23l7HKfbI0H2XYi0Ywt66XWPwm+Qt1h8Jx4PN2h00HNScQ+Oj9igPmMwK0GNGlDsf
         C3dk4TZKDtl/32C6HNiRETYGDPaShhfW+G6dziSuto/18iyWZmEZS3hehvhxJAiSGGNt
         XlKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591333; x=1799196133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xU0lGaeWlYcDLVixeqjrUs5uHa86MQVhzhj+1n3FTJY=;
        b=tZS75q0yHtI5wUHV4ds8WacE5OJwDSv4L3614QPjr0qzM3QX5MuUcD3vd+XL/sZwwp
         quDwQrEWyUr6tTlqUc+lzWqhH2/ZRay5DGLD7jPltbUj9vLbuwZ7rG76sRjnSOptWC49
         1b8wq5enTZM4EnTEp33Vwl9R/tkREPhdQ6WcK30w/XwUGP4QI5hhPck8R1OwOouw/3vG
         xYD1ve+0Wa9Dvck/AinitzlcE9C29n183le95eJrmUPJf9jnaSBbfE7Cz0CG6/pmTSC0
         THqVinzGFtnGuWOt6xf7ownGX0cJlwpCuwdIFZiBxKkh9shoMSXREjDwjN5R8+urdRTr
         J4TA==
X-Forwarded-Encrypted: i=1; AL+hErE0ux2XW+rl//iPAM5g9loUfqO69B5K9zr5Z3+9uh44z5d+uhBSh3ok0j+/MIOOGb9G49rjpmSxG8ZLOcPZXA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFnqqr8yRdpSlhz/Sja2vJSClHDbOVoxgZiGluW32K0roAJFSmJ
	bvQimiOHf260bChMnl3yOEDESq+c9jkpFRHRTneedzDt0nkDJWWtmT0a
X-Gm-Gg: AZFdTZcUHffepX7LnwueWukL6xLU0pCihocm6oWMhdYsN+9YC96M/FKKg1uynfJ2vzK
	DSwAX2/SCCPyE2dD56ADaCd2WhUJ8Lo7vT4noD2hXH/WNEQvnH0Afmt2HH+sgtVptrx/IwUpJnm
	1x/0eD+xoMc8/fru+idGMAm0UyoZYvlDCPfWwRHNsTkgxZ1ay8Oz3WDNNVJz8jJ7aE45k1bmuwM
	NZlUanJMldsnnO4qFZHfF4yIf68CPNVemx/tEHbvETab30zKlvuUtWjccf2g58yrSAQm6AFOq82
	G5FfoayQQ0bTsvxeBzBfaCDohVYWJfe3XNhkFXvqIbJkW/W0wwcq9pGxEcB+eZMCx142cGWNKCW
	Zkivz5OuT33DclKWPBm/H3M3R+oW9aw9jIhObOVoqxHpqj9d97L98loYN+lEeA1Ky2WYWQWlfnD
	pmJ5QshsTxGiyKDHHjUE67IDvSDDTxPMRYgqSc+haK7u+oIrlyskYhCj0Zl2wpDeZIXoO9prVjT
	JytGzh6Ecgx8qlaKaogoPDpmN0rHzU1QGQcimJcxEoEoTBJOcMSgj9EckUyuMz0azLYqKKgsXJl
	Pzyja6ab0BKo8H1ZBO3TuK2TrodStTaLlvnz6b2UMfPhMZ6thoz+wWozCESDeg/koq8YRycqrJ3
	GQxEckINZirEe
X-Received: by 2002:a17:90b:1c09:b0:3b8:95c9:c467 with SMTP id 98e67ed59e1d1-3bbbb6b9a25mr21061273a91.42.1798591332613;
        Tue, 29 Dec 2026 16:42:12 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0993963sm2669604a12.3.2026.12.29.16.42.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:42:12 -0800 (PST)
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
	Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v10 4/4] drm/virtio: fail ioctls with -ENODEV after a failed resume
Date: Wed, 30 Dec 2026 06:11:41 +0530
Message-ID: <20261230004141.3556022-5-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230004141.3556022-1-wahidzk0091@gmail.com>
References: <20261230004141.3556022-1-wahidzk0091@gmail.com>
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

A failed resume leaves the queues stopped and commands are dropped, but
the ioctls which queue them still report success. An execbuffer returns a
fence which has already failed, and a new resource exists only in the
guest.

Return -ENODEV from the ioctls which create resources, contexts or
handles, submit commands or transfer data, so that userspace can tell that
the device is gone.

Fail plane updates, modesets, dma-buf exports and mmap() of VRAM blobs
too. Disabling a plane or a CRTC still works, so that unbind can shut the
display down.

Userspace is frozen while suspend and resume stop and restart the queues,
so it only finds them stopped after a failure.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_display.c | 10 ++++++++++
 drivers/gpu/drm/virtio/virtgpu_gem.c     |  6 ++++++
 drivers/gpu/drm/virtio/virtgpu_ioctl.c   | 15 +++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_plane.c   |  5 +++++
 drivers/gpu/drm/virtio/virtgpu_prime.c   |  8 ++++++++
 drivers/gpu/drm/virtio/virtgpu_submit.c  |  3 +++
 drivers/gpu/drm/virtio/virtgpu_vram.c    |  3 +++
 7 files changed, 50 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_display.c b/drivers/gpu/drm/virtio/virtgpu_display.c
index dfc3aed03b8..6ae6ac92c14 100644
--- a/drivers/gpu/drm/virtio/virtgpu_display.c
+++ b/drivers/gpu/drm/virtio/virtgpu_display.c
@@ -25,6 +25,7 @@
  * OTHER DEALINGS IN THE SOFTWARE.
  */
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_damage_helper.h>
 #include <drm/drm_edid.h>
@@ -122,6 +123,15 @@ static void virtio_gpu_crtc_atomic_disable(struct drm_crtc *crtc,
 static int virtio_gpu_crtc_atomic_check(struct drm_crtc *crtc,
 					struct drm_atomic_commit *state)
 {
+	struct virtio_gpu_device *vgdev = crtc->dev->dev_private;
+	struct drm_crtc_state *crtc_state =
+		drm_atomic_get_new_crtc_state(state, crtc);
+
+	/* The modeset would be dropped. Turning the CRTC off has to work. */
+	if (READ_ONCE(vgdev->ctrlq.stopped) && crtc_state->enable &&
+	    drm_atomic_crtc_needs_modeset(crtc_state))
+		return -ENODEV;
+
 	return 0;
 }
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_gem.c b/drivers/gpu/drm/virtio/virtgpu_gem.c
index d2f0b8a3f17..2045c252018 100644
--- a/drivers/gpu/drm/virtio/virtgpu_gem.c
+++ b/drivers/gpu/drm/virtio/virtgpu_gem.c
@@ -68,6 +68,9 @@ int virtio_gpu_mode_dumb_create(struct drm_file *file_priv,
 	int ret;
 	uint32_t pitch;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	if (args->bpp != 32)
 		return -EINVAL;
 
@@ -106,6 +109,9 @@ int virtio_gpu_gem_object_open(struct drm_gem_object *obj,
 	struct virtio_gpu_fpriv *vfpriv = file->driver_priv;
 	struct virtio_gpu_object_array *objs;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	if (!vgdev->has_virgl_3d)
 		goto out_notify;
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_ioctl.c b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
index 81e70a12b35..474917c4695 100644
--- a/drivers/gpu/drm/virtio/virtgpu_ioctl.c
+++ b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
@@ -143,6 +143,9 @@ static int virtio_gpu_resource_create_ioctl(struct drm_device *dev, void *data,
 	uint32_t handle = 0;
 	struct virtio_gpu_object_params params = { 0 };
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	if (vgdev->has_virgl_3d) {
 		virtio_gpu_create_context(dev, file);
 		params.virgl = true;
@@ -241,6 +244,9 @@ static int virtio_gpu_transfer_from_host_ioctl(struct drm_device *dev,
 	if (vgdev->has_virgl_3d == false)
 		return -ENOSYS;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	virtio_gpu_create_context(dev, file);
 	objs = virtio_gpu_array_from_handles(file, &args->bo_handle, 1);
 	if (objs == NULL)
@@ -314,6 +320,9 @@ static int virtio_gpu_transfer_to_host_ioctl(struct drm_device *dev, void *data,
 	int ret;
 	u32 offset = args->offset;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	objs = virtio_gpu_array_from_handles(file, &args->bo_handle, 1);
 	if (objs == NULL)
 		return -ENOENT;
@@ -561,6 +570,9 @@ static int virtio_gpu_resource_create_blob_ioctl(struct drm_device *dev,
 	struct virtio_gpu_fpriv *vfpriv = file->driver_priv;
 	struct drm_virtgpu_resource_create_blob *rc_blob = data;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	if (verify_blob(vgdev, vfpriv, &params, rc_blob,
 			&guest_blob, &host3d_blob))
 		return -EINVAL;
@@ -643,6 +655,9 @@ static int virtio_gpu_context_init_ioctl(struct drm_device *dev,
 	if (!vgdev->has_context_init || !vgdev->has_virgl_3d)
 		return -EINVAL;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	/* Number of unique parameters supported at this time. */
 	if (num_params > 4)
 		return -EINVAL;
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index 60768f06f94..0e6945798c9 100644
--- a/drivers/gpu/drm/virtio/virtgpu_plane.c
+++ b/drivers/gpu/drm/virtio/virtgpu_plane.c
@@ -109,12 +109,17 @@ static int virtio_gpu_plane_atomic_check(struct drm_plane *plane,
 										 plane);
 	struct virtio_gpu_object *bo;
 	bool is_cursor = plane->type == DRM_PLANE_TYPE_CURSOR;
+	struct virtio_gpu_device *vgdev = plane->dev->dev_private;
 	struct drm_crtc_state *crtc_state;
 	int ret;
 
 	if (!new_plane_state->fb || WARN_ON(!new_plane_state->crtc))
 		return 0;
 
+	/* The update would be dropped. Disabling a plane still has to work. */
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	/*
 	 * Ignore damage clips if the framebuffer attached to the plane's state
 	 * has changed since the last plane update (page-flip). In this case, a
diff --git a/drivers/gpu/drm/virtio/virtgpu_prime.c b/drivers/gpu/drm/virtio/virtgpu_prime.c
index a47783b47dc..64a8bbe71d8 100644
--- a/drivers/gpu/drm/virtio/virtgpu_prime.c
+++ b/drivers/gpu/drm/virtio/virtgpu_prime.c
@@ -114,6 +114,10 @@ struct dma_buf *virtgpu_gem_prime_export(struct drm_gem_object *obj,
 	bool blob = bo->host3d_blob || bo->guest_blob;
 	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
 
+	/* The UUID request would be dropped. */
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return ERR_PTR(-ENODEV);
+
 	if (!blob) {
 		if (vgdev->has_resource_assign_uuid) {
 			ret = virtio_gpu_resource_assign_uuid(vgdev, bo);
@@ -312,6 +316,7 @@ int virtgpu_dma_buf_obj_resubmit(struct virtio_gpu_device *vgdev,
 }
 
 static const struct drm_gem_object_funcs virtgpu_gem_dma_buf_funcs = {
+	.open = virtio_gpu_gem_object_open,
 	.free = virtgpu_dma_buf_free_obj,
 };
 
@@ -349,6 +354,9 @@ struct drm_gem_object *virtgpu_gem_prime_import(struct drm_device *dev,
 		}
 	}
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return ERR_PTR(-ENODEV);
+
 	if (!vgdev->has_resource_blob || vgdev->has_virgl_3d)
 		return drm_gem_prime_import(dev, buf);
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_submit.c b/drivers/gpu/drm/virtio/virtgpu_submit.c
index 6580ece6587..44e88ecbb9b 100644
--- a/drivers/gpu/drm/virtio/virtgpu_submit.c
+++ b/drivers/gpu/drm/virtio/virtgpu_submit.c
@@ -488,6 +488,9 @@ int virtio_gpu_execbuffer_ioctl(struct drm_device *dev, void *data,
 	if (!vgdev->has_virgl_3d)
 		return -ENOSYS;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	if (exbuf->flags & ~VIRTGPU_EXECBUF_FLAGS)
 		return ret;
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virtio/virtgpu_vram.c
index 01241ce4d07..9f162a5ca2a 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vram.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
@@ -45,6 +45,9 @@ static int virtio_gpu_vram_mmap(struct drm_gem_object *obj,
 	if (!(bo->blob_flags & VIRTGPU_BLOB_FLAG_USE_MAPPABLE))
 		return -EINVAL;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	virtio_gpu_vram_map_deferred(vram);
 
 	if (vram->map_state == STATE_INITIALIZING)
-- 
2.56.1

