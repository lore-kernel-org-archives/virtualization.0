Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577499;
	b=uEdrLBDAPDaOjZluvPPPR0uzC0yJbdejixaZ3MwXVwfi9CqRWyUSWgwgtwy3hLIkzmy3
	 mn+iO5qPa7tUCN0Y+aucoNJ3anfOlNuwlDPSAavG+5FP8VomZNMxc53D8ENoD0Gn0U8MV
	 O+WY5OGFEJevzixfhSOMzdqDbJ5QT3FeaX4Cb9P6uYk8QIY90zSNPWGSlzBIZ5KES4Dbp
	 euB4ZTHPhg6eBaJCyCg5+c4BYWAMR6i2TkeiveyRDmjdEcBioaM042s8uQNbImMXL/pEJ
	 +d4DwzjX3MTF5dHHftaIAkf4ddIg/PVBPWySOApV+StIt/PCkhnHPGlDD6Hdh3UtPyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gNywQ0ocTfe5SAMxvqmNXxNUbWw+HyRcZOuiV46hipM=;
	b=YsSWzlY2uOy1WxHHVFBqaeUDKvrf2umiGw76tlQjJONU44qUOz66BMJBg04Nqa+RM2cP
	 /dLRIFtXYJKsW5UmZGzZop58D/U0tBWrzHu/dY9pb5dOSztX981VtdWhpydyZw3yMYDmW
	 y8IE5rokDsDWcuriPuwMdQ7VIvFqvMw3x5UhydWT80gabDf8HZfOQ+AJWbrW0wB3397jm
	 tyS8wcFCvkF7a5MfqYTqG1j/+PrSWw2v8KfHKnZizUvTp4F1d0mYCdbUvb+vZPOLqB6F0
	 VbzLga9XIHCx6UKrd7ek/xcmziSWMiJiPnoyM8YyGe/XSpwHWQMkDstwGRyqyIP02KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lNTn/3Z+";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 050BD606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 20:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 050BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lNTn/3Z+
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa699ce1cso11085823eec.1
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 12:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577498; x=1799182298; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gNywQ0ocTfe5SAMxvqmNXxNUbWw+HyRcZOuiV46hipM=;
        b=lNTn/3Z+IPuA8nEJXRCQLUSBmLL60Mc8PTUuXu+j0sYkpPtgD8tEVbKbo8CKMKWrQ8
         1Zo2DgeApnl0zOExkjeYkdtWEgKJhdOTPaDM5/DLxhWWJLScxZtx+ceaoX+xJKSSsuG2
         IcMZwGMZ/6gMZkXidmC6KQpflXQh1tWLv8qkLZDAORs32XbeKw7xfgxYgTsgxhBicM27
         lrf35fQxtHES8La9mBp1yLWFMTUvAEmNc5P8UaQKKB5yzWUMNkdqfvTiHew+SByAVozX
         UU2glXUsuaSOpRHoJ1hokvySOKYZLTYboDsWuC/ibb0hAPMhOs1xJvtRMRwe0S2GOLbL
         cE2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577498; x=1799182298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gNywQ0ocTfe5SAMxvqmNXxNUbWw+HyRcZOuiV46hipM=;
        b=Ed9nPa2CNNGfDEXZ0lsRy1x9xQdkPWBmoeBDEF7AVxxFlWw7ZmlhZD5hxmROVu5jqm
         4Xe+UCjg7OxO+e41Hd4TPR8RfDDvVPENSYwoZNO+gjUmCzwcdPOUbYCg99y/XoMK65F2
         5HDkLRjF+k8NlSyzzcgVYO8vQfwIdFvo7SBO2Fc5vKEknnPEob4aWPrumDnKNUVFle4q
         R+0DH9nWNgYTFmchKruiEqjYBih1Lqz5m+DBGoiKHzbjDitLEYcCZV+wvfsKny7ZMQPV
         MB7kTntRVj92m4r0BHGFLdtqf3iCa/42jc5rYo+jaUpIT9RYqhqAmojAA+amBSP5EH76
         kP3g==
