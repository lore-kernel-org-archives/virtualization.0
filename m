Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486823;
	b=0jLUJj7Hg2M4IDhHnh3DsVS4F1jLx63TChwyIAbdF4FIZNj+lGKYOuUU38O/GDh7KAqa
	 1ntUap1Ry4JyDbDfCeShYNo94lzezETqMfnwL/VFXsi6bq/cNdvK3OK9UVWT0qGGucDqo
	 Foos8uPeTZ1oFyJbaCXVK1tE9xnVfGj6WqpvNl/MNn3ezSH69SydEEQuMj+NLiGOKnE6p
	 fHkzDuZJ4oxg3S0VE0lwVaHfX88Ybch9pOO7I+2Zjz4qAehgdT+ToqxLCC5fuUewmbUQv
	 cGoCmX4WLWRLq1E8p2GNwCgdJ1/e4nD2uqniDqBgjAOhRmK4WEBOjzEQLl1NI7bpzLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486823;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=7w5eTI/FBD4d0sApcBmR5ZUeuI91xud7GjgeDQSdAgQ=;
	b=vgB98bG4I5L0QskbDcEV6Qs2J3XbxxoAW77hCI9umT26XKOpS7n4VkRThHqDtBTdHymc
	 yUY0tqokRa6s/lJcSrQup6Hk5M2m8ngWswIKmvnQlZbhx4XP21FtpDr0oKqNCyinS3X1F
	 4HGI/OUwXLa1LfvbQcJUN1Xk3hdq4vh9ky/lLPXXlxC0YNHmVhgs9/SVarwWjkNdry6M8
	 F7/IlErXtM61E1aNHtOS4eKLsIqMIjlnzDv6kjPnQSLoH+la9aIXrZOab3NLDzLt8zIEY
	 WLKrGuF8Xa49eP8HZFXwxM2emMsypebJ28yO0nqzbtw7Dd/Y0yMgBHHDgiF0dqBDFCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T03joprB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4C6606A327;
	Thu, 17 Dec 2026 05:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T03joprB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2BFA1F0156D;
	Thu, 17 Dec 2026 05:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486823;
	bh=7w5eTI/FBD4d0sApcBmR5ZUeuI91xud7GjgeDQSdAgQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=T03joprBT2RFOAr+FCYSVGnQJe91c5rU20VwF7wY/GsYNHUJ3Tsp4C9BK7VpY0QBF
	 X5Wctm+mzqcjO5Y3wxfE6PtrkbbgJeFtrFfDeuAIlABTFrnLiWk5hV1CtgwCmL02GS
	 ovkLwE/Qs2cC9iQVWibZj2/hVineJoyTt+OFeKA2g+7+do1dmKBAIFaLfnQ5KYi2D9
	 phHkC8VOrJIc2MrHdGhxBIc1/ibZwCabEBXj5zdZPHnvLPHoFXNVC367f65/4XWFbX
	 KSq91dabuywrBYyZEz5YUqg7GzAW93YtnD5AjaqzeLaJ0dhD7lKaB3q4Z4F+F6zkyU
	 Fbbko4CHh2k5A==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:51 -0600
Subject: [PATCH v3 08/14] drm/virtio: report the device type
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
Message-Id: <20261216-amd-staging-drm-next-v3-8-d86f404866f2@kernel.org>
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

