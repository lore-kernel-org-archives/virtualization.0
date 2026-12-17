Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486850;
	b=WEtk7/VL0qCkVRTSN35JAM0MvxdzDJUF7XNZyoAiX6TMITfNM02KPuG2kVI2Xzqp1Byh
	 PM3zU9yFe0jcbTE1rr3ZdqLxTl/ePAkVK2Y4NkiOwGMxgzOtveJVXuhnNpiH59fXWlA3i
	 2JbLQVVEZIUF5/COVXSvCSHtGzU9D4/7tiyEX3Y6Ip+Ja+OA64Knr2aVshWMLK7FTGA2N
	 AosFppZ3Hb0LePeLgic1W7LeMQGvIS+/GV66Q4d5WeP209A5vzpCVu5w/VXUDxQ/7jvUW
	 N7b7DnsrWhQQ5whGB20LDCOlwipDylUvuUcBuWCRzu7yO8GKIpDVQNyH0IB4sf2DTCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486850;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=KBhDQ/tmpDvPBhzryEz66OyzdGhEP5slsxrJoH9Xm18=;
	b=aXfHLNzUQYhyjJZYhu4buTRuG3maM1fO6Rt5Jwu18CGfqVzGBZcxGgB/4TPMBi/vExsc
	 nRFaNIuAWKMDEV1voEeK2Fd3c1QY35WnmBUaXNOfMwjos3wD0OsA1RdjhWLsrv2Lt9G6m
	 A0lj3fNdQ20p+beuoehFXd0Pc3rUO2M/BFHJkGg8kvC1Npeqq9L0jnEOzcsF6OyPIjwZi
	 w/t7QlrFR1PC/ojQ36ZvAu0YUO+IWyVkFz4jEre1nc7Y+barDqHbBXXbWhiwukOgqpQv7
	 G/R7MQusTxeTLXxap8UWQs61WckRdHkjExUUNC22EwTv/cT9PtYFjg9IZ1Kc5K92STw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=II7Z7290;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E4D606A31D;
	Thu, 17 Dec 2026 05:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=II7Z7290
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D3B61F01567;
	Thu, 17 Dec 2026 05:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486850;
	bh=KBhDQ/tmpDvPBhzryEz66OyzdGhEP5slsxrJoH9Xm18=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=II7Z7290RstXWtN+zLvTgv3VTG4VuyLVbkDkFj3G5IIeMTE+8u575OGt4+H3rwYZ8
	 G+noPqdD+metSxAOPZA5FcZ/9uOFunOqwo0YOZ+y7PxA1mcfXKJaBEk7uK/2ZBUgZK
	 FLdGmNDtRasTnQHDPkYSw/mf6ydVBqyPNMdBezlAb3zc3uL1rq3xRi6iipLRQNwPxZ
	 NCBmzXjI/OFAB4LmH2vqPk86yp86P46BFTkTHaSGxgO4wnfX6aSRUJfjNKYVvPxys2
	 1E+QsJfFqs3ZtHyKUPBbPRnm7X6R2TpqwcLYGsGPCcS0Bdbwnv6hax+7MbkOLGyWWi
	 j7aNF7XnBDc5w==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:57 -0600
Subject: [PATCH v3 14/14] drm/tyr: report the device type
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
Message-Id: <20261216-amd-staging-drm-next-v3-14-d86f404866f2@kernel.org>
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

Set the DRM device type via UnregisteredDevice::set_type() so that the
generic dev_type sysfs attribute reports Tyr ARM Mali SoC GPUs as
integrated.

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/tyr/driver.rs | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tyr/driver.rs b/drivers/gpu/drm/tyr/driver.rs
index c2b99d67369f5..73428935f7804 100644
--- a/drivers/gpu/drm/tyr/driver.rs
+++ b/drivers/gpu/drm/tyr/driver.rs
@@ -148,7 +148,8 @@ fn probe<'bound>(
             // other threads of execution.
             unsafe { pdev.dma_set_mask_and_coherent(DmaMask::try_new(pa_bits)?)? };
 
-            let unreg_dev = drm::UnregisteredDevice::<TyrDrmDriver>::new(pdev, Ok(()))?;
+            let mut unreg_dev = drm::UnregisteredDevice::<TyrDrmDriver>::new(pdev, Ok(()))?;
+            unreg_dev.set_type(drm::DeviceType::Integrated);
 
             let mmu = Mmu::new(pdev.as_ref(), iomem.as_arc_borrow(), &gpu_info)?;
 

-- 
2.53.0

