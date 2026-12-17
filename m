Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487412;
	b=vjp6Ll2WOZWWiGNjWm59rwL8Y+MfIMbeMV66X7fq8lZhVKhoQmojkjlv2YfR4b3lTEhD
	 mH6lRiRpGGFPMIfWNYOeJ2RVbG0HANuF3BYxdI3+dDtrht6N6U2onlyTFh8XkAgyI5Ilc
	 B2vdEQivR68pBlHx2TE9xNll/GmlgGDZM19alX77WWLV1pM25mYZDoWY10Of/eY/MH/Dj
	 PwUyu0RPOeKO/EHrQ+FngtnsUpClVZwMFeQNhcegS+tbwItJdjRtVHKWxsfjcW5pqeliV
	 junX5biDzvRrV2Yq1/r+zA3HB0KmGtZIVmU2bvptCT0JfShvvwvuREqv6gVU7mXwmew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487412;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kWrOYa/8ZG8JfaYW+EVuWZvCmdbzkmqThVtdMLHUxNI=;
	b=D/wpeyJfnfYYilAdxGoK4P/e+kGVFlwmFN2tkYXe17BaDdGskySjjeyI/RICpgV4choL
	 yIvvnyRG+//5kAGEdleDdku/AQv9q4/3SQ/Dr+yLeaN5RVZLYHfYbWt7dIUXqX7Kmf7HQ
	 wdaSRZ8H+05j3uC9+QTYZpKXwNyKdbp0RNielIp0QA2NyevG2KKOV8Jlv9cupFHoJe0GT
	 HOiP8RF7oazUaoBrU86eWpC2fIQBGqRSRcDFY6lab5iXeNss1h3JgMX+JSFRBN4rF+z+g
	 uEO793s4WOQmEiF+Bvu08f/BiXVVA6zfvJHRSyftRKh1oHEovS8v3Fc70iaeJI7JMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsRfpQGb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2384606A31D;
	Thu, 17 Dec 2026 06:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsRfpQGb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E98C1F00936;
	Thu, 17 Dec 2026 06:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797487411;
	bh=kWrOYa/8ZG8JfaYW+EVuWZvCmdbzkmqThVtdMLHUxNI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EsRfpQGbeIY60BMk2y2uGirOIh5LgnC2QbKuNmwk3xk1+VvYVeZndBwnViYKIjWml
	 JDl+LiNUd0o1DJoKKoq96HCsQ3fQV/LMb9oa+tjgg5E4OcPd0hy1ojnENTxA+e2Uog
	 zaNRH8vD1tzUMeg6kaTvxe5Re8PEuiYhZqTJxPcx+mxjAB70lfZ6fMbCeFNMINiWYP
	 Jb2zOGiKhMyrA+E5v63p9U4Qfd/cGiKTAT07WkujDYh7OjyNQ6+B/rm14NegMLTT0r
	 uFRczPUKmSo2wMEC2cK851QXXEVflE6xkbPtkI62WpQGHeJ8QVQ59A5mLDhp23AlxT
	 z1CNepmLxWXbw==
Message-ID: <sashiko-outbox-274592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/14] rust: drm: add DeviceType and
 UnregisteredDevice::set_type()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mario Limonciello" <superm1@kernel.org>, "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Alex
 Deucher" <alexander.deucher@amd.com>, =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jani
 Nikula" <jani.nikula@linux.intel.com>, "Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, "Rodrigo
 Vivi" <rodrigo.vivi@intel.com>, "Tvrtko Ursulin" <tursulin@ursulin.net>, "Matthew
 Brost" <matthew.brost@intel.com>, =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>, "Lyude
 Paul" <lyude@redhat.com>, "Danilo Krummrich" <dakr@kernel.org>, "Zack Rusin" <zack.rusin@broadcom.com>, "Broadcom
 internal kernel review list" <bcm-kernel-feedback-list@broadcom.com>, "David
 Airlie" <airlied@redhat.com>, "Gerd Hoffmann" <kraxel@redhat.com>, "Dmitry
 Osipenko" <dmitry.osipenko@collabora.com>, "Gurchetan Singh" <gurchetansingh@chromium.org>, "Chia-I
 Wu" <olvaffe@gmail.com>, "Louis Chauvet" <louis.chauvet@bootlin.com>, "Haneen
 Mohammed" <hamohammed.sa@gmail.com>, "Melissa Wen" <melissa.srw@gmail.com>, "Oarora
 Etimis" <oaroraetimis@gmail.com>, "Min Ma" <mamin506@gmail.com>, "Lizhi Hou" <lizhi.hou@amd.com>, "Oded
 Gabbay" <ogabbay@kernel.org>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>, =?utf-8?b?Qmo=?=
 =?utf-8?b?w7ZybiBSb3kgQmFyb24=?= <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>
Cc: "Lijo Lazar" <lijo.lazar@amd.com>, "Ian Forbes" <ian.forbes@broadcom.com>, dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, virtualization@lists.linux.dev, nova-gpu@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261216-amd-staging-drm-next-v3-12-d86f404866f2@kernel.org>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
 <20261216-amd-staging-drm-next-v3-12-d86f404866f2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:03:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: drm: missing #[inline] on UnregisteredDevice::set_type()
--

commit a078cec601a86a728c1f426371515de1bb301ccc
Author: Mario Limonciello <superm1@kernel.org>

rust: drm: add DeviceType and UnregisteredDevice::set_type()

This commit exposes enum drm_dev_type as drm::DeviceType and adds
UnregisteredDevice::set_type() wrapping drm_dev_set_type() so Rust DRM
drivers can set their device type before registration.

> diff --git a/rust/kernel/drm/device.rs b/rust/kernel/drm/device.rs
> index 6b88ade28e242..4a368387dd1bc 100644
> --- a/rust/kernel/drm/device.rs
> +++ b/rust/kernel/drm/device.rs

[ ... ]

> @@ -259,6 +279,14 @@ pub fn new(
>          // won't be called during its lifetime and that the device is un=
registered.
>          Ok(Self(unsafe { ARef::from_raw(raw_drm) }, NotThreadSafe))
>      }
> +
> +    /// Set the device type reported through the `"dev_type"` sysfs attr=
ibute.
> +    pub fn set_type(&mut self, dev_type: DeviceType) {
> +        // SAFETY: `self.as_raw()` is a valid pointer to an unregistered=
 `struct drm_device`, and
> +        // `UnregisteredDevice` is `!Send` / `!Sync` with exclusive `&mu=
t self` access, so there
> +        // is no concurrent access to `dev_type`.
> +        unsafe { bindings::drm_dev_set_type(self.as_raw(), dev_type as b=
indings::drm_dev_type) };
> +    }

[Severity: Low]
Should UnregisteredDevice::set_type() be marked #[inline]?

In kernel crate abstractions, small methods that forward directly to a C
binding call are expected to carry #[inline] so cross-crate callers in DRM
drivers can inline the call instead of going through a function call to a
one-line assignment in drm_dev_set_type().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-amd-stagin=
g-drm-next-v3-0-d86f404866f2@kernel.org?part=3D12
