Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486837;
	b=ZL1UfWV/MTzrQT1FB5mXdFGAwt6q9L97YYHKdk2GPn2L+7f+9gEpq35cpKAD68onA973
	 hkwZ03ork2zrSFH5K/gDsRTOsnWxURG24XLFCFfpV+68oVKIApixd4qYpJcspn4ycLmo7
	 z6C01fsEW5wpQxdA+GP+uhHzyRUy6sLgfsiu7lNXLrzS8EROSFUb+6WrgjQeNPruG9RGU
	 MKrPQ/aZsAO4Pf5QQu3Y6iMz8CMA9YVthoWtgsHYfVuHREQHq1sbHOTollD9gXDf+TAzB
	 eqp59IwzITlskZ2WO0nrM0kmJ6HQAQ7kYMkqbeFBB52AqvRYO20C+3Gefwo7grKtIGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486837;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=MKz+Zyxce3oDLkz4NdkpuSNXJzo56N7VlLg3fI0sZVo=;
	b=Apnn3+gJlSnVrq0vLdMLCoDGWVbfm4rt1Noq/4jWTQs4/PMZEwedfUoIow8oySpPhfsF
	 MiNM/GZ8px3kseX95QDSY5XnoZe9Xo6xW7i9nWtpFc2vrOIz5oq0irw7KCwy5NcYaadUp
	 bC3eZNZX8kyzn2psewvv4IadufWDTpwrCpnOHg9RnCJUZ95RQ6UgJwogNyBQDYIX1lRWk
	 RfuFyeLaPB9PfHjk7aMlWS/wZXmr0miXywEfDb7jNWTozZu0Ur9lzTxq1czIHtjGYROlJ
	 hyOi/BAhUS+6sHYsOOhFeKfovSTxpoHovCGwNTmoUV9ylu1Y3JweeH9cdAiJstSgU+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvT0yjDb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDEDF606A31D;
	Thu, 17 Dec 2026 05:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvT0yjDb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E73F1F0156A;
	Thu, 17 Dec 2026 05:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486836;
	bh=MKz+Zyxce3oDLkz4NdkpuSNXJzo56N7VlLg3fI0sZVo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FvT0yjDbq0+C8dCBu5WLVIIR6dcQA/XL4U3RyPvy76BmIdyn6kNX9g575Lp4KZEai
	 cEN/zPnqUdvwpG3SfmH7YuRRfAKoUrWcK2S6YdJUyogezh9J9uQce2kf7kEfZQYfrf
	 5mPEb/3iLwCm2nFVMLfxXXQsvxnf6P7vlulYBk594VMHEOmtymvIhDuLlC2V16V9PA
	 gIy+c41qmDTzNCLcObOa0Fxg+mvkgQ+b5V/FE2K4OoARlLHGVVh65CwCVYUQcy+7qS
	 oAY1SJeTIiN7yM8JJMNFxz/w9+ffXElQuTqlIOIm2Y9NA8T1+NiTqRHkYk+zpCLX6m
	 FDr+PP5fP/3PQ==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:54 -0600
Subject: [PATCH v3 11/14] accel/amdxdna: report the device type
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
Message-Id: <20261216-amd-staging-drm-next-v3-11-d86f404866f2@kernel.org>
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
dev_type sysfs attribute on the accel node reports the NPU as
integrated.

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