X-Forwarded-Encrypted: i=1; AL+hErEYhHqnGhuwqA1wvS6XPVSQkwZTHn37pQngArmWBew/bjvF4NsFiv1GccJ25i47B4KYsgzZhbQqadLCkZlMWg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFv2QptE1J0UP8m712R58gLWFGFK1ErSKiXFYpKI04YsP8ebl8+
	EjBxDjRVUwCCTI9mOrJdW9PPddNDZFGuH/YmBxgE4g/lKkFYvlF0bKaz
X-Gm-Gg: AZFdTZd6sgZYYrYcWL6mR0qyAUQcQ49vwOZHBAQPoaGATkfiylYn9MkY7ikLZrvwLXB
	Ql6ILeQwdafv2WcZ8NYyYcdj+ALjTazrFrZg1WVJKLnymbLF0Sze2IJsvRhJCcMlI9MSswS7jWT
	oPmIJLia/J5Ml02WzOngfYPuDBqmSArmw2m2BaYCvwH8nkgVStrcHlpN1ehxXeO4XVuQS81k3I0
	F+C9fqfQVrqvPx9zVJHoSlc+IWpDY4n0NHeW4No6pROXNClSq7ME+SN/PaAMItAsxhS+ZgG5sPp
	S7pNlHfTUmrub4IqnJICjZgU/1NtNXK2mJP/DSKSZbcoBcrGnpW1b+hhmjL7soYIz+czuBeWMq8
	A+TrF9ixjuvYGJJBtu0s7rHqXg3Uy8WdKZutuBSriXdnMvDk3GlLSuWKdhqKcXfdOl+7qh6vhMk
	Kry1EnHOktWw073uvHkBrusO0qJ8V/MCZgaurYCgUwrMk3uKMPjRlxGn0fO7fJ9kSPhtFZ/w1pn
	1rYmRFuL9c/+/zYzsM5HPOFgil3inCnJzzdq+GSaYUOc9t8Svpxft0ubks6GiSoyiyXWccUDEVJ
	QMIlo9KO8RXTYS1WvkVyC/FlyW5XGC/5WhdlSRW5rTsOfcUsW1QyIFvy8F0Fjh6yi/0lzjgaQ+o
	ip9tjQvHzWNb2WQY3AkbBzgnA8jZHkRLqDQ==
X-Received: by 2002:a05:7301:1691:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38b278ff3camr35079777eec.27.1798577497949;
        Tue, 29 Dec 2026 12:51:37 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm33117185eec.17.2026.12.29.12.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:51:37 -0800 (PST)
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
Subject: [PATCH v7 4/4] drm/virtio: fail ioctls with -ENODEV after a failed resume
Date: Wed, 30 Dec 2026 02:21:06 +0530
Message-ID: <20261229205106.3376485-5-wahidzk0091@gmail.com>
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

Commands are dropped once a failed resume has left no virtqueues, but the
ioctls which queue them still report success. An execbuffer returns a fence
which has already failed, and a new resource exists only in the guest.

Return -ENODEV from the ioctls which create resources, contexts or
handles, submit commands or transfer data, so that userspace can tell
that the device is gone.

Fail plane updates, modesets and dma-buf exports too. Disabling a plane or
a CRTC still works, so that unbind can shut the display down.

Userspace is frozen while suspend and resume replace the queues, so it
only finds them missing after a failure.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_display.c | 10 ++++++++++
 drivers/gpu/drm/virtio/virtgpu_gem.c     |  6 ++++++
 drivers/gpu/drm/virtio/virtgpu_ioctl.c   | 15 +++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_plane.c   |  5 +++++
 drivers/gpu/drm/virtio/virtgpu_prime.c   |  8 ++++++++
 drivers/gpu/drm/virtio/virtgpu_submit.c  |  3 +++
 6 files changed, 47 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_display.c b/drivers/gpu/drm/virtio/virtgpu_display.c
