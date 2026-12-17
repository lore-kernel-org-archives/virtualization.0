Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486818;
	b=qoJNG2lmYPguGC+VzeeMbtQbG7wAEGIjLsIf+uU2ySYNBHQtdFpJNDCWIlu7KCtJU0gc
	 eCZKtP6fBdeKOrz15CZ0ichi9XEi78pOw41ISMAKF+tsKw+WUdBOiE6WeJVnPzPfWUQ2d
	 fT8OlweVN/qkKDwSsqysulFPIQskGn2KbP0K5ziUxO5/pWVdBZ8SnLzxMpD8IOtjC4iwl
	 pZbeAAwQaxzX17PQ3VNn50YVWqAPuRS5BXl7me9mY0xX3eV7vzNqzBwrMvG4jlkAGDh85
	 zzkwKZgJUVmTsB+UL931YPX+jJbQxtP3zVNttq/v4jH6v1CDr9MbDZICf2/2llKRE5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486818;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=FkM3nfJh19H7l/ejcm8zp7eEd+Oj/l5Ubj4tOv5FpW4=;
	b=VXYfhI/OVmWwJanE7oN+ElR3mAxpBg5A/TuURulvDbQPicrkF/hvnrDKT+x8/Ikny8K8
	 31xZjwnTGriVY8cQw5aT9h35ig8YRcOnCOrOjEIun2xTZVwYzXLlGR09ZywEtVMpBk5B/
	 qeenynJxXn3EtPSKtLz4CW3Se8E5jigKqAE/JOOdL55/hT6EV5H4ykgBc53sGY25JjLWg
	 uNwovKst3izbmEOT32njjdK2P37ZXn1AIdsu2yeaqcxIpIuIaJTE4rR/tDYYJlMvzF12I
	 e68f/21D8bnr86gpN9YkgAA3+Xvx77vpQtvH0dWU5GK/SznuyBegQSB7VGp9Of67+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qu2591He;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16A0606A31D;
	Thu, 17 Dec 2026 05:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qu2591He
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36B361F01569;
	Thu, 17 Dec 2026 05:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486818;
	bh=FkM3nfJh19H7l/ejcm8zp7eEd+Oj/l5Ubj4tOv5FpW4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Qu2591HeUjMWke8PMS3zdQin64KZH4hXiPAv8opqs69Ztwm1hA9V7ubA/JLD0gHvo
	 TxOMxBWBSnQfQXJAbjOBelqUfGYT+vifseisZeSZTg2I/lpaphQRla4QnmmvbK4QHZ
	 Glrs2lDhqYtqctuBqEyKbkB1zd6gA4oc1iZKDVH5ivhrHCd/9GSkqeUgJ3cNBy8+cX
	 J5ZCWKbOu+u17SWqIdz7GnzMrsg2v4AijjE85jEDaP3aLluA35QawsgV+LrG0rDYrd
	 p6hY90wdI8gY/r9piTR8q3RGkknnq7U3pwKmCWxvYT3k2X8+WDKtfNbJA7MkOpvD24
	 lo8/dWHoy2K3A==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:50 -0600
Subject: [PATCH v3 07/14] drm/vmwgfx: report the device type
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
Message-Id: <20261216-amd-staging-drm-next-v3-7-d86f404866f2@kernel.org>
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

