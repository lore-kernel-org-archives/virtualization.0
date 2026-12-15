Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305715;
	b=IRulvAxA6HRs+/gvRkfMEhfRFIGB1U6jSIwkR93/GG6ERh6vLywQQu/7NvpD8uNq4Wrx
	 2HlQN+cDwokbXO1y/Y97GnOgmIJ/M0IRt2SVVBFLgMIMr5RbCUjZLpEXcbkomwumBQK5F
	 m2CTmhguCB2uGGKcaeyJAfnRNXOd7L9iLO0f+MSVfCmeM23lKYwEDxEnFGFFQKmFQn65/
	 NFvJe98qcMDYW9D512DdzP7AAElZmHZT9ZVWP4CO2NwSnC4YvJPgU/iFCugrzcBG6ZKbG
	 kuFHeDVZruhoxOmHzjVXQQX2JW/kcLjO0o1Fv8xt+7RWSiBqD0icR4AS4Qee+b4S62w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zaIH9PUJ16t6ANYHk4pECV8LTXisPjWCAoRiUxd7/3Q=;
	b=nkpkFN0BwBAMrreo7ln5cx3x0Qgwz2zX0+fwDpf8Of9HfIq0EgkuhYstXDmM+Rymhx/7
	 C4SjfJBJfKBKVwrwod7e6anMW7N4j5C3nKX12VIB3uj2SmrKuxqoexCRluj1Z9oAckrpE
	 sxKZjpQjogZFcSdfXduAT1qtvCvyE2GDJYAEBaPCYpdSAc70OuvF1v8ILVhACAnQN1ef8
	 B5gX+QF42mbASNMiyewzwhq8ihKXY6bW5oM/3ugvIcVG3frNVqK/otw+C/+iDRU1KU5li
	 AaTH5FxVsp2iDG+oUOJ9zbRKuky1agYiWW0Uqcx+Kr+jmsGGEw/r50D6ss02V4+waxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gi/aFOq6";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDE3606A31F
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 03:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCDE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gi/aFOq6
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so391435eec.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 19:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797305714; x=1797910514; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zaIH9PUJ16t6ANYHk4pECV8LTXisPjWCAoRiUxd7/3Q=;
        b=gi/aFOq6DQjypyZhp1MqUAn8Pff5hf9wrOi8MIoH4Q+mJ5C4A3++f1bM3gEBT4lePs
         Ww6AQqomWIZBOUfpeUlxgiYleZjGWWVQ4k3UXrJdtJ/Em62Eom87duaFg1RY92DqiI68
         u+JJTvQLRt0elhnjMJNHxFr8gQEnZ1TcYan3YsHXVTA2Pim7Vk5QryFv/qi7gqq3Ji6x
         VNJ3M6N9EE9XQvPcyeuTPcTuvZ4XnN47PjAEN6LmODcQVoq+Ar0Yfgzpe81K45q0xxFD
         QtvdWpihzYdCm5EjlArlV5JYokUVJk+7cWsExsL/SZEpRsWAm3clgq8GxIUuijDD9vlR
         UF6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305714; x=1797910514;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zaIH9PUJ16t6ANYHk4pECV8LTXisPjWCAoRiUxd7/3Q=;
        b=B6vNI5M4I6LgsDSQRelphc3aK5azGu3TrC5H2HnuJyQmNCfzJeLzf5ZRr6tksr5NVg
         jj03ndSM1CAl/XhksDvcxXK3X+3+Lx3pUUY5mM+4HhkYAIBfCfVe2wFB0B1p8m85aIgB
         5SOsnDNO1AKeYpIk6zSJN6C5K0zqtjgaAwzs6YxcHWL1k+UYjBtcsYfRX9hDrTlmDx5M
         ruv/8hRsgc+t52Xb3PjlrvHmzkW+8KRtGomn+eKYmSyFN8D103E4EzQlp0iwIpeYIx1c
         hddQzMXj+k7OMKOkVbzDiahmOAmqJzfGrgEy2CLxzZdcy8AMvrG6ErqWnJvlDmOihPY7
         qUNA==
