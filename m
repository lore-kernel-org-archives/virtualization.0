Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486814;
	b=KZlPQG7cEm+Ua2RCLovDawt/C87N39XusqQqmy5oUXy+6vyz2XGim9x7IOpC6RQ80/99
	 GnU2v9SAVKvv+EnoL14sUVL0DS10kvdY3po10k0DI0IIYmNqjdwZ298UDlXpfh+mwXOnF
	 pT2GDyp3RhMrBXQ9o+RnU+j5IxgFVr4UuoW9cyDyWiL02sowkzmxLSKy20pbDIK898j1M
	 whakj3IOTREQXzwit0m/I/XrMhRVNO+O4dZU8vU/DMdmSf0r5rJPy8njrky004yL2CEYm
	 0SCMspkz1aK3V+sF7jm0uMKd7ieJYZl8Plm5tudiq1zDZ0++JX2QV9wMwhU1WYviO+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486814;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=fILP2TBMulDabN6BTYlb2k7GlMW2P96qnjLWfv9xt20=;
	b=LWD1dS+7zsNETWSyRrGPmhPbjVL5Gu2HhxZJazxCSN9grfHXZyZn9Y4t22gff9ViNMo2
	 ysPtxicrWTcr7vDnyKQUmIGlzUp80/CYNzJdGPFZwAnJmrEstq02ZteIi9C0mxdqyK56M
	 2UUXM9Q+FQGJHGfKP/h05FL1QRsL2bM0wERO5A/haDEpa/yi5KUd2W9FRx+GnvV9jeHwI
	 atB4sCdJZ0VpU5EBpWr55GsfAa+p/mq76/MCmxZCFZ7ZoLT4M4QoOmi/+F6/pvRWMiatP
	 wSgvIymn940gMd9Gz8VAoiaGsPiF2qINV+ol8kTz217ZZTIXyYEqH0eT71DARO4Fwwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltQ8fkuc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C30A606A320;
	Thu, 17 Dec 2026 05:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltQ8fkuc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A91D21F01565;
	Thu, 17 Dec 2026 05:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486814;
	bh=fILP2TBMulDabN6BTYlb2k7GlMW2P96qnjLWfv9xt20=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ltQ8fkuc+etu8XmCPVlE8Fd2TWo07EIE8Le4bNFZ7bLiIQi6ClVhsU+0viNs5stCR
	 Gk2rf1u1iD5YZcZg+zMRoClMt8j6+u06Jea56Q086hYyAxEHtDfiFXejznuPeNI3gP
	 +5YhZdnPvdQ5u6WS/coLvqAeoaU9/tCVi0PXMO4KRVofainSq6sB8pGU/DgF0XaKuD
	 HEMqLGvHdpnc7F1MZzHHoDdDswHzJqCdMltnEn4M6ZMOPvXbqQsOy1Rv+H3GR+GUPQ
	 sk55EwRpQA+uflpRVN/l6gTyAnw5vtn/baG/w5+XppXfZBJk028y/PPofhRBhK8oJc
	 i5jCR7HpZLNfg==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:49 -0600
Subject: [PATCH v3 06/14] drm/nouveau: report the device type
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
Message-Id: <20261216-amd-staging-drm-next-v3-6-d86f404866f2@kernel.org>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
In-Reply-To: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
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

