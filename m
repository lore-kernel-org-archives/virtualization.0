Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787198;
	b=ifLT0RQ8C4X40o5BplGMwnLH0Nfa8IrVmdwh2HEE0hDVdx73iuOtMM7UrtOdIPT8eLy7
	 YmLXIXZ27+qDO+Y009u5qqxXyfzq9Aa37GXl13ZXnZfUQLbXR8cKVxdKF4wScxXOj+Kxg
	 wHExOc6Yq0xP5CezYczLaRE01c6Z0kGZSV1TBpwDoyQ+sk18wAuLPFaRZMzHMn0hT0lP2
	 72mr6V6+oj5QkT3McpbrDCdGRnnWm8Ul5rt+pWq7CAYMy4SW+Wj6fUXfrd70MW5FipbUh
	 ZOfE9/8BjU9OKt6NX+9/risIpC+v4bTSimjflWpeW4N2VEVbmjFPBeRwvSoiR3LCZ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787198;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=FkM3nfJh19H7l/ejcm8zp7eEd+Oj/l5Ubj4tOv5FpW4=;
	b=mSh5dAPAU38cnBEVCXeFI+VVQSJTjZQTpGiqcpLJvAGX4Q5lqwS9Yg+JX32DWyiq+JJR
	 9XVD7G4prrOCAqdaCo/OeqBHvTlV6uh1bDEuAzYecrI/1vtZPi9Uszy9AkE4mkNMdt38T
	 50X9uecPJEM4jwN//E9EUa7QCTGs0LLkRoIz8C6g8DftipBw9EN7YoLI4KIH9tVbOkeKL
	 egugfnCdPClqvsbDspQ83GLtygVAdVVVTbmbK6z1yLZpX5dw8TFYl9vW/6UgYSw6dt2XN
	 eS6BLxxEFtnizD7yyb0fAxhzff1cV1UBSRH0fb8FELn1HrN6vVtjuPicJUBv3Z5lzUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzlOlFUY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEC4606A333;
	Sun, 20 Dec 2026 17:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzlOlFUY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C33F41F00AEE;
	Sun, 20 Dec 2026 17:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787198;
	bh=FkM3nfJh19H7l/ejcm8zp7eEd+Oj/l5Ubj4tOv5FpW4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dzlOlFUYfDcjRcEAM+Ddf4dxz8QrvWHiyigLP98SxzY/z1XCxu9CrzSsOHA+nV6YC
	 52FybxwbQ0E7YeI7jdYWCW7oeUdcPqFMaJzs/ZlCV2eYCdES3qvKS2aGnQ476cJCPN
	 HBD0n3CdE44kjymGsJpSAXIx+TyPcYYAzsJmbaRq+jZkb3FNFX4FawJQCak6DKfHkZ
	 zwc0OsXhHqpttjU6LbdywmQT/jVYx1pCpjlABydA+LhYRssz5kriKw1os3cuHC05g0
	 QEB6HawRWXaVMkhSFwDrpok4UKlCCH8fWTr6W1XkJLYjuBRdiVcLgz9GYbILhmdJCY
	 VO8sOOCoFeqDg==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:23 -0600
Subject: [PATCH v4 07/14] drm/vmwgfx: report the device type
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
Message-Id: <20261220-amd-staging-drm-next-v4-7-969a3be6e3e1@kernel.org>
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
 drivers/gpu/drm/vmwgfx/vmwgfx_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
index 0f101aedb49a0..6f356899c3796 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
@@ -1643,6 +1643,8 @@ static int vmw_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (ret)
 		goto out_error;
 
+	drm_dev_set_type(&vmw->drm, DRM_DEV_TYPE_VIRTUAL);
+
 	ret = drm_dev_register(&vmw->drm, 0);
 	if (ret)
 		goto out_unload;

-- 
2.53.0

