Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563679;
	b=YVQeBXXmnxgyHwRZW5GO7+Fp7Vphb3TloXxx1FBUI3JOq093JO1IyJk3mbeDdQfO8wCr
	 1pG1Bh86GFco/tW2epN40cz8vba1DUs2VzNhC5uVhj6+oR7Apno00Gct6irSr7oNVSm2q
	 RYqo669qFSneRFhrGIAZcB0XQgwqzs1DnNuzHub7tnktUl7h6VcvLLHfzZDi5CVlA09wD
	 2bajep671bPhv2fySL6LKDwMcu6Nd3NvUArYEJLJk7pdTyGWkPrMBCLEANubVDEhnd+we
	 LUZGLMEZ85vqQ36z/Bo8OcNvsry/5cLoeuRY3gokjSdA0TWCPjvkRh92nVg8VBXdXEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3MV6B5KKjdySpdcEu/7mUcGpGbtifaHWg4nL/nn10UM=;
	b=c30+TmzOvt2ND9867cRmpP+/tUgzfcTXy4DOuOTCwK9lvofrhbLINeLFL7PGfdst1Est
	 9iV8asfLBEofqzNyb3G4uBN74yXN4RHnP/us4NwU7T/3JTBAWxYViDC+sBtt9KQcgE1qv
	 FkgHWwkfqZLuWRyb47BdKT7oq3CB/Yf/0hAEJ84PHcNIUntxNn8heJmXrmCRUjTuVZMut
	 hmLNYDCaLw0DKpbTpWyaYT5TYjh5V8ZLfTlEuqb+jZrCfMCRbSvS8pUJ+OOyCR6JVW9lx
	 50aZZ9WAp/xSfvQdQwuFfyBs1pg7yyglg8zuHRvHqnFdedBrvFRi77Kinft9lezBctA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="roLFuPv/";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C06606A687
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 17:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C06606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roLFuPv/
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso2227009a12.3
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 09:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563678; x=1799168478; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3MV6B5KKjdySpdcEu/7mUcGpGbtifaHWg4nL/nn10UM=;
        b=roLFuPv/tzOYK8A1P4Qz4krexd6aQN2gxHsTbOiV6UnNqJaaD9lfMrNV/pfbQJQRSU
         rVoLq0WDB9PsgmJiSWFAorOTCUdJZ2ZMiiSsuHMV8NUddY8/9VkyaDTT3FCoLqoYEvlf
         MFv4joiYjYUutSLnqhpJ3rxVQOHzfs1suSNADioXunOhGwxtRg7K0LvNvp+na5THfnhw
         X/TjCmSQoouOEgdUQQIcMoFcUMNaIP7ElKmDsS5kmPTCLoy8LfF00WmULwCNngPy9cxB
         LRKB6ewkFwLsfTtJUdSiAUnnIeaZn6nRLhZhYCyth6lPOF/oUKTmLp2bvgYrG7ghPSgz
         O/QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563678; x=1799168478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3MV6B5KKjdySpdcEu/7mUcGpGbtifaHWg4nL/nn10UM=;
        b=D+8gGQ/PzIbVxFRfPTCHhcG0vMCoum9WuuQEqNoCZe1+TlYkxE+yIt6ffV6JDGgN+Z
         1rIQefHQzmvkE+Vp6rzRG0udX1VYHkhabHRgbrgbsSfYIerMADDOsftjZBvTJrg+Unl7
         tGNR6PPp6GnW9KBrW9w6QZCFBh5X+j7hpc+LkfPhpURa8dNX1nrPk6k0DRNysbEV6kIG
         GyyrexAo5jR3TBeQSYb6uW0aVRom3HnNkbSBUwmJhINV4bCfBrc6b0Oo01Z6fT2JxC74
         bUyaJIdHohV8ZLxZKJMS6uFcat4F7K8qNMrg8eTl8RXishAAmIEzinZa01HtcmZCnNwA
         hhMw==
