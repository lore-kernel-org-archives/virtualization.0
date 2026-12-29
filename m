Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563684;
	b=hAtcN3fdKi8WeqNuDhnTS/z3r9uJ3vJVfhXpEbl3g12dhlFduOfMMuNvTD8qn2C0Qa7o
	 PV5mv8YwqrG/nq7iVJLrST8oKSGNzuR4eEoK8vWuE0Dybb5LzhPRIiUlqBVegEdAIo68P
	 R3lC1pXA0JMx4+3hLXlb9JIKZZj3BvzXmDeEzK5iVMM0AjImqCmUGFPbelF+y2kZ4gxjr
	 t9krBklkmPq3Z1erMRL4bavRAkIwjNHMDI8mehQlByS/QjZC1MNTctJ1rQSjyBRk9JqyT
	 V40eEwCG9kJnnja1z3p+ZSEnainAz6jO9IlW3MTV5tVxrfuA79Bzn2cKgvpKNbgjNRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ixZYGzePNThUAm01MJlQbMpwwOibPUQFSywqxbetvBY=;
	b=MHqASDlSy8VSNfIE1Q+YLnv/7m4KDxQAM+9Mr6Uo3RKat+y6VoQbBI6/Wp6Yqgk3Ib0a
	 fOOQkbnaZ//3+AJAnK6yIuAoxOzpDaIn9IhnguTwwdFYsxD8GJFVCW4h7qCdxm/dpmSHi
	 DWCTwwtyRwsM31SnGlyq3y7i5axECtIgBGYFHI+7k9PM6WSUuCulb7Afnwtpry9AemCnn
	 67bjnneeqFSNi7RwGlbRHSX1EmB1niBz6cGbb1wzuEZlxSEnLr6+4dw3gwNNnE+5mXqVD
	 P8GTg4rGm6e3uPoTF5EO8sY5Nd/A6uejz0IG4yqeDNdouwKOEV/Xv9leQzAAfUTew/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOtJgpwZ;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1BE606A683
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 17:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A1BE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOtJgpwZ
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so1734149a12.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 09:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563683; x=1799168483; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ixZYGzePNThUAm01MJlQbMpwwOibPUQFSywqxbetvBY=;
        b=IOtJgpwZ8qNChhFRfuZp0n8WU0h7jxVNVFk55EQuLY04EaHIbElA1ZYEELErWGxkFu
         lRDGe42KmDWc0dp1jnBZSO/+s0e7wfD0qoFhSnqttV+vVWfS4EtW1AsH+Bgt4RtXpkMI
         Tt9vAeBmpmZ2BY9esQzfJ3yNlNBP7eoKvHXM7YvPdiHqaB34lPUkCHgVThe2khTrXUnm
         tG7SF4hJr6oMrYmNDDDGxsaRt+uyNyedcovKublj+O1QJKBoQZ0RUvkJRH0hXM54TmSp
         WI3vORzpX/+7dNVbujNWxyLzr5kugGCDSJ/ogBjcM8WE9S9643iduHFaG+Oi7gcTwuak
         1Avg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563683; x=1799168483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ixZYGzePNThUAm01MJlQbMpwwOibPUQFSywqxbetvBY=;
        b=lBG/Naev264r3fi+TFMKVIky61jwa2NIPVRpODIqUe4kXG/Er8ALeGJAmRL8VcCqJw
         rVtvwl+6XnfX6B1sUd/+N0PnE0YVU9Gk5vve62x/rsldULE84iLAcUxjv6Eb8wxReJzr
         gyfnoC0yYyT9MkaRMNCDTYxfiVrPH15RqvJA3F+1d2MztKBvUPhK/9pVEDfR4jXlRQMm
         o26WwK44rHSJllxnU9m6i62R3Nt3BEdXU1ccI0l5oV43tHwatr0U9Kjzgny0d2K2qLo6
         x4YmV0m0Xe0OD2o2AZ5vV0ZIneV05GhtaMA5Wat0Cu/hSI7EhDew0VtQxoADA/VfDTYt
         hEUg==
X-Forwarded-Encrypted: i=1; AL+hErGlUXzOJxv5OMEjKTBaEB4f1Zof/MKgX3lj03bLvQf3k1HQOsloaDd8A+3ydta96sJ6ME3SaJ8hfFOQCOh8RQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE54a8QouSZLINJ+v4W+ghD7t3ivdfYGsudewvW92yilWr1IjHF
	KhlzhYtYXS0IyaC8sa0qRorwrqoapzajXvwBjffbBcMJU84lvZToynAU
X-Gm-Gg: AZFdTZekhSqUYsXvV3b4Y8j/aRZZ3L621NSB09nOj007c+GAUyWG3jUPs5GQZ23QbSU
	3gBSIU5XqWAxUf2G5vbKPgeqVo4dHh4q5eNnHgt4SDsf3q9jtjxCOZ4dMX2epIp9IChiXAyMgD0
	V4ULv9v4VNbyFhFa51AcFeN/+ah8D18Tt9SBZY/juWQgdCM6/3f2ktm2mLa9cdVodRJinrBqA/7
	AEoMIG+7iOslo/352zT+tnrQ5Cyw0MmYadq9/br4VWgQmef1+YbV4A60t/9dETFFi8SvyTcThY8
	9vfHcK5iqOXi2DkLHfmDpo9kNt1G6yEP3aAFEfAK3CPZCgOrqSZbqlxs3n0g7kQGMN0omZ5qbjC
	+icrySeUS9LB83up0b2s0zc8oZLRfasVNnKVWZz1jPtK2zYucekPe3qnNwG3lKApG/IlV2kFe/y
	hBCGmvsOiMnUJqiQp47iGYSAu+ZSyE9R0AO30HLAHQveStyCiBEL5jQZESKcB/nYrM8gjtwI5J2
	HaWGSl75a9LbxqlYZ2r+/f/coMY47m2yNyLPh/4DelVmd9BZ/R28NLCqcnNci/MIKMSvr+ciGpp
	UY5tVrbqr4JbEPT4/m3Y8M6Z2KUCrFrABVVyBD6EKjRWA4voQDGwO9VN09duLyroVUVUbKHKqfS
	uz9TUGEnoD7UW
X-Received: by 2002:a05:6a21:8a8a:b0:424:ca6:f932 with SMTP id adf61e73a8af0-430dce3a30bmr21771862637.23.1798563683241;
        Tue, 29 Dec 2026 09:01:23 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm22173201a12.23.2026.12.29.09.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:01:22 -0800 (PST)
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
Subject: [PATCH 4/4] drm/virtio: fail ioctls with -ENODEV after a failed resume
Date: Tue, 29 Dec 2026 22:30:49 +0530
Message-ID: <20261229170049.3268035-5-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229170049.3268035-1-wahidzk0091@gmail.com>
References: <20261229170049.3268035-1-wahidzk0091@gmail.com>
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

Return -ENODEV from the ioctls which create resources or contexts, submit
commands or transfer data, so that userspace can tell that the device is
gone. Userspace is frozen while suspend and resume replace the queues, so
it only finds them missing after a failure.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_gem.c    |  3 +++
 drivers/gpu/drm/virtio/virtgpu_ioctl.c  | 15 +++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_prime.c  |  3 +++
 drivers/gpu/drm/virtio/virtgpu_submit.c |  3 +++
 4 files changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_gem.c b/drivers/gpu/drm/virtio/virtgpu_gem.c
index d2f0b8a3f17..45cf0df9389 100644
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

