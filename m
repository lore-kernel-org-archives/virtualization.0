Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486828;
	b=NmbtMuRV5CPWRYz1AzbcnSBwoKk855enwlpA6K2gdxB3SM/DvXB+iBp+UHDPYfx5nvGD
	 kyGkMs7iHw7DtE+JaKjd+67v6IVYTCcSuNQKwpuQFa4QYfGo1esKl679wWzMTGg69hWBU
	 1QyUyeaYtCDoh7o23jCwvjx/Bca+UL2gJrfOYpJpA62Vx9GJer3CE13PWMVUY93rjJwb9
	 fWcJpUspUvI8xxpI/he9QnDlZqYM3zyQkESsXosDshs2JpT/OjrD4l6Ryj+OWZ3dEv2iS
	 3jQ0g29IMIZqv+be2bYIUsfSYBqfhOVYhsSjLvLd2Y1x9GSjkUAQPZr0iJm6RoMRmcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486828;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=X8zSsKaTbWQD39cfL+l+b61DqyUTAeHI1RKxqHYXgJo=;
	b=1t7r4FNiMfZAWMkjIQlEskOcfEplp2jOocHZYOePsXaxuPwgYmKaiLd0PMee6kbBOyaf
	 3DMmeY9GaTm0Qsp7aiZRLm4bnoKYylZuHYpRxK6Xr1kBiDfPdgeJEXdiXnDslp0P++Jbu
	 7XceG60N4CA/JJvGH319HMBxHCDCd/6oRJJx+U93CmcMitjJMUAEDhJqI/YknO3gJXvnt
	 2Gr49p2Z9ZkaFxg8Ps9weWiRSXh9bS7ZsvU7b6RTHNT/z+82bRCOWCoI8Z8X0Bwxl16ec
	 ToeYZ/aYRFPj+sdUkRwPOBesAbypjWNsl6d0xiDqrPT/OFn9RuADAWhhUfKInf1lCYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0c3eort;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D58C606A322;
	Thu, 17 Dec 2026 05:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0c3eort
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41C451F01566;
	Thu, 17 Dec 2026 05:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486827;
	bh=X8zSsKaTbWQD39cfL+l+b61DqyUTAeHI1RKxqHYXgJo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=i0c3eortrno868YjZ7Gv7m9YfOjgiLhGsbRi3pkQoLuTo3OzP6JBxFUfsq7kWPWBx
	 LOZ39Z2OoQJcFhsRBTRqV7UKELqqoXTPZi76UlM1vWnyCtaaN1KhlO4Os8wwiVlO52
	 RGWG8ZjdT0KZziCopVWZfqdKNrV46KTlA41yz9AOepUfOLQDixGGwKFEV9IDllFB7q
	 1qStWznVPAiNNt9gev5AVuL/CsBZqT7ezTU9JUZOnkdgNLxKIGrP+HpjnL1A6OR0Xq
	 7QYrjDWlSKyY85246NvmINZS5L/ticMFkWjRRmfhEDB/i9BXAH7H9XEQTCgqWQ7h5t
	 2k0JOLZ1UU7ng==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:52 -0600
Subject: [PATCH v3 09/14] drm/qxl: report the device type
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
Message-Id: <20261216-amd-staging-drm-next-v3-9-d86f404866f2@kernel.org>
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

