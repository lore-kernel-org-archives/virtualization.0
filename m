Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787216;
	b=nE31XblFlWg7W2J46M/p+gllwDIKOOJ/dTktq63NgoS3Yt3s/KgyE2i+O5rrmeUJuRBA
	 GJJT+LkQiXxnektTm4d9m0p/D9HSbQTRrwHKdgltgFBsWfREsIDV2yv7CsVDVIviyMUht
	 79Zf8l5d2tvJd5UIR4KjrbPJ99ngdtm8bVxHgEo8AzVW0BFtIhEfWw1D1JwWXvEFd94jY
	 za+BX46EbdTjLSDIlny15bO5xEMzAgk2yHCs04U1yHlDtLFOkzNJWPIDGZB8nhxiY7hFK
	 +hGkEZeUYeXSCwqh4OutmVFAQNKpKAusddgiee6e5GTgJDwY6ykdl1zPRdea4Pg/FyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787216;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=HOG9MLVuW7p81v4pMJIZG+sFGT9THkrZMVu8sfRxNrU=;
	b=WOxoCVPGeO1yCdCz0oe90jlyxBqqxy1LcKO3oKkF7d0k4ngsDHK6JxAMhcBkkSDMnauk
	 j6xMMG2drpXfzUzBP51SJ7E5fOD2w8dGG8FiRaQU2m3b47dh4blzvW8bx4N6YQD5KlQdg
	 cVR/v7cTUfUgyNadAc22Yhg67M1+iFEs14oCvMiEAmOAXYIY3yhVSlwNIcm+uOQhQUbZl
	 N3pik9ig4tiI/Dy3zVBWYlKp1P2BORZM8MXcMHkPOsngP6UjJmp0ATsBHkLY2psWxjQro
	 YMovLtmO0x6X6XmP5Nx0Clt/YJ/KbTRixybqzBoDC0G4JN9laEYC0p/es8NaYCfIGig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSPLi5EF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F68606A333;
	Sun, 20 Dec 2026 17:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSPLi5EF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0218D1F000D9;
	Sun, 20 Dec 2026 17:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787216;
	bh=HOG9MLVuW7p81v4pMJIZG+sFGT9THkrZMVu8sfRxNrU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bSPLi5EFVAVPitfaZkRGI1+b63MrmfFvqEB6oV6kPfe3xSybXvi6erNEZhHoE0gr2
	 201nwvxohQj9faABPyCuf2yq/S3/RFGmc/CzFx04U0cRoD9tiFDMWbObP4CpIMSC0B
	 7LsfOQ3Zj33RE7jNbkJr4S1ivUGJKDsOJ4yk/SOzB4Pq9YuZSJFAYKPziddrJVj67w
	 u3EbgPMJRK+huCM2vA2y6MSkiYeHu9dnGKr5qVPcCdBVlGcrfQu7wdRXWW6FRJjW6f
	 MOXR0/h/z7ExbBB/VMM2fIaeXMvT4AXYJQ1AVwhqa93R4FQh5jfC8SrwOKN8xJZOS7
	 sqlZSEZKHQXVA==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:27 -0600
Subject: [PATCH v4 11/14] accel/amdxdna: report the device type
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
Message-Id: <20261220-amd-staging-drm-next-v4-11-969a3be6e3e1@kernel.org>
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
dev_type sysfs attribute on the accel node reports the NPU as
integrated.

Reviewed-by: Lizhi Hou <lizhi.hou@amd.com>
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/accel/amdxdna/amdxdna_pci_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/accel/amdxdna/amdxdna_pci_drv.c b/drivers/accel/amdxdna/amdxdna_pci_drv.c
index e4688d7c77e10..fed6e883ffa7a 100644
--- a/drivers/accel/amdxdna/amdxdna_pci_drv.c
+++ b/drivers/accel/amdxdna/amdxdna_pci_drv.c
@@ -459,6 +459,8 @@ static int amdxdna_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		goto failed_dev_fini;
 	}
 
+	drm_dev_set_type(ddev, DRM_DEV_TYPE_INTEGRATED);
+
 	ret = drm_dev_register(ddev, 0);
 	if (ret) {
 		XDNA_ERR(xdna, "DRM register failed, ret %d", ret);

-- 
2.53.0

