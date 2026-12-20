Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787175;
	b=P6v6nBb4MCEv0kwCTc4fx96WBRfO0rmAi3Pwzf+XI5hE0X23aR/Qf6f/0D+TD3r5fPj+
	 9yVl3f4e1JheOv0yrMhXp9UQwN1dZQULGVZB5s87+dfyefh9s9n+dKgPMYsgWHbpcsT42
	 f2uoChzZwJsgxwEYdEwV1PNTlYTSPageGJrrY4C1r4BYW1PscQl09kYamdCuGJy3G1QKs
	 2YSRx9UybRo61A3hKUutbzUp5n6QvMotGDBu8/frBmD/YZVOtMf+d6lZ7unJgLEJyXHgs
	 7NNoA1ojREaU/iCL4C6V4LxSxsp2W+E3kAcSsePrIl0sR/6cEmtwfssyaDSjy04q10A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787175;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=FwoNRgNCqAjRlWMQpawFfrbgLMS/90TQTRjGlGfDiys=;
	b=uxo9t3+zQwWr1VWcFkQK3bLHzRvkw+QXJn7PYuhflmcpskbyJ0nBMe9gqDbClRyRVSRl
	 7negUnjJovTS5YkcQudv4zxA1mEiUIK0LV+3s6BuLI+0zl0V7uChqgBo1i9X009U3cMcT
	 OD8nqe3nSXs0cLyBzv3PufDnlmlzImueeV9Zup6BCFSjMMTsdxRIz4TATf4pMeS7FkQTw
	 a3Mun6Fq+DMT8YZN6kClSp0IHcI1tnLRBFbhCA9N7GcQ9aVdD3gdtjEY81fOEFTl+4d9X
	 r6MksqSsgdblyOc/m7r8GHA9iNo4kErgk7IXJS/ESq/WzdPMYtpRDcqnrdHYQUqNXGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgBuRwAW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0788606A31A;
	Sun, 20 Dec 2026 17:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgBuRwAW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26B9C1F000DB;
	Sun, 20 Dec 2026 17:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787175;
	bh=FwoNRgNCqAjRlWMQpawFfrbgLMS/90TQTRjGlGfDiys=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kgBuRwAWs65/c52C2LZv38SBdamhcikq8y94p6F8EnBnmmPEZOahfTtdgrZDYxv+p
	 yHoMtfXF2u42ID+hd9uUOq1aYdlxz9tRH+slZGfWI3yzkRToiUl1RUo7ToPQO2sl7c
	 3O7CwIHcoAPczOXzon+MMQXPoUHNkxiqfrj70SmFHAmFnDUOfwAJi466wA4xQHKp6Q
	 W1GalT1g7V1oBe7e8cyGc6iBTgDUjC0vCK+bQ8CGDn3+l3Ca3xM45m5kUN1bmX8dmp
	 CdLNssyzrTORaNCRk4uTLnFK1qLxP3RauKSk/KMxvQpyI6z6g8QRxiOXTSDjiqg3ZK
	 3EkOMgrgunIzA==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:18 -0600
Subject: [PATCH v4 02/14] drm/amdgpu: report the device type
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
Message-Id: <20261220-amd-staging-drm-next-v4-2-969a3be6e3e1@kernel.org>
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
dev_type sysfs attribute reports whether the device is an APU or a
discrete GPU.  The type comes from the AMD_IS_APU flag.

Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 3e5634de077f1..a969193cfeada 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2498,6 +2498,9 @@ static int amdgpu_pci_probe(struct pci_dev *pdev,
 	if (ret)
 		goto err_pci;
 
+	drm_dev_set_type(ddev, adev->flags & AMD_IS_APU ?
+			 DRM_DEV_TYPE_INTEGRATED : DRM_DEV_TYPE_DISCRETE);
+
 retry_init:
 	ret = drm_dev_register(ddev, flags);
 	if (ret == -EAGAIN && ++retry <= 3) {

-- 
2.53.0

