Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787207;
	b=kwAK+wqNiXA+Hagw4c9SuUCNqzMNW/FOn/o07akO7yYnmdIvfaFxcv8dMbl1nw1xCST5
	 ms7I+hLlE/en9myg+gHXtGggR8U/GzxyO5GGy4ve+eGF7L82GZ+newYvTbc4xJmu9kUHd
	 xDuP49tEbTnnpG+kdfhvawn5Om8JWj+GKWgOjvx45G4kFWMSdpPXvCZQ90DoY2GLxJMPr
	 JfgwyqhjEG3ptfSd/EhnI3zz2YzAAT2yfEzyT2a2JsNwfH58qfVDefRBLUBde3qnECW26
	 OaKvG9zAttKfGqByw1fzv5P4cwL7sWtdQqGkUYlHxGDbu15I5TRMKS0tul9hOYesgmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787207;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=X8zSsKaTbWQD39cfL+l+b61DqyUTAeHI1RKxqHYXgJo=;
	b=iC3fKIO8U0UFYHtvpz9uitF02rTSIOVF4qA9hYz6PdtRodalIp55+ojDUCPYFEvVgQEi
	 q6h8rSZgCohQuHLXMu3Ba18nba7tli4JDjtpYjioJzwQeTdJfF5gMkfYV69Zy8QYulSlS
	 t0zajhVNRG06s9rIYprg306HnxJ1V3uGipOj14mTGxsec2cNYUy17Z15yHkINhYfY69sr
	 z2gJGdYyJVYIvKo5+7ZDrBzj1DXA+MnCCPte1f7DwNd6a0/69O4NCGDkdMSB3OTZ5AKI0
	 opKZgfRYyyxP6IH+34rFXj7lErQALezfcRL0QCevsRDbDoA12ox9tlPfxMlo1uXx6jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=om2ryDne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E76606A333;
	Sun, 20 Dec 2026 17:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=om2ryDne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E98B51F000DC;
	Sun, 20 Dec 2026 17:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787207;
	bh=X8zSsKaTbWQD39cfL+l+b61DqyUTAeHI1RKxqHYXgJo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=om2ryDne9RFDWLH0EK2WbCIejKqLTXiiExWkYUmECS/RNJ2NXrjWd3zr3xDhX853s
	 8cHaDGj06jPR06W13i9Gt49dQD1ana4QEy5bJNh8gz+xtHcBv7mBXsHIzbXW/YsNBx
	 1jJObIpmGef97rZR+5LhdFNTdhYv1xrCyLnTqFk/63nXzYj4v+1Jj3paGWy6Wyyufc
	 WlT9bHOtYTBCWW2YjGuhRbOwa+L2c4bkjGwHDWZFADYuV4OM3LP2rghn5AQe49AnRF
	 Er/iA080BdL207Z/89GwUZQ8+V6Ilw51BHjyMtm8R9q/vNlqPjfy/J21gtC6N2O/B8
	 D0XbRGgAPggSw==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:25 -0600
Subject: [PATCH v4 09/14] drm/qxl: report the device type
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
Message-Id: <20261220-amd-staging-drm-next-v4-9-969a3be6e3e1@kernel.org>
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
dev_type sysfs attribute reports the device as virtual.

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/qxl/qxl_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/qxl/qxl_drv.c b/drivers/gpu/drm/qxl/qxl_drv.c
index 97df9d3d69573..1efabe9896a14 100644
--- a/drivers/gpu/drm/qxl/qxl_drv.c
+++ b/drivers/gpu/drm/qxl/qxl_drv.c
@@ -120,6 +120,8 @@ qxl_pci_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 
 	drm_kms_helper_poll_init(&qdev->ddev);
 
+	drm_dev_set_type(&qdev->ddev, DRM_DEV_TYPE_VIRTUAL);
+
 	/* Complete initialization. */
 	ret = drm_dev_register(&qdev->ddev, ent->driver_data);
 	if (ret)

-- 
2.53.0

