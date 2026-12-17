Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486832;
	b=b1Sue5sV3seAaQdRs3JoN6dBID0Rh+VNkwjZxaUWpdsXOjTy6PBidToSxUBmRZENROuD
	 zJKOagQN4pgkq9csPloFGmD7OhmQzNM2MJP3uzghABCoLotVHQcxL8qh5YT7DKdU1XPbp
	 ys/TUphQcMa5bcE1RB1MtGCxznpZ5m2BmRuyBb9BaR4BxSSQW/aRfYG7bkJDiGyflPOUd
	 aBjZfHIYGu8+gYrmqz6PCsxxLH98gpbH+mLEJzu5w3Cg6vFVw1R5ZNHMfklMrASSsMBZp
	 P/x9ClmoyOuoWs6tYK/rO7fccxeFsQ8IBn5s2rUeXMijZH29L1ar6JJr/zM+DymIIPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486832;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=AeC3Acm/tKwJbHvrTpiSaOd/uBQiMcEfMjFT7AAwrkc=;
	b=nxJD0Vpvmq3sXlUC0glQmXwcuerNa0vQbtNVgqLpKIXySbn/wu1rEJecoDpJHvPUytfg
	 gtQx25vIS/QTKHOU4kLEC8SYD3urJi0vRM4I+b0K8N9jgx2Elk1wc2tYR5QtWWe7AryOl
	 33hWsL19C4vGDAEVam6VYSCI0c2njodg7ytE6+r/VWvyLD8ssxPI/HjU1xiSZ4Pqpoeua
	 zLIlksSXXY8LMer+88b5tXeCzNnc6OdCgk3a34/z/QAMCV7K8vK4NrNp5WJvaNvtb2oVU
	 vn/Hc8fq775Ht9dVAXhkbH/kV1DYZ9HPnpzrSv0Eiliep3Z+ePgz2gBIW0MilXs0nUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWF6TrgV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B49606A324;
	Thu, 17 Dec 2026 05:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWF6TrgV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C93591F01568;
	Thu, 17 Dec 2026 05:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486832;
	bh=AeC3Acm/tKwJbHvrTpiSaOd/uBQiMcEfMjFT7AAwrkc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IWF6TrgV/l3rYI4QNPcYj93L3Z7m1Z9CvLq4Gqfr7V+a+LdeE9tgoUI+dynxW90Zq
	 UR19goH5nmP04C5KyEMfVOkOdQOGTACPHxTZy+DD9VWimKgyVL0NierDyD0u25Nsyz
	 27Tl/j8dPzCjeJL+3WG4oW30G7hjjih/DPu1ZX2ACL+5RSP7ixzshoPt+zW1WtbwRM
	 28WT7vub52oL2GsZwvz6ryEOvKPTku/c1veoxHdmqBDsTzeBIeuFUs43lqe2quQjGN
	 Qp+FIAhGaOuumORnqYKcx16y2DM5R/4WNIZKMD+QI5CLCWlp0RxprE4pm8TE/2cHjg
	 khaS25Spr0A5w==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:53 -0600
Subject: [PATCH v3 10/14] drm/vkms: report the device type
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-amd-staging-drm-next-v3-10-d86f404866f2@kernel.org>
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
dev_type sysfs attribute reports the device as virtual.

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/vkms/vkms_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index f851cef4ffa68..56984725a4e5f 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -201,6 +201,8 @@ int vkms_create(struct vkms_config *config)
 
 	vkms_config_register_debugfs(vkms_device);
 
+	drm_dev_set_type(&vkms_device->drm, DRM_DEV_TYPE_VIRTUAL);
+
 	ret = drm_dev_register(&vkms_device->drm, 0);
 	if (ret)
 		goto out_devres;

-- 
2.53.0

