Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486809;
	b=LeaQ6X0RjM+9Niw7OC3yPv3hqDSzBo56wT0RyNe4lW8n1OnVI4w2IEII+5Coj7In+/go
	 Jew/Q3+i5Le7ASlXbSMtg9+iFXjiXt+eOuTlrSs9rhjb6+yc6vAC+vlWW6eoA7l2g6AhV
	 uuuHM2Kyzqkkri03Nhc44WvX/hzVnu0F7mAM3g22GZlFo08Xly+T8NKF8bZZ2Gzzx0Csu
	 SufZNjVqz69XslML2CjouG/ZLAkk1ywMzz1A16THocQGtTob32IxATW6RW8zmZlwiJSEi
	 WlzVlc3+pEmonBWkzND7pVYJq5YyWKKUEV58eqTHmVjaz9D/P538P/bMUji6UJx7YXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486809;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=1wDazLVczdO55jnC8F0FDzXi8p/hs9puWr9Q0tlVj7I=;
	b=0rvMfIlAI95JBvr6ZTKyOurt2PqcwhED6uOq99TnQbvC9D6g598taLgUTFK4BCVi881k
	 m7TH+p4mGl1A4UUWUrtsGi/x4vCLUawjwexxYg13PaO4QsS/r025VvTSeUGpEwlUS/+jP
	 +OZC73XGph9Jam9h/qyFrGKGyVkHi5Jj6xTu02lFkDnYJ7DSRav47Fmd4hsqPxQdrK1a/
	 2uEpyRXjz4ajYtEqKb2dZDG4iLavQcB++aCl/TerHvQCS5NpEUgLVqTH1YNjGU/Q8xvDP
	 lFdzrdi/2wPHSOcxzh+lJUCtBJc2bFttBse5jtv3go+MT/gPC7gyQb6Yfwdmc5WHp9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cva+0ORX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFD3606A33E;
	Thu, 17 Dec 2026 05:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cva+0ORX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24C401F0180B;
	Thu, 17 Dec 2026 05:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486809;
	bh=1wDazLVczdO55jnC8F0FDzXi8p/hs9puWr9Q0tlVj7I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Cva+0ORXOmN84xujBnK0gd4bdqBkMptHD3Bt2mpy3HRwZi7YI3P0hPlpecafDjw3H
	 2JTC5t88uu0H21fQowEbb1klWeuueJuLNxQClRDYvGkxMJ8VBs+2aLhmp9SPaMN+V+
	 zxOVwhMRjqNRG2Fub8d4l7Zd9EYRriFJHoknbAud/OBuo4WjZUO8EoTR/aeNOucSLd
	 tWiILMaDuzx8VtPlpdEJ8nAGMdbL3Mew4sLWEF1GGfyW3UJhdUA+ugSd6LMJuEuwNi
	 fVRv4KxgvARO0JtWYgFq+sl5Vv30Lfwn7c0hbWfAE4J2XZTIInJT3AWrStKiydau29
	 Zk/5DSvQ7mwVw==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:48 -0600
Subject: [PATCH v3 05/14] drm/radeon: report the device type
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
Message-Id: <20261216-amd-staging-drm-next-v3-5-d86f404866f2@kernel.org>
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
dev_type sysfs attribute reports whether the device is discrete or an
IGP/APU.  The type comes from the RADEON_IS_IGP flag.

Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/radeon/radeon_drv.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/radeon/radeon_drv.c b/drivers/gpu/drm/radeon/radeon_drv.c
index 53d06053dec8a..5b4b95b5be38b 100644
--- a/drivers/gpu/drm/radeon/radeon_drv.c
+++ b/drivers/gpu/drm/radeon/radeon_drv.c
@@ -347,6 +347,9 @@ static int radeon_pci_probe(struct pci_dev *pdev,
 	if (ret)
 		goto err;
 
+	drm_dev_set_type(ddev, rdev->flags & RADEON_IS_IGP ?
+			 DRM_DEV_TYPE_INTEGRATED : DRM_DEV_TYPE_DISCRETE);
+
 	ret = drm_dev_register(ddev, flags);
 	if (ret)
 		goto err;

-- 
2.53.0