X-Forwarded-Encrypted: i=1; AL+hErEiuJ7/8iINiAYocEGBTSvia2FjA3uksCIRTlYy4kPWQYlcdNiep4O4g9b4dIRaYahlur3FzZLhaYI6zZSddw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE9R3ARuiC3/Qwasee7w6+TnRUKfr79K9CZkuGiez2vKouTnviW
	OnJco/aw0S+PgnETSU6Hpq8si18P2URNnBcZ4y2CqA1nOfIKqLw5GkSL
X-Gm-Gg: AZFdTZdA9eMK0QLy/5wo2Blf1r+5U4wbLaUbSHKv+6bznnEIqbhIlxXECeE/XBenzXH
	n3VMOmqyq94rBPVM4NJ/H9EbspXPHSW90X7c/9JTSXj6g8ALduAQvnX8Lewz9gv3nIHm5/IWzGt
	srKnqlJ4pXMmxcoIyNFlwemRNG5icG6sj8acMz5JrWtjOzK2Dfmwx/NU1R26lWhCZJ266qNip8h
	yYpQu2zT2hL1xsjwZWcZ453XLOMYq92tAFunJP8VIYpaZxyGQpe8RR6q1L15cBS/oYvxf5Dxh3H
	hUTwnsU7/HzFFt1OjFidT/CkKH3cj33I04/Zq2b8pdB41nfyPFpqYPOhemHFyJ7d5vt49oM6a88
	JSBSSTEW2/a7xjXeGY6SQ1YCmIxLwIVvCUAYv74zDh0I+bxHYHDOkSOW9S/FZwci0AdHtX6fIgU
	z8HredKfAj5yFlrnfmWr2lzFSKzFOtisejZCQ4JqYD+/eMR7IQhbYHpnzY8IdD4fKC4s8HVm0G7
	Bws6ktLaABU9obpaFK4y0B54J1lSzR7vzbVoHKRHI4pzaWSJv3b2vwDivDxOgQdSNr1/GkpndMq
	THPACQseNsRkEIVWUAO/+Vc7fNyakSjesdxL5yLhJFLgJ7xkd+4d2T4ZJpT2tOaMuGAVkcpvwmm
	SItMkqrgReBdWRGAwGqk1oYLcvy+dpdH7fA==
X-Received: by 2002:a05:7300:1909:b0:384:6487:b155 with SMTP id 5a478bee46e88-38a40b526d2mr1079564eec.29.1797305713610;
        Mon, 14 Dec 2026 19:35:13 -0800 (PST)
Received: from pop-os.tail4adac7.ts.net ([2601:647:4080:d44b:6a5f:662a:7c7d:1692])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm1470794eec.2.2026.12.14.19.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:35:12 -0800 (PST)
From: Cong Wang <xiyou.wangcong@gmail.com>
To: linux-kernel@vger.kernel.org,
	David Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: Gurchetan Singh <gurchetansingh@chromium.org>,
	Chia-I Wu <olvaffe@gmail.com>,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	Cong Wang <cwang@multikernel.io>
Subject: [PATCH] drm/virtio: Scan out RGBA-ordered framebuffers
Date: Mon, 14 Dec 2026 19:35:11 -0800
Message-ID: <20261215033511.583109-1-xiyou.wangcong@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Cong Wang <cwang@multikernel.io>

The primary plane only takes XRGB8888 and ARGB8888, so Android's DRM
composer, which composes into ABGR8888 and XBGR8888 buffers, cannot
create a framebuffer and shows nothing:

  drmhwc: could not create drm fb -2
  drmhwc: Failed to create AtomicCommitArgs for frame composition.

The device has formats for this byte order. List them on the primary
plane, translate them for the device, and check a new framebuffer's
format against the planes instead of a list of its own.

A dumb buffer that is not a blob has a host resource created as
XRGB8888, so refuse an RGBA-ordered framebuffer on it. On devices with
virgl, where dumb buffers are not blobs, the plane thus lists formats a
dumb buffer cannot use. This is unavoidable, since a plane's format list
cannot depend on the buffer, and dumb-buffer clients normally use
XRGB8888.

