Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787180;
	b=gDMa0HmcZ93/BvlrF2PRrry/90DWZmVrPpwkWn086uG7nKK2qgc25156PFkKjcPQnqka
	 Ts5/eAXkRI+Jc7FS/Z3hgJzdzylW3dRciW9FlfnRP0eDdx9yB7ufwa0lWqUlbzlUDblOV
	 Te1DZq9QekrmMm/fFldTlq171qTBLq47GouWf2HPwh6uFVjhgiHo5XgEN8S30J9sT018H
	 RaZUXL1Zpwd5YkoTG0jUaDTwmYDvbvVrOKo7hTIPKfufdn9IjRPtcWuZxAjdXyClMi6jA
	 JhB1trl+bzavkn26TQP/eHGbHsmtbsD3EdfoFMHf2jHVwJYBjso0TsHXvLXsVA6gyQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787180;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=t+pOVzAotMdbHYWL21enAWDVUnUxDC+b7GcP7BZHWd0=;
	b=VSFv1AAhG7CK34rUXfr6BWpgACgX4M/S8ZbOAdWZpDc+0QWdo0XALvSo1AMngWWGhDtr
	 Cm6cT5ypmSdsNvoS9IAVkvWwrHBE6Yx1Ri3uIn7mLrMgYevXpk3U/4qYK+uKqwszAxttO
	 MkGLJPqGL/ShzBhSOy4gmVBedQBCW7IxxPS20jnxbI2fMVQyVQtB8F66MUP9FivAW4Yz+
	 DpqY3XbyhrABfPGwNECwubNtQfdSmT6uKN9LpY65FzoJNboeiXSXp0P7x76dIT50TQlrs
	 4fBc+/UU/OAmNaEX2TQTRSMcZXPFilMEKug/JLNYS551okRlNQiZb1fE8L0RCDx9/lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1dR3lJ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3838A606A332;
	Sun, 20 Dec 2026 17:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1dR3lJ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8D791F000D9;
	Sun, 20 Dec 2026 17:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787180;
	bh=t+pOVzAotMdbHYWL21enAWDVUnUxDC+b7GcP7BZHWd0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Y1dR3lJ6DCuzT8ysjXDkXAlqdqVhJKUlTbDCEhNQHhVQd0wpJ+9W264h4rRqlbqsl
	 Q7hDJtHu0tw20rFGqkQg4Y9eA4NqoH7cpXqiZabDLITrIH5Xla7JxTfslTacd0nW1B
	 GsNY3jEGMYhdX77yDbR2ULOMh1mNZmRdApHWx3HKMRYEaKEKgpvrrxm9rI8ECqWqU3
	 COlqY94ozic0pdQ/wH/1szVMBij8KUsH4EbTHjifpFomui8q5Bj52FxXHaauzikcZB
	 WWvQgEhe/LDORz+eZFsTYRuaNE4gI+C1rZUsk6yeyfiBMymrIZW/xqPZhGRUCS+LSB
	 Hyk+icWp9GCyA==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:19 -0600
Subject: [PATCH v4 03/14] drm/i915: report the device type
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
Message-Id: <20261220-amd-staging-drm-next-v4-3-969a3be6e3e1@kernel.org>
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
dev_type sysfs attribute reports whether the device is virtual, discrete,
or integrated.  The type comes from intel_vgpu_active() for GVT-g guest
vGPUs and IS_DGFX() otherwise.

Acked-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/i915/i915_driver.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i915_driver.c
index aeb7b24c81c8b..4a898e0d58d6d 100644
--- a/drivers/gpu/drm/i915/i915_driver.c
+++ b/drivers/gpu/drm/i915/i915_driver.c
@@ -613,6 +613,13 @@ static int i915_driver_register(struct drm_i915_private *dev_priv)
 
 	intel_vgpu_register(dev_priv);
 
+	if (intel_vgpu_active(dev_priv))
+		drm_dev_set_type(&dev_priv->drm, DRM_DEV_TYPE_VIRTUAL);
+	else if (IS_DGFX(dev_priv))
+		drm_dev_set_type(&dev_priv->drm, DRM_DEV_TYPE_DISCRETE);
+	else
+		drm_dev_set_type(&dev_priv->drm, DRM_DEV_TYPE_INTEGRATED);
+
 	/* Reveal our presence to userspace */
 	ret = drm_dev_register(&dev_priv->drm, 0);
 	if (ret) {

-- 
2.53.0

