Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569792;
	b=vOSbTS1JckGcOcPCUkYbw8klvIgIUXrYpojMexf/0vp9G7FZ+Hx48TylqsccsYB2bSDA
	 J0y3lFhReXX5lWIEmY5/PdOXu1S158hor8Mu/vpIkEn0IXqN45NjTLxg4LBjQ2LOsxWmU
	 OCP409qqvXTSHWgosZv1+BYzzWZO7m3mRi/Kach0T33Ih+hDzFFDkPe+sNy/1JKCwSMQq
	 AEhbZnurL1acOeto0vFxv54VaMbQykDADDh1ABF9u8oHFVUYvpv6kNTSiCgZST1XZz5BE
	 jBv2Lj/QjctUEZRPiujbs7wYIb6SPvy75TN99wqm2vYlDyzRTEgbRtPK4d5jboZoHuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jcrUNLj2XLS6vfT/cRiNWOvEHgt0d3Bmo/K7d1NDzsU=;
	b=f0QSIh/JmafKiW3ZcackErssSzwi1MKTeV1Pd53dTA+JpZ1p4ovtWApHVu6dLbmaTJ5+
	 0GJPShJKgFWQTW81FSP6J/r2rT6QS0nSNy0mSLODEVDroa+mvX7yLEHqETSpNCpVv9dSV
	 YHL2loF4dR/eQU3AirrLYqsMpVlwW2pGP5JhHUF2SHyEhtxkkiF3ozXYPjxNmLtXIfm3s
	 //LTCY1dcV2o5dWQ0r6AIKTVwQ4vfVKP/5lVhSn7rbdJPM8WT2SvJvDcuTi4hnr+kzCyr
	 lnXFL2TdPKCAHlOvDyk4op1kzYWXkZj1LfBYM8i+eCtxwH0dodvhkR2ACdl26KQmcRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFXCxMzz;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A187606A682
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 18:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A187606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFXCxMzz
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab58f2d41so15416895eec.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 10:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569790; x=1799174590; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcrUNLj2XLS6vfT/cRiNWOvEHgt0d3Bmo/K7d1NDzsU=;
        b=nFXCxMzz+0Dn9/taMT99grlxtUQzx8jgZwVA9uFRFy+0IUxbCWXVpxdcgAxsVP1MdA
         pmo2WzhMl18joBjdipAnDWyJODA9SwSv9hAlcMs4WhfBJL+UKgEyqw6wchlwvNWTQhDi
         Ryo6VHHIERBe15EJCHf1Uu2QRdgKINQHBh1x883hG8Y/9JzuM8r666Rrabsbwoa6LZ+Y
         TuszUIkB931ZfGVaXUqokzoLy9ZgAbZAkANbWUAt+9693F2LdaGsB/SJiFQ+M163WfiZ
         sS70pfmJEuWwlAO59D/8eG76BYvgVMuOdlwWrCmP+fG8/9biqa9ofnrD4x7d3VJNiEV9
         acOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569790; x=1799174590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jcrUNLj2XLS6vfT/cRiNWOvEHgt0d3Bmo/K7d1NDzsU=;
        b=IMNAF7aagYskusJic7VlUFHCxQDaqpP0yljKPNJ44TpsWVC5jBESaVrJPkSVqg2w3w
         VBVHjY5P1KHXI/XcCTn+UMk+S80SL0b//q8tCA1ZHwGFIx51VGcQnZd2KQVr1e+xVoHb
         4R9oaAfSkFWR6QCbB4paSduZUEip35i7xQgJpgJSE8FN+9ql8yYOhaBJz/yGm4h/P79w
         v/Gn8pHsxnXtW7PSUSYfIwO7uNpUrSDVc3jpbcc9jJppwXsaBrmx90REn2yTqA4M3h9E
         CWsqxN+nfzupOhbZCw/WpYqGMnGWrcGjUwfv7i9mX3Ze7foS6O6fvIvi4+Gs5ZFgc5UL
         qwwg==
