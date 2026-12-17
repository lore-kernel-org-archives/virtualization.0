Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486846;
	b=v7zHNqJyGlCcUnKMkmwSEZcELlLVFmO1ou5lPZRP7XBZLCmAUMZqn7jC095R0fm7vHNk
	 pwxfh7srnwnBf57JHgBlclbIHcGwBEjPbwbC04Fl+B18YBBHjLJds7MBack9y4OSZcCV3
	 loKyIty4iz6iwBiVE6R5ynTpHGUl1fZ9tT/ySKPNK4/TXYpvpNidx4Z7gio+R5GB5sIPE
	 0yEOaZ/qhJ3zf+Bm09Pg+oOMlsxgPsMSSxNslkAtluFShZ3ExEWDua6Yb2j/uCZBwAdtu
	 oZTTy1ytW2H2WV5So1WcahS7JgpOWN7dVhRrHlLdIMaU9yg1+IudRMtQCOAjyfx5AHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486846;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=sVuyQrfQDjW96xgHM4FUlvj0tMLdVggF/b7PMB7uWUk=;
	b=waSAeTi8UGwYp4rwbcq7PSEVKlTZd+8R3LprN29nqWBHA6u52Eno5Ka5bNbNOyzAwWT5
	 XDu0vV0ixbNTOFO1ATXJ5oI1fspWA5/o6mQyXQ54DIzdkFmUTlWqmoT1FPl2BpTJZ38ID
	 uhs2t0sHzk67eF5WDp3rNV5xr5m1TuoNbqaNFKwOQ2rSdIwqKE1ALdEFRhLgQ0f7xGMIG
	 duaW+Jpe6Es94iUwuo+mptzh9xGa4tKbuZDezZG4EdtHiQmlTlH37Zuy2SwrEy4IuYqyN
	 i7hL+KGaY1VpIvUYAmVZI4h3ZSF9q/kfW98fqoiMna0HMrP0C0tb3PkCQCAuPajbscg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AG3W8ur7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAAA606A320;
	Thu, 17 Dec 2026 05:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AG3W8ur7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E0B31F0156F;
	Thu, 17 Dec 2026 05:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486845;
	bh=sVuyQrfQDjW96xgHM4FUlvj0tMLdVggF/b7PMB7uWUk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AG3W8ur71cDHJWREtVloY86hqCUr9NswLhF288gKqKL4sSy+I8jM3biLpY4kfiEa7
	 SlLPzSbQ4YNYv6phqwWquZ2Llkmtw6/Y2il4tsspTwkL/QSZU9F76fRctzjfQvgvFF
	 V/UhDQtBL8dtgJB0fOa+qmf3AWjvXi2GJ/XEdNVUmAMCs0j5zog4ym9IDJq0iw3FnN
	 ZfYLsNk3P4t6CeHH3h882j3s/nc39PYbFp//6XKNN6hhw2936IJo1KyJmTrdLO8kWQ
	 Zi0uq9r0yErtM9/Lu1ZAt/vIzyMQd7/9+qoVQG85mdbRntc3KC6RZ0TPNmjZJi1k+V
	 TqMZDTgJfyznw==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:56 -0600
Subject: [PATCH v3 13/14] drm/nova: report the device type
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
Message-Id: <20261216-amd-staging-drm-next-v3-13-d86f404866f2@kernel.org>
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
generic dev_type sysfs attribute reports Nova GPUs as discrete.

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/nova/driver.rs | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nova/driver.rs b/drivers/gpu/drm/nova/driver.rs
index 44a52e60b3c76..ec65626ebd3ba 100644
--- a/drivers/gpu/drm/nova/driver.rs
+++ b/drivers/gpu/drm/nova/driver.rs
@@ -71,7 +71,8 @@ fn probe<'bound>(
     ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
         try_pin_init!(Self::Data {
             reg <- {
-                let drm = drm::UnregisteredDevice::<Self>::new(adev, Ok(()))?;
+                let mut drm = drm::UnregisteredDevice::<Self>::new(adev, Ok(()))?;
+                drm.set_type(drm::DeviceType::Discrete);
 
                 let reg_data = DrmRegData {
                     api: NovaCoreApi::of(adev)?,

-- 
2.53.0

