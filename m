Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584731;
	b=OCKT2TzoVbzH6FBld25OWm1VTSHyovmWYl8Q9Sql1i+8Ybhm3lkvfKaL0PAFgoN/d6AJ
	 paeTadDUCjzSYb9WoaCeEgO45FsY3zTDPqRa0AIULbfEpENY6JqjJaU0M/XbjDhwG/fk+
	 QcN91dKQDNxRAI7MKuGFP/HyIMdHRk8BcMLVR66Sg6qWyzKD2eiahKOPTVjk2Zgb3otQv
	 PtIQHCDeI2PTYXqTlLTpljoU3YgNcrWPv98xKNHhemgcqIYfoeLVlIYh7/i5msnwGf4u7
	 VfJlgkiPmDbvtPeBevWVqXpmbiqmp+SKgFyyGK/Uu4z0aNuqdv8pzt+UlyaUJJKSE8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xU0lGaeWlYcDLVixeqjrUs5uHa86MQVhzhj+1n3FTJY=;
	b=0Q8Cu+eOWMQgU5r3lRNwWjzDxwna2Vb6STvNvTglAX78z7lLdPn/6RZ1yfo9lm3k67QJ
	 QG2hlC2FgcYiOie86lBPHDrAJk4obiJhqsiJlkpo5kW44vKm3FdRoH5Hc4NtDwtoNn01O
	 WJBVSIsyL5+8S0V+MIXaBLp5JNtBZg13f/Fjau4NnRfDgWLb55rW1jf6uv6YMfFucslZC
	 exgn5aCfIEUzpVoYaw8hLUAWhK33RrDBjpeiOe9aIQbmZodfg4oeTSGn+ZpMAyOo6Oj3/
	 wAywuZ/l4mK8iQvmQ3BNNjLpNRsCkVBdAPo4hZKWyAe9x7UkK6DKK53b8uI7U8opCgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9mQDgcX;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C962606A335
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C962606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9mQDgcX
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bca87acdd7so1097086a91.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 14:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584730; x=1799189530; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xU0lGaeWlYcDLVixeqjrUs5uHa86MQVhzhj+1n3FTJY=;
        b=v9mQDgcXR1md08iUfN1B2ohaG7sSAFfJjlK/ZBpw4UMYha+WRKWLBdgLinvvkb5w17
         MEZYNvQWfKe/2/JI/dWfUOKDdxbadDMM9n0WJ1toxViSj/jltahJq3fc5TyVvXDmL7Uz
         5H5+JtLPFO1VNbNA4mjo2T0zrP0/Vj2WVU+t5hbVffZ6Ug5SUh8xElzSuiUvRBJ1H8ih
         dSSV54/9hVIMloDPOTSOC6qzRhklPmoKs1YAPy3RDLzW034x5JgXfrPAIvbTh5NNd8D4
         qlmrzrzvaBqseeKz9WlSDfBK+YZzzNf08ZWrpmajk9d33k647dilzzD5ZoKPmmpjVouG
         goPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584730; x=1799189530;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xU0lGaeWlYcDLVixeqjrUs5uHa86MQVhzhj+1n3FTJY=;
        b=LKUTuABpsHQRA5FKwVQDqeNnj/53InZhNdUNtNW4gsLMO26VFRqy3jaL3Cb6r3hiZ5
         Z4+0On3HyKDjE0zMkUAKyik9xormdV0eknlJv8ZY8NCXJUca5OdggaZE239hV8Pwjdsr
         6ZMu3M8EN26bIKy0NfFScwY305h6gvGpS143xZqpCpiDyCm8LJ3rPKCakm7i4RVRqbM8
         rjLG4s4cjAOjJda/a16+32YRfT92d7JPvOAtPz3s+nct8UdTiX9cJP9/n1Zkt6PUfqBK
         zp8oxQ8gjcQ9Cchh1T+oAx/C/Os6E3mmx/oKEYZ3hZAAHXeVU6Az61XxwEX3D3ckVxKR
         0FHQ==
X-Forwarded-Encrypted: i=1; AL+hErHHGK1NHpd4Dr+CK620pKbJym+sz80w0101wAa04sYejnot8AawXcNU0BibHjPUCl18aR3J8jNusFQ0zZSwaA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH1EMtTaudEIyY4xnfd3t4K+Bh2vE7domrCLNUoEZfxl1iTMbhd
	wlMc3W+zz5ue3pBIV6JlZd46VICqAdOfGTJfUgUmtInt500J9kZmkyFe
X-Gm-Gg: AZFdTZfM9DIRf4xRSs1MrswWe/0o5oREctL7zevzr9tOA0BnwRa3aBnUC4y6TZ0LNbR
	EdZ8FtSqEGQSvtwz14ud4FBbqhn9AYvxZI7M6ICE44QQGNTBiQan4MiC+1zXkE6vfZJmG7u1c1G
	XjBWlBRIrZTneJoiQ0uqJ1MKfrOKKqAfvqbS14f80cZ8DQxTEziVahXYQuWf3iJ/9oAquMEN/E6
	Q1qxjtCgRa4LZqPifzn96J61+UeD8uAIciQtWRHmvGtz5MYZQF+hZlyufrtBHFQsApqzdapogVJ
	7L6SgSKPX0X2hXVnkmiF5GeTg02mnrwr9ESK4YyWrlpvqmRsIwr3cwZXNRjmaRNnNr/A11sUWpD
	NenRSZWasV2hjgxylAHI6Aa8qKp5zA96HOifyS3mmZ3gkk05FhGfkYEhYF36c77ImJZQ1V89drV
	lQoZ1Hv6D0dDGhtUBr5410GoDLstrP2qSf2XboHzs8y4Bm4vUqwvSBin3syOeDNCq/4w5GfssnF
	WGwknQteh1dmktx25vVvt9wie6FtTEKT9HDYlT2H9gpD8CxmV4mTeWPkwgC8ST3U7zESjDowJnR
	7glhrSq4WpbE2tgM+LFDtxLCGQKRkJ3eDGB+8QScgDpS/8hMmbq2WeFmfD79TPftoh8KKP8UOYX
	EGyJADmoVJ8IQ
X-Received: by 2002:a17:90b:2e8d:b0:3bb:9c32:1b1a with SMTP id 98e67ed59e1d1-3bbbb443932mr12523989a91.12.1798584730280;
        Tue, 29 Dec 2026 14:52:10 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm47483088a91.3.2026.12.29.14.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:52:09 -0800 (PST)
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
Subject: [PATCH v9 4/4] drm/virtio: fail ioctls with -ENODEV after a failed resume
Date: Wed, 30 Dec 2026 04:21:39 +0530
Message-ID: <20261229225139.3461470-5-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229225139.3461470-1-wahidzk0091@gmail.com>
References: <20261229225139.3461470-1-wahidzk0091@gmail.com>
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

