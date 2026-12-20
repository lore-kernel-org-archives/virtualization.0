Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787775;
	b=4fWuRgI/Wd/qnJ0LUqVMbi29QD9XQF7jR5SGrVB2V+Up1lwgmFlKpJIf5zS9rNltLkVw
	 KpzAJJg3YjROxWrKN787wA9v//8cpY/hW/+Sq/RPKHvp0Q7gsdHPt6M6kL3572xpkgwXD
	 TlDn6lkZfTjpYdjL7HgoLd+Sez0vVS85uLILloGe099JvgzZ9iGlxrtI94QNYzA9SBWIm
	 omed40uJxosAJnPUxGIX9hH5gwMVP4SSzfFQ1ij35YSJ9VdDdjEAm+LYqOneMr9CNA9xY
	 zrdAtO2NPsFqXQXER9w2VoePpAnzheq5Lw/eLFDbnHSmTFDy57+6UK2JeTC41sbh7uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787775;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u83CytTNE+VpkYEp+fePLdQl5JZaiFwr/2zMIeGYTmo=;
	b=xLS85df6intCe85PgypsPgmJ7X1x55SRky37DVSvUJkMLjcxxuuuH02qDxc1/8zcMqgs
	 pqE8KBJXLR/0tPKC8LUeUPiFJkA4g9gl48dZf6Htk/hHGFIqnMKuSU3e4E3f7gTr1We95
	 nOdUtMRualAe8C/QwV473ceGpl9V6AjeqH/T90aCgeaGm/5DALa+3H+pec9rrsmp0zUmA
	 yHS1ZnLN3rp97N5yAOmZUsHti0SGtcLMrutk8P+P1xdp3Az79MihRm+8TWAtNi2Fh+qqb
	 X/q6o7Kbgsrh0IaHFTywmAw6jc0pQdzHJ0pwFhrSoiBGfMqlNQfp4lA0woDrikD+jBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goJt83hN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E7B606A31A;
	Sun, 20 Dec 2026 17:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goJt83hN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48BF91F000D9;
	Sun, 20 Dec 2026 17:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787775;
	bh=u83CytTNE+VpkYEp+fePLdQl5JZaiFwr/2zMIeGYTmo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=goJt83hNrVdL5pCy/4ZDPbcF/s7LTqhX+kLEr1k9mhdwnLrh35BJOFzQrYuBow5fk
	 TIbzDRRpS8yGN7qzCLZyaHNrfHOKm13yIqO0Swp3JnZ6DeHrOgOY41TuefJoProqMB
	 UWgRLnZzmYuPQ5L+T36yDal7yr+2JbueoA30m/40TRlHTu8BhbQaqSLXZ03/+aq21M
	 lgVKDK5tiEQY5HZ0XI01w1g2fn/cng34Z3a6DdUfbqOdhws2QLy4R91cFtkYaA5YzD
	 32Aw7D+jnHHLCx8aQScRuUXyNhvS/sULSbXizT9l+h/O/qcjPMh6G+bSEC/lKZP2ce
	 GcZvA26TfzQUQ==
Message-ID: <sashiko-outbox-280563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/14] drm/xe: report the device type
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
In-Reply-To: <20261220-amd-staging-drm-next-v4-4-969a3be6e3e1@kernel.org>
References: <20261220-amd-staging-drm-next-v4-0-969a3be6e3e1@kernel.org>
 <20261220-amd-staging-drm-next-v4-4-969a3be6e3e1@kernel.org>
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
Date: Sun, 20 Dec 2026 17:29:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: xe_device_probe() does not report SR-IOV VFs as
  virtual
--

commit 5503ae6ae965d071c5e0785d6aa73355d6a15ca3
Author: Mario Limonciello <superm1@kernel.org>

drm/xe: report the device type

This commit sets the DRM device type in xe_device_probe() based on IS_DGFX()
so that the dev_type sysfs attribute reports discrete or integrated.

> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_devic=
e.c
> index 7e6027f49a4ca..a4361d6e84bc4 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -1049,6 +1049,9 @@ int xe_device_probe(struct xe_device *xe)
>  	if (err)
>  		return err;
> =20
> +	drm_dev_set_type(&xe->drm, IS_DGFX(xe) ?
> +			 DRM_DEV_TYPE_DISCRETE : DRM_DEV_TYPE_INTEGRATED);

[Severity: Medium]
Should this check IS_SRIOV_VF(xe) first and report DRM_DEV_TYPE_VIRTUAL for
SR-IOV Virtual Functions?

xe_sriov_probe_early() already ran in xe_device_probe_early(), while
xe->info.is_dgfx remains set from the underlying platform.  As a result, an
SR-IOV VF in a guest VM reports integrated or discrete in dev_type instead
of virtual, causing userspace to misclassify it as a physical GPU.

For comparison, commit "drm/i915: report the device type" checks
intel_vgpu_active() before IS_DGFX() to report DRM_DEV_TYPE_VIRTUAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-amd-stagin=
g-drm-next-v4-0-969a3be6e3e1@kernel.org?part=3D4
