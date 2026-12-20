Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787184;
	b=yQabi/iYKo+S6UfdWFPOSDEi+4j4u6Wjv607srV8B7hwe1Uh/KfNVKPwpPWcXYJ0EWgY
	 6Z6HqNEjRA8BW5PAS3dZOdn72RLIWqVgbMMb0yr62K+wDpekG7nIKq1oekc92Y/OTNxph
	 6DjhEo6rvejwrIXnpBiNa/ZlDZ44NarqTp5qFpJ+WmOefpmTkNgm1E/vtOea5y2mqZ87S
	 79M8jVbfwlwU8zERSvDsYZiKd/D7AVSSNa73K6Agz3KjyrmZFANHoivlfOMyVPUgDsBAP
	 aaoNdz8zLI1K/S944cys1a8MGh/b2jIcg8CILsYCaspnT+CvDe2lNAeUvl7ZxGReSLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787184;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=9ljzcknyugV0VHvs7PUdfa2UaoaBsx0gc2kdvjO3Cm8=;
	b=oghKHki3R61OqKU+f0THw2+Jf4Bx1y4iD33RIlolRMHrW+4pF0ReTjGXexeeuXd/uItz
	 YYV2WM8arnFEpOtPKYLTcOu99A6oYE/FSWjYje26vElETnUzRCgqYWxJAACvTA6CvFinb
	 cyIKYGr4sZ2p3PQCJk3f1AvwWNc+H/CDZIZo71sqh7UgMXabxYRwTdr8J25KX2yTK0wzl
	 EN0oLXDBbxhPqjdczikfcj9AtEXvdeUNTCHAvW7RdRjdPII5/6E+N84Guj7KKcXRFDt6P
	 FepFPg+Wpj5EL3XsIc2iXB1WkPVeVeVZMj8u/d3DehSZ3MHNILgnFJpeOaVCR0aXMNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qta0swi0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15A3606A33B;
	Sun, 20 Dec 2026 17:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qta0swi0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B0921F000DA;
	Sun, 20 Dec 2026 17:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787184;
	bh=9ljzcknyugV0VHvs7PUdfa2UaoaBsx0gc2kdvjO3Cm8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Qta0swi02lO5EPNktPPRazmHLRriPH8BP+Mi80nV1nYacNywxFwtVv1xtMl6x/Hr+
	 kHvknTTB3e9shhv8E/e7eevpD5N5ljiOe51/HcQH+WDuzFkW7h2QxA1D234Mwc+UwS
	 PaY2rq22tv1zNBcCp15vF9r20TjiiPfHuFqbet2MZ6o/M7g2SnBXTgVeRlruAKW8Ma
	 JhssljQGCvlj2e4vSTZEYXTEBHUhn/ERvFqd4lQAU0YoqXoQRvso4L8KtALj8NKIFd
	 e4Bj+w+ZGUIWG1MNGwqwyiQCtmBmVmJnjIvcaANfspvPLUV0UTDepyWdj7tSYsnOHw
	 A7wM9hj3tzKpg==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:20 -0600
Subject: [PATCH v4 04/14] drm/xe: report the device type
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
Message-Id: <20261220-amd-staging-drm-next-v4-4-969a3be6e3e1@kernel.org>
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
dev_type sysfs attribute reports whether the device is discrete or
integrated.  The type comes from IS_DGFX().

Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Acked-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/xe/xe_device.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index 7e6027f49a4ca..a4361d6e84bc4 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1049,6 +1049,9 @@ int xe_device_probe(struct xe_device *xe)
 	if (err)
 		return err;
 
+	drm_dev_set_type(&xe->drm, IS_DGFX(xe) ?
+			 DRM_DEV_TYPE_DISCRETE : DRM_DEV_TYPE_INTEGRATED);
+
 	err = drm_dev_register(&xe->drm, 0);
 	if (err)
 		return err;

-- 
2.53.0