X-Forwarded-Encrypted: i=1; AL+hErHwrlfUToufwTf84v+8eL83/tm2QqLhOIAeK1JkwbpPraKslLVEkYIzWj4lzPZRTwQ0qvW2wGNQR5S2dx9gBA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFdN9g4ooF8MT7PAD/jB8AjLW0e+gcjmQ9YSDOZTV2sLdPdFUyb
	BkDTw42PeDJAHPkaztZO7y7YuNtIqIrCAMavcQzOaMASrvbP44MMMEG4
X-Gm-Gg: AZFdTZd7Q+2J43Kftw0EPDn2rswbXzGzNASMONqvUW3YBu0ygd5bfPyLPJNDxif8DxT
	asUSZx6ST69pr01vVBqqsy5s36UBq09NcYwgtCOAvr/7sLcqpcr8DpaNdnUtb2Grl1B5VHcqHe9
	Z4rO5TCATahHXuPITTfGd+G3aBT8tZNjysa2HyzHNSViw0//EW4UBVCnFUI3Yji7ZzUe3gEWb9k
	hMTRZIJgtA58qy/pSrEPYJTOGzsCK6Tw9DWeAEP8H6Pk0wMUxv7hpNfBf8/hmbUy7NJmNqzZedg
	PsjmuCdt0sV0bcNYkoedFePxoG5Q2F9hkwaBzoM1k1rWYxFDfib/HIj21ZVo/OE5x8G0oPaN/4V
	BGc+dWkHR4B/kr0Hz0qumXaoK8Ll0y0KZJNLcDlGSdG4YVRdFzZIJChOQ6YLfEgBKO4YzRX0Gwk
	YQQoQ7GNQUYm5SfDrgMGc/H0GVGHIXpQi4KAEA8I+L0qQSl69tDFRS5exGC/PHYhG1A9wfQ/wTi
	bZNLIh1Bghs+gRb9sRsOELfKine0ASARJcYnYnlZ494Qa5uLfm2ucoN1lrjnlSj3cAl7u9gguFW
	rs3vX+kF1CDOIk4YvxaVEIj0HPlGmwQPUxI8ANexXBLRZo2DqBzUnZnUcMx/380p3u0jnYLsrJb
	liysyC25NH+OVuw==
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr36230376eec.5.1798569789672;
        Tue, 29 Dec 2026 10:43:09 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm22381291eec.5.2026.12.29.10.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:43:09 -0800 (PST)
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
Subject: [PATCH v5 4/4] drm/virtio: fail ioctls with -ENODEV after a failed resume
Date: Wed, 30 Dec 2026 00:12:37 +0530
Message-ID: <20261229184237.3310076-5-wahidzk0091@gmail.com>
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

Commands are dropped once a failed resume has left no virtqueues, but the
ioctls which queue them still report success. An execbuffer returns a fence
which has already failed, and a new resource exists only in the guest.

Return -ENODEV from the ioctls which create resources, contexts or
handles, submit commands or transfer data, so that userspace can tell
that the device is gone. Userspace is frozen while suspend and resume
replace the queues, so it only finds them missing after a failure.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_gem.c    |  6 ++++++
 drivers/gpu/drm/virtio/virtgpu_ioctl.c  | 15 +++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_prime.c  |  3 +++
 drivers/gpu/drm/virtio/virtgpu_submit.c |  3 +++
 4 files changed, 27 insertions(+)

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
diff --git a/drivers/gpu/drm/virtio/virtgpu_prime.c b/drivers/gpu/drm/virtio/virtgpu_prime.c
index a47783b47dc..2ad06a0e95e 100644
--- a/drivers/gpu/drm/virtio/virtgpu_prime.c
+++ b/drivers/gpu/drm/virtio/virtgpu_prime.c
@@ -349,6 +349,9 @@ struct drm_gem_object *virtgpu_gem_prime_import(struct drm_device *dev,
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