Signed-off-by: Cong Wang <cwang@multikernel.io>
---
 drivers/gpu/drm/virtio/virtgpu_display.c | 24 ++++++++++++++++++++++--
 drivers/gpu/drm/virtio/virtgpu_plane.c   |  8 ++++++++
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_display.c b/drivers/gpu/drm/virtio/virtgpu_display.c
index dfc3aed03b8e..bd02585eb698 100644
--- a/drivers/gpu/drm/virtio/virtgpu_display.c
+++ b/drivers/gpu/drm/virtio/virtgpu_display.c
@@ -323,6 +323,20 @@ static int vgdev_output_init(struct virtio_gpu_device *vgdev, int index)
 	return 0;
 }
 
+/*
+ * The host resource of a dumb buffer that is not a blob was created as
+ * XRGB8888, and the device scans it out as that.
+ */
+static bool virtio_gpu_fb_format_fits(const struct virtio_gpu_object *bo,
+				      u32 format)
+{
+	if (!bo->dumb || bo->guest_blob)
+		return true;
+
+	return format == DRM_FORMAT_HOST_XRGB8888 ||
+	       format == DRM_FORMAT_HOST_ARGB8888;
+}
+
 static struct drm_framebuffer *
 virtio_gpu_user_framebuffer_create(struct drm_device *dev,
 				   struct drm_file *file_priv,
@@ -333,8 +347,8 @@ virtio_gpu_user_framebuffer_create(struct drm_device *dev,
 	struct virtio_gpu_framebuffer *virtio_gpu_fb;
 	int ret;
 
-	if (mode_cmd->pixel_format != DRM_FORMAT_HOST_XRGB8888 &&
-	    mode_cmd->pixel_format != DRM_FORMAT_HOST_ARGB8888)
+	if (!drm_any_plane_has_format(dev, mode_cmd->pixel_format,
+				      mode_cmd->modifier[0]))
 		return ERR_PTR(-ENOENT);
 
 	/* lookup object associated with res handle */
@@ -342,6 +356,12 @@ virtio_gpu_user_framebuffer_create(struct drm_device *dev,
 	if (!obj)
 		return ERR_PTR(-EINVAL);
 
+	if (!virtio_gpu_fb_format_fits(gem_to_virtio_gpu_obj(obj),
+				       mode_cmd->pixel_format)) {
+		drm_gem_object_put(obj);
+		return ERR_PTR(-EINVAL);
+	}
+
 	virtio_gpu_fb = kzalloc_obj(*virtio_gpu_fb);
 	if (virtio_gpu_fb == NULL) {
 		drm_gem_object_put(obj);
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index 20aa3d108ecf..c529808991e6 100644
--- a/drivers/gpu/drm/virtio/virtgpu_plane.c
+++ b/drivers/gpu/drm/virtio/virtgpu_plane.c
@@ -39,6 +39,8 @@
 static const uint32_t virtio_gpu_formats[] = {
 	DRM_FORMAT_HOST_XRGB8888,
 	DRM_FORMAT_HOST_ARGB8888,
+	DRM_FORMAT_XBGR8888,
+	DRM_FORMAT_ABGR8888,
 };
 
 static const uint32_t virtio_gpu_cursor_formats[] = {
@@ -62,6 +64,12 @@ uint32_t virtio_gpu_translate_format(uint32_t drm_fourcc)
 	case DRM_FORMAT_BGRA8888:
 		format = VIRTIO_GPU_FORMAT_A8R8G8B8_UNORM;
 		break;
+	case DRM_FORMAT_XBGR8888:
+		format = VIRTIO_GPU_FORMAT_R8G8B8X8_UNORM;
+		break;
+	case DRM_FORMAT_ABGR8888:
+		format = VIRTIO_GPU_FORMAT_R8G8B8A8_UNORM;
+		break;
 	default:
 		/*
 		 * This should not happen, we handle everything listed
-- 
2.43.0

