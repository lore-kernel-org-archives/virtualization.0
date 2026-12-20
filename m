Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787193;
	b=ey1QrVCrph6/B0KBNlVWHekj0qDpAuw53dHTD9oCtx1kJFf0gVupftWF/VtjDoVXnlme
	 5t3HIrFXcbp8iXFin2A4FAtkFsIQkTof1mJoDnfyyU+vjNpsfatmp8kHJPzMxx1cag2fK
	 IVBR4uw+KaHFJIVeXF5qmr0Slg4qDXUL8UfHYgZdjU1SkzNX0dh0ToEyew7ZWmHCuhxNr
	 oiDl+1ssbTJyukZBn1xGiCPM0w399w+WuKvpEWadS/Y3wyrFzini8hLxOSGKZgpjFKrS3
	 XUDYiGZ/nJDK4xWmIclGNcV/HXbJ9x2VGJe1D0vRpivzy2sKHYqhes3kliMYXzqiIaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787193;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=fILP2TBMulDabN6BTYlb2k7GlMW2P96qnjLWfv9xt20=;
	b=ySFO5BkYYxor1bDm5D32Yb4SwkgWhHiXuVmeVhRBOpuBiALzHz3KSXgbqB7Umh96U+Zi
	 ioFJVt5BnNpUX57+DJTzAWbjNZ1xE8/3BL7b3Y7+DRjIX1O6/kAtXNjY5k1qqjpEbU7dh
	 22oefh/Bwj50BJD5GHe6gmJCRzJLd9AmWoigHaXKRPmKdufqCQ/OFNj+qAHihpBVnbabi
	 25NCH0gnhoJGxf8+KIhxHtj1BqdCq1xWHrUHafeiTMjxXmG/3hy+ITyn5P3gddaXgZnAL
	 Lo2wrgfdxBBBiMLs8hmhjB+hJH/saE+sgoD4VOk7dxFtHzN87pe0RMZlWRbP312zoyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5QhJEKT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA58606A337;
	Sun, 20 Dec 2026 17:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5QhJEKT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 426A51F000DD;
	Sun, 20 Dec 2026 17:19:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787193;
	bh=fILP2TBMulDabN6BTYlb2k7GlMW2P96qnjLWfv9xt20=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Y5QhJEKTgeZIDJQFlUkeodlLdQ24JvZ/ze/oyUH5NB+JOl4HlYUHxSM0csDwsuz5p
	 oVtpl8Axr0fHv7TWMplcSnJq3U2nWi9Hhq0zeoyWmCGPNbu+sNi//8XGS5hWNNH92u
	 8rIVNSa/cChmRLF/gcctAwqrnFFcqjcXkPigxf8iwdmE5uEHtamThen35z/9jr26BY
	 oKQ775JnZDvJHH8R4h3T56EM/KfPkJ+YTzbDbWH2Ftm8YHNFcFMXQ0ZqXVhuma6q38
	 B/dSy3rJrY/qAZWyTm4aKb7mGEXlmvHQJ+TQGnoHNAKy9oMVY6ftUNTey/be9gK8Wy
	 g327CFQOoYHAw==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:22 -0600
Subject: [PATCH v4 06/14] drm/nouveau: report the device type
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261220-amd-staging-drm-next-v4-6-969a3be6e3e1@kernel.org>
References: <20261220-amd-staging-drm-next-v4-0-969a3be6e3e1@kernel.org>
In-Reply-To: <20261220-amd-staging-drm-next-v4-0-969a3be6e3e1@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Zack Rusin <zack.rusin@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 David Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
 Gurchetan Singh <gurchetansingh@chromium.org>, 
 Chia-I Wu <olvaffe@gmail.com>, Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>, 
 Oded Gabbay <ogabbay@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: Mario Limonciello <superm1@kernel.org>, Lijo Lazar <lijo.lazar@amd.com>, 
 Ian Forbes <ian.forbes@broadcom.com>, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, virtualization@lists.linux.dev, 
 spice-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 nova-gpu@lists.linux.dev
X-Mailer: b4 0.16.0

Set the DRM device type via drm_dev_set_type() so that the generic
dev_type sysfs attribute reports whether the device is discrete.
Chipset-integrated (IGP) and Tegra (SOC) devices, as reported in the
NVIF platform, are integrated.

Acked-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/nouveau/nouveau_drm.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 30311688618cc..3b0ec9b104793 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -695,6 +695,16 @@ nouveau_drm_device_init(struct nouveau_drm *drm)
 		pm_runtime_put(dev->dev);
 	}
 
+	switch (drm->client.device.info.platform) {
+	case NV_DEVICE_INFO_V0_IGP:
+	case NV_DEVICE_INFO_V0_SOC:
+		drm_dev_set_type(drm->dev, DRM_DEV_TYPE_INTEGRATED);
+		break;
+	default:
+		drm_dev_set_type(drm->dev, DRM_DEV_TYPE_DISCRETE);
+		break;
+	}
+
 	ret = drm_dev_register(drm->dev, 0);
 	if (ret) {
 		nouveau_drm_device_fini(drm);

-- 
2.53.0

