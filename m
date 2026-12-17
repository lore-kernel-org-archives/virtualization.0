Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486841;
	b=L4R53rbyQFkPWm+mJVxagiHRZDtCH3VTt2tgxSWoPODHG2AfVdw/E+5TIpJNBC81fgdM
	 k3gorJjGof8GuNmgrnFJkTZxqMV6dgAeHukyP+P2rsfZBeKERkzwZmC+56qnyRctJ8Axj
	 /y1C4JECiALWGWDdBP4+yD1xcFOu+T1Gzcxccjpfs8Q6Kw5uBCzU2ZkHUi9x10JNTMtE1
	 WBCjBnLwbsy98zKc/hIqyaZpa+BgDz5LHCDoe//7IQi8MvfVThbgfF+pREYqYMlvG/oKM
	 sQG2cECx4xLo5U9OmsiynOkR4vjPViigJc6CIpvQxq9HkpaFddT9QsH8Ln+hdGcW/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486841;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=HcLbbRE3CM8mctH+N7t5MIhNVtdYI5iXa0Z5RqakeCE=;
	b=gn3DCczSW7pz+oQX1WE/HWrjB8rBqZRsvgNqE+3q9+1qN6D5kV630Yn4l14iUZ1xf/Fh
	 tg0vRJCVGCtFGkMVwEpGYzEryKh17pewO1IQ3NDovZqkFO6YIItJ+4617kOmGAEr4UA9B
	 cAgk/Dbn2D0DwPDX1uRGtqok3JD+ZWu1rU39hIzaI/3rFmFIrYJgphnWHGTqRVYJLyDwU
	 VO2Znt6tgFArHOnjxHz96/d1mCJ/GxQsygKwnuIa+cEz6Rg6Z6Qf+0n5qqkwVD+2asOJz
	 Q8KmyVvRfC0UUJINn06PZB4ILTmdhu5jY2Gng7QlBsBpgwBjNV9WG3sFxfjKA/GOOsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mN7ehfhG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94217606A326;
	Thu, 17 Dec 2026 05:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mN7ehfhG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5EA71F01564;
	Thu, 17 Dec 2026 05:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486841;
	bh=HcLbbRE3CM8mctH+N7t5MIhNVtdYI5iXa0Z5RqakeCE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mN7ehfhG/wxFhHF1/B2kD3vUxGOQmlxTyz8qVUBE6Ygi/12xDW1BIVbfZkoyJmacz
	 I5Edn+QDZfBahU+6/Z41AwbTFjyFajFaP72mTM0zn9hM57svZppVsWFCak7buA5MnR
	 1NLJPhtXpaK+lmemA7oK3mSYmOAlh6LejrONxQnQI5Kv51hY6ArOsLIrfHdU2WXzZA
	 OWrtsjcDRW0TJID+J4Zzj4D/OQrXEMaEMOW268AdVS1PKcClHTknIUpPNR1G+B4+6r
	 UwXS2XNZtUQMUx5C8hnEoSqeafZKQ7j3T61Xc1ONicksIaRjbMtcVImSz/sJ1bUpP0
	 VaHl1R1FNk0mw==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:55 -0600
Subject: [PATCH v3 12/14] rust: drm: add DeviceType and
 UnregisteredDevice::set_type()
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
Message-Id: <20261216-amd-staging-drm-next-v3-12-d86f404866f2@kernel.org>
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

Expose enum drm_dev_type as drm::DeviceType and provide
UnregisteredDevice::set_type() wrapping drm_dev_set_type(), so Rust DRM
drivers can report their device type before registration.

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 rust/helpers/drm.c        |  7 +++++++
 rust/kernel/drm/device.rs | 28 ++++++++++++++++++++++++++++
 rust/kernel/drm/mod.rs    |  1 +
 3 files changed, 36 insertions(+)

diff --git a/rust/helpers/drm.c b/rust/helpers/drm.c
index 65f3f22b0e1d2..1767dd7c49954 100644
--- a/rust/helpers/drm.c
+++ b/rust/helpers/drm.c
@@ -1,11 +1,18 @@
 // SPDX-License-Identifier: GPL-2.0
 
+#include <drm/drm_device.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_gem_shmem_helper.h>
 #include <drm/drm_vma_manager.h>
 
 #ifdef CONFIG_DRM
 
+__rust_helper void rust_helper_drm_dev_set_type(struct drm_device *dev,
+						enum drm_dev_type type)
+{
+	drm_dev_set_type(dev, type);
+}
+
 __rust_helper void rust_helper_drm_gem_object_get(struct drm_gem_object *obj)
 {
 	drm_gem_object_get(obj);
diff --git a/rust/kernel/drm/device.rs b/rust/kernel/drm/device.rs
index 6b88ade28e242..4a368387dd1bc 100644
--- a/rust/kernel/drm/device.rs
+++ b/rust/kernel/drm/device.rs
@@ -73,6 +73,26 @@ macro_rules! drm_legacy_fields {
     }
 }
 
+/// Kind of device a [`Device`] drives.
+///
+/// Corresponds to the C `enum drm_dev_type`. Exposed to userspace through the
+/// `"dev_type"` sysfs attribute when set on an [`UnregisteredDevice`] via
+/// [`UnregisteredDevice::set_type()`].
+#[repr(u32)]
+#[derive(Copy, Clone, Debug, Default, Eq, PartialEq)]
+pub enum DeviceType {
+    /// The driver does not report the device type.
+    #[default]
+    Unknown = bindings::drm_dev_type_DRM_DEV_TYPE_UNKNOWN,
+    /// An integrated device on the host SoC, for example an APU or SoC
+    /// GPU/accelerator.
+    Integrated = bindings::drm_dev_type_DRM_DEV_TYPE_INTEGRATED,
+    /// A discrete device separate from the host SoC.
+    Discrete = bindings::drm_dev_type_DRM_DEV_TYPE_DISCRETE,
+    /// A virtual or software-emulated device.
+    Virtual = bindings::drm_dev_type_DRM_DEV_TYPE_VIRTUAL,
+}
+
 /// A trait implemented by all possible contexts a [`Device`] can be used in.
 ///
 /// A [`Device`] can be in one of the following contexts:
@@ -259,6 +279,14 @@ pub fn new(
         // won't be called during its lifetime and that the device is unregistered.
         Ok(Self(unsafe { ARef::from_raw(raw_drm) }, NotThreadSafe))
     }
+
+    /// Set the device type reported through the `"dev_type"` sysfs attribute.
+    pub fn set_type(&mut self, dev_type: DeviceType) {
+        // SAFETY: `self.as_raw()` is a valid pointer to an unregistered `struct drm_device`, and
+        // `UnregisteredDevice` is `!Send` / `!Sync` with exclusive `&mut self` access, so there
+        // is no concurrent access to `dev_type`.
+        unsafe { bindings::drm_dev_set_type(self.as_raw(), dev_type as bindings::drm_dev_type) };
+    }
 }
 
 /// A typed DRM device with a specific [`drm::Driver`] implementation and [`DeviceContext`].
diff --git a/rust/kernel/drm/mod.rs b/rust/kernel/drm/mod.rs
index fd6ed35bc35a9..fa701eb473d94 100644
--- a/rust/kernel/drm/mod.rs
+++ b/rust/kernel/drm/mod.rs
@@ -11,6 +11,7 @@
 
 pub use self::device::Device;
 pub use self::device::DeviceContext;
+pub use self::device::DeviceType;
 pub use self::device::Ioctl;
 pub use self::device::Normal;
 pub use self::device::Registered;

-- 
2.53.0

