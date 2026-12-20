Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787212;
	b=2Xtcu+yOhOtQddzjwLSA8Mzcppqay258mZoQIyqDSPRfcATd6XcZ2JlRhlPDVzObM7tG
	 V9tp9eLdm/ZFKMpEm0a/rbCODP4up5lyzc/BlC0xuioj/KKBqInZCJaYpG4BUr+KXnLFR
	 C6qNqUket1FGIzIzbNAB8D9y1Pq7S0m+jRn7RSKdhDdesfSCF4KViOYlrv2bEtwgOnV8y
	 1M/vXG11TF32TNsXzh5tp8mDp0pDWWBjERP8jgVlZvst3I10D0m8Wm2g8m1/0Cejedv4Z
	 nrJr2F7aLMt/UrUA4t125gz1TBq/0gi/PbVKYSNNTgE2x1YcjX2mYBQ/AwHtR4tDRaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787212;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=PdVFSnvuBdZJMkYnLtZkCtHJmvGaw5okMiKn05hSgdg=;
	b=gTo62Ur5ocmtUPpkVQUWx5DzGHTqYHRrR6RdHKszVoj/QUBpacOVJEPXcIL7rYLVt9Ky
	 oVOyqYgAR7jO689xARtoDY4IFM+3zds4bAWAmnyLG9JRMADKNRoXVNrJjAFZF6F4Hd/5z
	 1PMi/D0rJSh3nFvII9G+w7zvJ94cOASkKJWru5NIn61S1i+QmSu4trfSncocvJ3oUWsek
	 3a0s+yKWn4I0czU7i2DYML9gA/jpWFv/yqfn7wHf48NstkmCldZ2rq0pGfCltJhKKgVI4
	 wtCGP7NCe+xOO9InzCQFNZH7bmaIk3UQCF7mAkO9SjyIt3Dhf1mFRcVLifNMn2abYbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyeqLM2y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE80F606A336;
	Sun, 20 Dec 2026 17:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyeqLM2y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724A91F000E4;
	Sun, 20 Dec 2026 17:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787211;
	bh=PdVFSnvuBdZJMkYnLtZkCtHJmvGaw5okMiKn05hSgdg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UyeqLM2yJ59IrMJZKLbgTIbANBxiJomOxK9e6yisbHi7ap8gMX6QN4cAcC4+HdYDN
	 FE5h6jbcEzZTqbs64c4rcz/112KckEeUuVlL7RLAxNGuYnnDNp3vKSTtvSNtig8UY0
	 Z3vZfYgIvll+Wn9KhRgrZCB+rQgeSPf2ok6+P5BYI0xW1JSM/3ULEoF+wPp7P4E+FX
	 ckNZxeDgb2gaSqwPU+9GRyWiI1/w/QjeDy16ZE4A4lMUciAmumGzbqHG7lyMk4AZJt
	 vkjyVFEG1h7dM4R480r2PMWpSzVB/FBTMtDywbuySyuNGCih8pDIeunMlXYa6hyx1/
	 FE01j2PW48IUQ==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:26 -0600
Subject: [PATCH v4 10/14] drm/vkms: report the device type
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
Message-Id: <20261220-amd-staging-drm-next-v4-10-969a3be6e3e1@kernel.org>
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

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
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

