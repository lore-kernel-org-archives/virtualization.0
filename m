Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573410;
	b=m24T7j60roHc0L6FLP9pWtsX3mJM8FmT9ufZZDK0ydSrfjNmYLHiJVW32vY2J8D3oEEn
	 Fbk7XMnu9kfVE4nmWKHSKXU/dOfrIux/LB6QlQJrHApz/2Z3y4FHnDf5OsFYY1CD6HnjP
	 l0UxRtLc1ALaY5BkYWZ2cnx+w4r3ptdpS/hsFIZwzGxDwhr51BxC8uAKYsdeJZyC8wHfz
	 fwMREflqKjRCWLWHWmdNsgSePzIFF+58q8qqg/fb0cJ566SM+jjzCpAUIXNtkm9t98tZL
	 2GvlQlRcelDemMGVOty00S+uw6NFEa6f1DLF2eokUJrjISNGLIQTis+4aiCsnADIYgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wneCykj/4H11fC26fKf3q+/0633UhFFEdfbs7S3hgVc=;
	b=mvd/1OBNsyed0mUjBvmsMnTIiX7l46JkyEQKGWK4pNBegR3GeN9N8oALtMyuYCy53CFR
	 59emxFAA+MClLhM7qDA76DljASn+TV0N3zPrFdK2yLmCMbSPFunCDlo8y0L4bHjcaoRJR
	 0SLW6oWb+rjcOJgIaURDeG9G+9Jv4lmvHMvZo9k4gbcqUOl/UAeWe30tuhTvO5edttaC3
	 Fq3BFoDSv45wLHpXwA3c/j4uKoAd9v1bhAbGpqm6E5l4bNQKMp/3kRZVw4FiAlq+01ZYr
	 sAa6iNc5+vqoc5uR0u3I1KRm9FsN6jBrwGk41ODJXvSu6Uk9SWIfJIBmWuMMA7kbJPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPBf6ucA;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F41606A335
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 19:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F41606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPBf6ucA
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab58f2d41so15516561eec.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 11:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573409; x=1799178209; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wneCykj/4H11fC26fKf3q+/0633UhFFEdfbs7S3hgVc=;
        b=UPBf6ucAEQMAPi5CozHf0DgKNW/2LYP8PItwpg5Df4J1Efq4zBpFWa0fqZ0IY31f6K
         Eb6RnKDTg9rfflCp0vj6vYb99hFw0OFzfgFJBIxd8t1yb/SQLCF/7dHTwXFMcQVulj1J
         pT60ljVbtsi5teq/AvfxUwK0c7aGRMiDSggCTXRSbP0NGY6CHl0pFqXwYXNbCuxypYno
         NTkEiIsXUIoH1FCd4gFBTXmPKXRyU+Ohfg0nMU9rM/KfSjn8LBoxANZlQlo0ZE/GkmFe
         o2mgbRM7i9xWksbWRKbRJEiPOJkQUa+ESnNQu7RC32RYtNUtZ/Cq+d2MhaN60IjS+E+P
         DIYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573409; x=1799178209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wneCykj/4H11fC26fKf3q+/0633UhFFEdfbs7S3hgVc=;
        b=1ObfxuTK6Tkc+Wxhup/rRfIxDIidfFcJknlHWAnmOI/GjMori+c7w/wgsB7fmjccOH
         he4OjLT4fVU+Ljgjc9pvaDKTdiM7zJl0/Pd4t0I/V1P/Lj2P0WBjrvMvcNJaqNljNWye
         8jWbGGvcTYJX9oBRiC2gKT3WDg9C13A37TlM3sN7+F+42Fh3RomJDai1xSk95vroy7Sh
         xF65gSSpmPq+Gtz8MaofxuupOKZ4fOQv3wb3ttBpb+y9GKbaQCieNDXCWIWX5MnFv+vX
         D+WAjuSmu/xpo8G62o5xzvEqNTvvkvKiNAM01VnSFT9blBlbdt7j9YZwREq++MLhLR56
         TV9g==
