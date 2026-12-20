Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787226;
	b=ko1SSt6lATvFOLRYchLnZSQOI+8VGBal/l8P4ZeIFXC4EYpALrbVKBtTGPUbNhO56+po
	 +c8pn+lClSLvJXS1lKdiokc2SOrQ9nZsV/nhw/pxtaCQKaIZEcoLcu8BeOoFbH9TRMb2d
	 iT3C9crexhqDcGqFi02w5qhKwZkUDjKqhjjknMpZp8W3PLUZrZYdbEkbJGYBJVRMtPG5n
	 Odgz9gMIngH0vpAGrZPIFXrbckvmyXEC8d/v2DwVD6/V5RKuUe6HprE9vn+wwVHG/AJ/L
	 f8nyLvcvjVBSOuFKfagc3e0IW4Irwn7B5YhtxlgidkNJX063BDXbuJP22Hu79/DX4vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787226;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=6fyrGD9WrVUA0r8bcmo73wGcCED39+SD19WoWd3g5Ec=;
	b=Aezkes9DJJqbKusAtuwbgxiKS67G4QPkdaERstxhCg0ztU7orowaJPRCypNtve5eTka5
	 2ZwtrAh7sogjDcwY5bLEtkD8t+7MUKsJ8B7ScZJ3bEFL+wMYsHD1RfZfXmsiHe+kq3Pau
	 osDplGdWuGdsNwy1kq9QNgJyEhTdXY5q0BmPPa9LG2Rpta7dQCj8D0PiwLTXeIEO90Qu4
	 u4eEmC9EGCBzb/Qs7OWJ+l73qwDQwsL+YtEKD8Dvgmq4ls/VKVNvOZnyCVVmDw8pTwl11
	 B6qMWhCHxS0eAlxh1lMmMhT57taIh0eVWCRodwQS31NtEQTVPzbh7+yscCwz9dLAC4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZNQuket;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20ECF606A336;
	Sun, 20 Dec 2026 17:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZNQuket
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EBFA1F000D9;
	Sun, 20 Dec 2026 17:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787225;
	bh=6fyrGD9WrVUA0r8bcmo73wGcCED39+SD19WoWd3g5Ec=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JZNQuketosWR/onGVU8bvna70dQaLl7JioL2coHy++wwwPoaGnoZfR8E0lahXdByG
	 8oM7ZEAry+5nMuvygvKit4KDqErmwkZa3RA9xMkQv12vmgQtrWs0ebdznWZHa0qzfa
	 Kwt6gx5gNLUnTf0VoR7q7XewVtV35vXFpg5DSsI8SuXjG63BuUWXcuCdrBg3mvX6J+
	 KJMUObvduBBMy7M9PgfvF6bwe5KhlnY7+Byv2d3ViIO57Snf8GQm4Bj2tS+INc3wTk
	 cVJMK0xvqr4CLwbqLIEmuZ+Ypjb8c6jifQcuSis1OJ/XOrrTSp9F5JwpqQnD0OKy/9
	 NA3npA1v1LhCA==
From: Mario Limonciello <superm1@kernel.org>
Date: Sun, 20 Dec 2026 11:19:29 -0600
Subject: [PATCH v4 13/14] drm/nova: report the device type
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
Message-Id: <20261220-amd-staging-drm-next-v4-13-969a3be6e3e1@kernel.org>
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

Pass Some(drm::DeviceType::Discrete) to UnregisteredDevice::new() so
that the generic dev_type sysfs attribute reports Nova GPUs as discrete.

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/nova/driver.rs | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nova/driver.rs b/drivers/gpu/drm/nova/driver.rs
index 6101449d8b0da..0754ea0a0d57c 100644
--- a/drivers/gpu/drm/nova/driver.rs
+++ b/drivers/gpu/drm/nova/driver.rs
@@ -71,7 +71,11 @@ fn probe<'bound>(
     ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
         try_pin_init!(Self::Data {
             reg <- {
-                let drm = drm::UnregisteredDevice::<Self>::new(adev, None, Ok(()))?;
+                let drm = drm::UnregisteredDevice::<Self>::new(
+                    adev,
+                    Some(drm::DeviceType::Discrete),
+                    Ok(()),
+                )?;
 
                 let reg_data = DrmRegData {
                     api: NovaCoreApi::of(adev)?,

-- 
2.53.0

