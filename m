Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787203;
	b=ahzLGVM3C5G3BbP0DpsVYIZEXeUasSiDMltxeiUtBFcUxvroJpjaUdJU6TB41MGr3Tiu
	 iM3OrkHKPBPQM0udt8ug4QGhHDEXmxOWZrJ9O7CrpmhPQpS3LMgV+9EpO6REJ/fbm6rNV
	 oilfVHkLVZk9Rdma+lm6R6vu629oyygPOhAjF6WOXi5HWuACOXESM2XAIapo6ao94AlJY
	 IetL0LOjEFZcJRcs1FWOpmAV0rhZphNOudQYCwMB4OBPO+aN+Hk7Y8nMuHcMHm+U+6TaG
	 vxPcq9vAezztw2Le07KXTwJ4mHZavBHj9M1sWHiP6BkAn01gdkDMZpjaGnBa4RPgV5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787203;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=7w5eTI/FBD4d0sApcBmR5ZUeuI91xud7GjgeDQSdAgQ=;
	b=sypFfQ3bMZ9eCmu+Z1gMuLx97ZTPR1XoLLXvhX1buZSOkDcgHQe9dbteuqKTu2tEUidU
	 DUOa+fos4PCohJK+1ErUW7uBFTqHe6KaX25KtMmlopoKXn2RNlJJNhioAOWQ3tAjRv1h3
	 4GKbDXo4x7j5G2hi3JluPUtSuqZ3b2hoEwrk2E/qSLnHYPLVJ/yaUjDFrvpIw8pO6dMEk
	 iAgriGYkvqhZ2TM8A9lN4F13BnAQ3XOhg3RBc1xjup6EqSvzSCm2ka+J8FJu9OFOtNO/+
	 YVY2cQl/BH6ZKJGlX+aayeTh7A3Op3pSlcGvcXUDfFgAGOM3fFGlqPWNl4AuWOdThew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRacwpbc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C164606A31A;
	Sun, 20 Dec 2026 17:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRacwpbc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B0521F000D9;
	Sun, 20 Dec 2026 17:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787202;
	bh=7w5eTI/FBD4d0sApcBmR5ZUeuI91xud7GjgeDQSdAgQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NRacwpbctNEfpDSOqyRCrabEijLeQZFvmN67nPYp2Y5sHOhb6DVec95rNF1Vy/eaU
	 saHQarY/vv+X3Js+5yxW4hsfa7nsoG2lRE7TwrhuOtYXt+rCCyMRUmzkwX91yyxGvf
	 BfOOaKU4WdfsljN5Mt+Ql8JGw5RJJ0EwDWFWY4CnMvEzS8NunONYVFNqhxEHqQstI/
	 cqOXKdyFoPdalSeWgGvQUUHD4NgJWEauFw4cBhKgOfd2ZGTMFJijOaMkMYrh2NI2fu
	 DVhtOCJX8LBYyFzCFopVT5FPM527sn0lmAQKqtatCG4Z/2WwP4Bg42Jq6jTDkYzMBm
	 rr7SmjWyI5rvg==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:24 -0600
Subject: [PATCH v4 08/14] drm/virtio: report the device type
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
Message-Id: <20261220-amd-staging-drm-next-v4-8-969a3be6e3e1@kernel.org>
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
 drivers/gpu/drm/virtio/virtgpu_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 52c174f9bff7f..f30ed47b95f47 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -104,6 +104,8 @@ static int virtio_gpu_probe(struct virtio_device *vdev)
 	if (ret)
 		goto err_free;
 
+	drm_dev_set_type(dev, DRM_DEV_TYPE_VIRTUAL);
+
 	ret = drm_dev_register(dev, 0);
 	if (ret)
 		goto err_deinit;

-- 
2.53.0