X-Forwarded-Encrypted: i=1; AL+hErE8oJCFbtaTrvKjgP7uEf/hA5UGXwN2wTlziRkfK6QlAwvfNantmoIV044rBzS01kpOLYgvhvpzM+EYPhgNxw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFrCeCqfH24as/xN0EweqacicTBEgj5jMVDK3mP7Li3yD9AmVKP
	xLBvk5Q1EgOnhxv4vCbXdxoBsvt2+T9rXTMFSrfWoRary5gK+nsYOAHW
X-Gm-Gg: AZFdTZfSLOju9iVYcx+VYQZLN2vlbIrRB8enC55qvu6ZT+6gfMNyJ2CEQhFSpy1Ifyx
	4DLGl4CHC5VEEGVPyfJ/BMJvNxw0erXXRbQ8iKE/Xx/DJYn0JbHendwqKe5kbgk5nOh99jFIqIu
	Dx+xAjVLOUpk9BecJrm7cZuNXT8pVPSYOPCV/JfL2ahluUS8M7dpYznvq/13J4jg3gMmovoKWgr
	VuXgZUc/VBMDypz+15BgWcG2QliaSvqJy/vWwSHrmr5GjLyp3R1TJANGh3VbnJWaSID/RAYNb6k
	1vmpjz2U0PBQ7zAuW6iExpNVfhCebgC7LQnf+B7f0eJogfPQqFQcid7lw0KAH/EaD/16QgBihwV
	CdDke1Xau1pbKo5mdqzM3C1howvQWlYuExv7qBsHve1LvdAL0OZBN+ZlTeR2v4xAcf/V+s7TVYq
	l3vtWThqvS3fcjf/3GCIl2JTaxNcbiv1dPELPT+jwHsA4DnR0xedXv/rRu6ru9o8O2IpFeoXv3h
	AQN4TtT5eLz6B4nZbhoGPrxg96O8GlxN1ff94SpOWoDUE7YSzfZO+9DX1TxRdC9mGV9X/ahEKfJ
	PbQtmSTtUSetd/vGhkxJ1877MB4XMLeRke2KH5VBuHPO05hRqRWcxLvPQhAMeXsT+0XIRVlVK3x
	GHG+PHBAPhgcY
X-Received: by 2002:a05:6a20:10d1:b0:3e2:86b6:9bf4 with SMTP id adf61e73a8af0-430dd31dd1emr24371587637.14.1798563677878;
        Tue, 29 Dec 2026 09:01:17 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm22173201a12.23.2026.12.29.09.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:01:17 -0800 (PST)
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
Subject: [PATCH 3/4] drm/virtio: release the suspended state on unbind
Date: Tue, 29 Dec 2026 22:30:48 +0530
Message-ID: <20261229170049.3268035-4-wahidzk0091@gmail.com>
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

drm_mode_config_helper_suspend() keeps a duplicate of the modeset state in
dev->mode_config.suspend_state until drm_mode_config_helper_resume() uses
it. The state holds a reference on the drm_device. If the resume fails
before that, unbinding the driver leaves the reference in place and the
drm_device is never released.

Drop the state in virtio_gpu_remove().

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 1b5ca5e3ce1..b16020cd252 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -142,6 +142,15 @@ static void virtio_gpu_remove(struct virtio_device *vdev)
 	if (drm_core_check_feature(dev, DRIVER_ATOMIC))
 		drm_atomic_helper_shutdown(dev);
 
+	/*
+	 * A failed resume leaves the state saved by suspend behind, which
+	 * holds a reference on the device.
+	 */
+	if (dev->mode_config.suspend_state) {
+		drm_atomic_commit_put(dev->mode_config.suspend_state);
+		dev->mode_config.suspend_state = NULL;
+	}
+
 	virtio_gpu_deinit(dev);
 	drm_dev_put(dev);
 }
-- 
2.56.1

