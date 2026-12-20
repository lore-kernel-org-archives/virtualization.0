Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787189;
	b=H4LQcJDbxaIh4Gvlyp0FGa0u/h1xqyQcY1F/sbHwp/WAvhH0tr0zrT7KrFEfqo4DH/vi
	 BmVOYldSsB/o199NpTJnyqGj9rVycn/5cfqG9RlQ4rs48gA5me5CaS/wYAs3vppSrt87z
	 lLHEqgOVXTw8JV+mLr9Uw3UU7rmoe1OolTBjA3No5N0odcWDWPzCTviF9WcZUr+aR1JbV
	 oq2tj+8FpD7lC0aGONm/aht/GpGmoEveEIDQvQqnBKH7cV/DwtSWDheza1EDvPf2pYJF3
	 c5laosIocFYZikeECAWQPA3WVBvUnk2KGWZ2P8IbCkdo5cdTbZMheiX4mTCIBxsUYoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787189;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=1wDazLVczdO55jnC8F0FDzXi8p/hs9puWr9Q0tlVj7I=;
	b=kh/kFKah9qGOWg03DNW2Y0wEVlPLHTceCYtYpN8HtQP9SQk7D9gDFU8t1qLIVxcE4vkc
	 9yq7qTVXA4+R18/RLwzjTerCWGq1OaoPW5Ei0qsmdgsEOodmxUz+b9d0BpXTruRovJTFd
	 4H2QuCkkwxSHt1mjWnDOA/uWgvcHqRhpPqiyPhEkpzvSfunDwyVwZCJ1uOrw4Leyali/A
	 QQ+xNS+qQxVah+kcOevKcCTihCpFtQXrCU2MJ9cobBNmZMP3EGOMEnIXSyHy0P9sshGcp
	 L2QbHQ/R9YC55ul8StdkFX/QWMCz1Z6TVZkP12UiL3N9vcF1n3lULv50vCqO95wzlBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOjG+lt1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590B7606A333;
	Sun, 20 Dec 2026 17:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOjG+lt1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BABB51F00AE8;
	Sun, 20 Dec 2026 17:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787189;
	bh=1wDazLVczdO55jnC8F0FDzXi8p/hs9puWr9Q0tlVj7I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BOjG+lt1eJ2nNLbYN7CGdXkgVL1w7GYxM4N4ZdJYBcu9I/qZADpMshwiAF5BCzBwp
	 M6/GiNYVVHkBr+y6vJevmbVUquDSXRIJoihp/cVxn3Om+A/qvsj4WI5O+QCHNzLudC
	 HB99N1mhpcqfR2gxoM7hXytNkli4ucseOJ4EDnNuVtXBWu+EnteWh/D9lb6q/EPc1T
	 TE5/HEyChVxLXmiQDuANWQQRbAbuVW6rGDjAYYWeIyuvjfNMzbm24hh4hodprmIgKM
	 69f/lYcjeifOmyn99k2WnKfCUfciyGq4mzPHXz2kcNXxp6PSPg5e3+CnWK3oIGtEH9
	 TrGDBn4naJyaQ==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:21 -0600
Subject: [PATCH v4 05/14] drm/radeon: report the device type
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
Message-Id: <20261220-amd-staging-drm-next-v4-5-969a3be6e3e1@kernel.org>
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

