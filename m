Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487272;
	b=IRl7qleyc4zKGkF1i+Yz5+DykC9xr2V08Gy/xWrGlupqv9nQ/xns+yYObVG+9cvtQlMG
	 jVBG2XnBftpdL+RtldJYREhZq/PwHD6KgN4w7I0eIdXiB6wZBs+/YR3oRmLL80Nx2vgy7
	 UsorwXKS51ojrZm700dsGFa4mqSrsPQVYoraOP/AToG7XDFNBEcC3hwu1ysA+OSa2Kznz
	 e361vQhfhPQNTaGp7MwVzUEsFTlIVHdNe2yPEAtjD6BaKsu2Fh3DAxe0YhE8xA8j0exNR
	 2zREx+u6rzmmD9qScaQ3dPsNo4h3lFoC/z36DQIQ3cDLJAlNoXW1eS45dh/+/Yo23QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487272;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kCE/BVDThQxkl0exSt16ztWYHa/oePoWzQ3xX6gwc+s=;
	b=yNbwRKzNIKcoP5xK3STo+uI+5XnUBT+ntYxjuO/gQcWbZBL85rM9TQ+2w3nG/Gj1KhWh
	 SnyWSI5LD9infwt7crqPhytaJv13nxWk8yTHwHWuv9yo3tbQVZ02mp/ZyhyQLyXRICBVQ
	 Pov2K+x1yYUozslNKBWpsi38eEje/trpmQef//osM0DLmdX/5fPe6f+rh7mq2ISUQ5BUn
	 MQ/N4akQ9Cbcn/72Ta+6AHg7seHu72i3fOTI+/dUAK4PatJ9np8twKZmLx0KYdIbNyof4
	 i/0Vh8Z02Nxr/JD/zxN91iUnB3hMFeWdznVdDLhp4QRBHk71kJ9eVNIm0Z0o8hBg+2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muuGBojn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D1C606A31D;
	Thu, 17 Dec 2026 06:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muuGBojn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B00F41F00936;
	Thu, 17 Dec 2026 06:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797487271;
	bh=kCE/BVDThQxkl0exSt16ztWYHa/oePoWzQ3xX6gwc+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=muuGBojn/0zlskKli45wgpjqX0v3Ygi3REi5lOwe1Kks6sQ+q3zsU47ioj2Ck3/kL
	 Sr2NMeNCoTbXaOZueBs0g3zbx/upQO4IxMdixpw4SMtHfFl4vadQpTTE/PGSYZuyY7
	 tf50bf3AvB+/ryfE3dgt/RJNqr1xlf/UY1ptPJ8LG0oR8nt0nQdVG6XxtjcRqrKeuL
	 kQ+lcUkNQ2BvZTA5aiJtl80yuop58fZKY3+sGA6ZojaVhEx8v8YKDNGXN2Kg9NCCj8
	 zSvudIAuJBBgFJhEP2X/Cl53EmCpD/GSPcdDEYtha4iVjzgeO4ZRnh3yxhg2dYSPVl
	 R+52m9RnfdLdQ==
Message-ID: <sashiko-outbox-274584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/14] drm/i915: report the device type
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
In-Reply-To: <20261216-amd-staging-drm-next-v3-3-d86f404866f2@kernel.org>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
 <20261216-amd-staging-drm-next-v3-3-d86f404866f2@kernel.org>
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
Date: Thu, 17 Dec 2026 06:01:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915: i915_driver_register() ignores intel_vgpu_active()
  for dev_type
--

commit e23db97cdf5985fc9c45fd2a3bbf271f5fd86d1a
Author: Mario Limonciello <superm1@kernel.org>

drm/i915: report the device type

This commit sets the DRM device type in i915_driver_register() using
IS_DGFX() so that the dev_type sysfs attribute reports discrete or
integrated.

> diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i9=
15_driver.c
> index aeb7b24c81c8b..1fffa04b3d3f0 100644
> --- a/drivers/gpu/drm/i915/i915_driver.c
> +++ b/drivers/gpu/drm/i915/i915_driver.c
> @@ -613,6 +613,9 @@ static int i915_driver_register(struct drm_i915_priva=
te *dev_priv)
> =20
>  	intel_vgpu_register(dev_priv);
> =20
> +	drm_dev_set_type(&dev_priv->drm, IS_DGFX(dev_priv) ?
> +			 DRM_DEV_TYPE_DISCRETE : DRM_DEV_TYPE_INTEGRATED);

[Severity: Medium]
Should this check intel_vgpu_active(dev_priv) and report
DRM_DEV_TYPE_VIRTUAL for Intel GVT-g guest vGPUs?

intel_vgpu_detect() already runs during i915_driver_probe(), and GVT-g
presents the PCI ID of the underlying integrated GPU so IS_DGFX() is
false.  Without checking intel_vgpu_active(), the dev_type sysfs
attribute reports integrated instead of virtual inside a GVT-g guest VM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-amd-stagin=
g-drm-next-v3-0-d86f404866f2@kernel.org?part=3D3
