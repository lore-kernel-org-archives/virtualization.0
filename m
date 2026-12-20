Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787230;
	b=TUIzrTgE3K0Kya7SWslclrTmdcldFG/VJUW3+dOvH9pjyPjmYN8QU/fveivTR+448s8T
	 rP0RUPQwFMPAJU42p+jtBP/OejsslksDXPy2ZEzmN2j8CKGKNMcnKKz+Lc6Urz0eBupnu
	 AatKSeZwq6UfY8noXGiIAFedUi5lHAHWZqGBfbL4jkt0AgG+c+Tb3RtyhlsMQLpjYHWBh
	 N7MRBX4lkgUCbehHkLOZUKa7fxBmjUSNtXYBEfkopGbLNHHDrc0MoY5pRTYKU6euYOCtE
	 hwrdCkbnNCNYTXBQyq78oJH1tlBllrOhMcO1iqkMrCXnzOeYgqIv39WcrJl37RiR51Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787230;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=ngB4RqBxND1XWsH6tShgXqcYvMWDHZ/1nUucMIfTP8c=;
	b=I/Wh54G/nXhcrmL0JMw70ZD3vwX1x0xumIc/h9cSKE1Ihl+LMvuvMC8mnBKxSMxb5Xkt
	 lr8gcNV2iKIgqB2RwzAkzCOqtjcW4SOlIed8LBKTQDuW86aHu0UqiLqVUwTxUHdf2TBfa
	 +HdJmCBw1mSgSfK+2Gb68+ODFkCHYdKv0reoUA/NGqjEnCI2fQV31QWdoC3zral6Q2FSy
	 2W3Ze7gGNrQdqhhZoakXyuthO8vyCf0NOOnt0yfL/Zo0hffWMz1H8XsYoT4g+BGXnHKl7
	 pJnlb7ROLpvg5vIy02LX8A/hZ21XHXdgbyGgx0Fn4yYHVa0udNjEu07G8mga17rEUAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Alg/mdrk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D848606A32F;
	Sun, 20 Dec 2026 17:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Alg/mdrk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01731F000DA;
	Sun, 20 Dec 2026 17:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787230;
	bh=ngB4RqBxND1XWsH6tShgXqcYvMWDHZ/1nUucMIfTP8c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Alg/mdrkqK4s15pOdDplaDX9snTis/7/oGqnYcXq32u5iQjzHRe1CLr11mr0Pvmky
	 fYxGJLn9Mxq8lj7qaE8Kbk4pvqml5MyexvlNsXPxwEJrgmx89c0Wm20NqHzrPBxG3u
	 Na+LPf5ewOuDH9oVPWLgcO8zbxVuY7DInQBv7ctoy4Sn+WQzE2dAEp4Ic+3D3gVezA
	 oKPe3+lXbZ95MAqhTd/Y6RZLY3lzZrhEIAfryGBElhWhwOGGx6oFXTFEvPe7Rfuat8
	 9qbgmxG5ss/LPyKxRVxAS2/twXmaTr6iQhNpY9sS7Pc3khNzpTCaf7oWQENPemZGBj
	 50wLH1u5TjSqw==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:30 -0600
Subject: [PATCH v4 14/14] drm/tyr: report the device type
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
Message-Id: <20261220-amd-staging-drm-next-v4-14-969a3be6e3e1@kernel.org>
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

Pass Some(drm::DeviceType::Integrated) to UnregisteredDevice::new() so
that the generic dev_type sysfs attribute reports Tyr ARM Mali SoC GPUs
as integrated.

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/tyr/driver.rs | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tyr/driver.rs b/drivers/gpu/drm/tyr/driver.rs
index ca5ad3d85ba1b..da39adb206a74 100644
--- a/drivers/gpu/drm/tyr/driver.rs
+++ b/drivers/gpu/drm/tyr/driver.rs
@@ -148,7 +148,11 @@ fn probe<'bound>(
             // other threads of execution.
             unsafe { pdev.dma_set_mask_and_coherent(DmaMask::try_new(pa_bits)?)? };
 
-            let unreg_dev = drm::UnregisteredDevice::<TyrDrmDriver>::new(pdev, None, Ok(()))?;
+            let unreg_dev = drm::UnregisteredDevice::<TyrDrmDriver>::new(
+                pdev,
+                Some(drm::DeviceType::Integrated),
+                Ok(()),
+            )?;
 
             let mmu = Mmu::new(pdev.as_ref(), iomem.as_arc_borrow(), &gpu_info)?;
 

-- 
2.53.0