index dfc3aed03b8..8f94ef92e37 100644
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
+	if (!vgdev->ctrlq.vq && crtc_state->enable &&
+	    drm_atomic_crtc_needs_modeset(crtc_state))
+		return -ENODEV;
+
 	return 0;
 }
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_gem.c b/drivers/gpu/drm/virtio/virtgpu_gem.c
index d2f0b8a3f17..fd59389ae96 100644
--- a/drivers/gpu/drm/virtio/virtgpu_gem.c
+++ b/drivers/gpu/drm/virtio/virtgpu_gem.c
@@ -68,6 +68,9 @@ int virtio_gpu_mode_dumb_create(struct drm_file *file_priv,
 	int ret;
 	uint32_t pitch;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	if (args->bpp != 32)
 		return -EINVAL;
 
@@ -106,6 +109,9 @@ int virtio_gpu_gem_object_open(struct drm_gem_object *obj,
 	struct virtio_gpu_fpriv *vfpriv = file->driver_priv;
 	struct virtio_gpu_object_array *objs;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	if (!vgdev->has_virgl_3d)
 		goto out_notify;
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_ioctl.c b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
index 81e70a12b35..11887c766b1 100644
--- a/drivers/gpu/drm/virtio/virtgpu_ioctl.c
+++ b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
@@ -143,6 +143,9 @@ static int virtio_gpu_resource_create_ioctl(struct drm_device *dev, void *data,
 	uint32_t handle = 0;
 	struct virtio_gpu_object_params params = { 0 };
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	if (vgdev->has_virgl_3d) {
 		virtio_gpu_create_context(dev, file);
 		params.virgl = true;
@@ -241,6 +244,9 @@ static int virtio_gpu_transfer_from_host_ioctl(struct drm_device *dev,
 	if (vgdev->has_virgl_3d == false)
 		return -ENOSYS;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	virtio_gpu_create_context(dev, file);
 	objs = virtio_gpu_array_from_handles(file, &args->bo_handle, 1);
 	if (objs == NULL)
@@ -314,6 +320,9 @@ static int virtio_gpu_transfer_to_host_ioctl(struct drm_device *dev, void *data,
 	int ret;
 	u32 offset = args->offset;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	objs = virtio_gpu_array_from_handles(file, &args->bo_handle, 1);
 	if (objs == NULL)
 		return -ENOENT;
@@ -561,6 +570,9 @@ static int virtio_gpu_resource_create_blob_ioctl(struct drm_device *dev,
 	struct virtio_gpu_fpriv *vfpriv = file->driver_priv;
 	struct drm_virtgpu_resource_create_blob *rc_blob = data;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	if (verify_blob(vgdev, vfpriv, &params, rc_blob,
 			&guest_blob, &host3d_blob))
 		return -EINVAL;
@@ -643,6 +655,9 @@ static int virtio_gpu_context_init_ioctl(struct drm_device *dev,
 	if (!vgdev->has_context_init || !vgdev->has_virgl_3d)
 		return -EINVAL;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	/* Number of unique parameters supported at this time. */
 	if (num_params > 4)
 		return -EINVAL;
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index 60768f06f94..7893f42dd37 100644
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
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	/*
 	 * Ignore damage clips if the framebuffer attached to the plane's state
 	 * has changed since the last plane update (page-flip). In this case, a
diff --git a/drivers/gpu/drm/virtio/virtgpu_prime.c b/drivers/gpu/drm/virtio/virtgpu_prime.c
index a47783b47dc..fd0e5ca8f81 100644
--- a/drivers/gpu/drm/virtio/virtgpu_prime.c
+++ b/drivers/gpu/drm/virtio/virtgpu_prime.c
@@ -114,6 +114,10 @@ struct dma_buf *virtgpu_gem_prime_export(struct drm_gem_object *obj,
 	bool blob = bo->host3d_blob || bo->guest_blob;
 	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
 
+	/* The UUID request would be dropped. */
+	if (!vgdev->ctrlq.vq)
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
 
+	if (!vgdev->ctrlq.vq)
+		return ERR_PTR(-ENODEV);
+
 	if (!vgdev->has_resource_blob || vgdev->has_virgl_3d)
 		return drm_gem_prime_import(dev, buf);
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_submit.c b/drivers/gpu/drm/virtio/virtgpu_submit.c
index 6580ece6587..65f2b3d87a4 100644
--- a/drivers/gpu/drm/virtio/virtgpu_submit.c
+++ b/drivers/gpu/drm/virtio/virtgpu_submit.c
@@ -488,6 +488,9 @@ int virtio_gpu_execbuffer_ioctl(struct drm_device *dev, void *data,
 	if (!vgdev->has_virgl_3d)
 		return -ENOSYS;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	if (exbuf->flags & ~VIRTGPU_EXECBUF_FLAGS)
 		return ret;
 
-- 
2.56.1