X-Forwarded-Encrypted: i=1; AL+hErE7JHQsjN1N/MPRLGBkoUNNQ4GNJOKWHBUNPZa07aXv6sRm0Jn0vvY+EcEwm9p4zja3Wnmm+QciVmFgc2dVIA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHwnme08oq+yHAwQHcEafIy8alvPno0WxOaG2IDl3E2i8I5EK+M
	51p6wCGMXMqwgN8R7yjZBPcFlL4BLlzHPLEyFYYMRe/T4s5PRtbrODCl
X-Gm-Gg: AZFdTZdyiteN4vFwFQ3gnKRSGGfIZInEVip2AgqPw5/BuWeWRUh8M8vzSTtv1y5J6/l
	PwjL3cF9ZTTZqhN5ohV41X5SthgzvA0VtAAti+lsE9S2BjQYzQzzq5IC5bIx1IGHmB1DieDnHKt
	BhO3yJBFF44F+/GlslbwW9OZnV5lTZf4ZAKBzvbZjslXmpG1IMXYMdpmyN8tdlHxCjdQtcfKt6A
	XYcacCubhS343jEsGUwgN+afk/Gu1fhpx7vPk+YMjLrg0Mo1kRhkUgv3rWKpry59KuBtSURxDqg
	13KrHB5vEeXPnlqQ7LGGw67SgD9IkZuyHANNiredifpuvzrgc69cIvWsjV6S4tdQRaLQzujTVJx
	Hq1dKsr7xrVsc/p6DGkyOOv6P6VdYV3NwMJMVzNwXfAcDmuV+s9aa2Ug+hqCpg3uwjJfy5vb27Y
	xqTES3fn/FenGSBsuFa6HnyHYyFHGjRvZhTHDiJPA1hYJTgj3z5m0rUf2SpXwra/GRb4bBdTdUW
	E+YjG4Cs5R+cvV2wb9fdWd+2TiOuNgv84fv5OkpMqK71X1jPj8pjvJ7EIKVyGUeUaBga9d2B98D
	s8iVTK95YEJNoAKDz5f6uXIXRoouuxyISppQ6dZfNB+LqEGN3vpNTHWE61zmbaschDgzI8KHAQ6
	3AW1StUKZrsaU
X-Received: by 2002:a05:7300:6da2:b0:38d:d54:5ce2 with SMTP id 5a478bee46e88-38d0d545f4bmr29258125eec.21.1798573408942;
        Tue, 29 Dec 2026 11:43:28 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm38169039eec.18.2026.12.29.11.43.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:43:28 -0800 (PST)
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
Subject: [PATCH v6 4/4] drm/virtio: fail ioctls with -ENODEV after a failed resume
Date: Wed, 30 Dec 2026 01:12:59 +0530
Message-ID: <20261229194259.3341229-5-wahidzk0091@gmail.com>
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

Commands are dropped once a failed resume has left no virtqueues, but the
ioctls which queue them still report success. An execbuffer returns a fence
which has already failed, and a new resource exists only in the guest.

Return -ENODEV from the ioctls which create resources, contexts or
handles, submit commands or transfer data, so that userspace can tell
that the device is gone.

Fail display updates and dma-buf exports too. Disabling a plane still
works, so that unbind can shut the display down.

Userspace is frozen while suspend and resume replace the queues, so it
only finds them missing after a failure.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_gem.c    |  6 ++++++
 drivers/gpu/drm/virtio/virtgpu_ioctl.c  | 15 +++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_plane.c  |  5 +++++
 drivers/gpu/drm/virtio/virtgpu_prime.c  |  7 +++++++
 drivers/gpu/drm/virtio/virtgpu_submit.c |  3 +++
 5 files changed, 36 insertions(+)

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
index a47783b47dc..6e628096146 100644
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
@@ -349,6 +353,9 @@ struct drm_gem_object *virtgpu_gem_prime_import(struct drm_device *dev,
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

