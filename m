Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438544;
	b=jwEfFu6p2TIupo8MHE/egCSr/MigBcXculNolkLoBw6SUof+V/SBRYcJLF+LMAtgILwo
	 ooezVCzOJZKnzzSvVDPEhRoBMCTFHfnLwEAc6X21q0ldlRI2Hkg1XSp3SgJnMJsR8JuWm
	 dRqGcBxHDrXcWdY+qZSL4e42tHJ0lNOtEvnvsDSsyWlzO6pGeqIlG3CatukDYn604lBPY
	 BIdwwa9wTlE7H7DkE81Waw4DqUCzidpScaYoJveX8GPqe6pusQfYZcykRU4ZCJndumLjf
	 L2GU7moswdoDSLBMTXq1irrdIXK8U0pgTEL+IiZ9RJllTJ0mqgxL9DUSEJBYj43hAkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438544;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aPbX6hHLQDL8L3FqfCuIAA7R4tRbanokga3Nu2sBFEE=;
	b=AwboJcOUTn4V2B5aOcOySUY1picidd3GtMBdnTq0yV2FvN5l1WbK49IyrTnJGMaO0Gdq
	 lbIRpdwVMcDQPHvN9Je3wrNf0G4gqwAGqcjbCjByLyM6JSfxlUO9EW44dTGaOy8MMcbLc
	 kJ9NUTxZBk4Re44W5+ltDFWzlRlM0lf8tTT/DJM4WcjoXISwORYsFb/YyWUWHf1kQKJFl
	 eyiph/+OZ5LFsa80RZ1tgDfarOHCFHx1Hya9zCpx2Hz2GsoUwQz8VgzonLJwgE62DPuxn
	 M8B6hKmjf+uFM5vD4q21Sg2ojr470ZQOE8j9OImCTjPTBDbPj0mGxMbKs2j2Bv7Ki3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cj1ZJdYA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32F1606A31D
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cj1ZJdYA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7EA1F00936;
	Wed, 16 Dec 2026 16:29:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438544;
	bh=aPbX6hHLQDL8L3FqfCuIAA7R4tRbanokga3Nu2sBFEE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cj1ZJdYA37FiNORzrEXTybceGtqsd3fIYS4X72oorUbSI6AjwQxVxoFT/KQLKpc93
	 eYFGBlDnm7L0mzww6kbPzQ1xT08hj1ygsRVi79rVnFpBEWQtL9ZIPUrlXPy5AXX3SU
	 nopKL55s8yaKtAAvll6MsC1SZt0vIOyxQNIPPrHdP2iC2Mt40PeTtDbADo7bhB9CEn
	 y06veG4G16cg2goiMI3whRWZtvdwXeSA+b31+yo7qADzxRZXakGgJE0E5Jsg1IymsE
	 IIQx8tDgmwQmP3rn7slHfUMoF/zqLcqZX5Y3Ghqh7rpcVW9zAy6/pD/BIeSFdeeSMw
	 KJNnmWU8D8IQA==
Message-ID: <sashiko-outbox-273475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/8] drm/bochs: Use framebuffer damage iterator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Zimmermann" <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261216160334.63561-6-tzimmermann@suse.de>
References: <20261216160334.63561-1-tzimmermann@suse.de>
 <20261216160334.63561-6-tzimmermann@suse.de>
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
Date: Wed, 16 Dec 2026 16:29:04 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] drm/bochs: out-of-bounds VRAM write when framebuffer
  exceeds bochs->fb_size
- [Medium] drm/bochs: stale VRAM on non-modeset pitch, format, or fb
  changes with damage
- [Medium] drm/bochs: panning claim contradicted by missing src pan and
  UAPI clip rules
- [Medium] drm/bochs: fb damage iterator amplifies WC BAR copies on
  oversized or hidden fb
--

commit f2ac1451c98c0585e16c10e53f5f52fcd1d4c78e
Author: Thomas Zimmermann <tzimmermann@suse.de>

drm/bochs: Use framebuffer damage iterator

This patch switches bochs_primary_plane_helper_atomic_update() from the
plane damage iterator to the framebuffer damage iterator so that all
framebuffer damage areas are copied into video memory without clipping to
the plane geometry.

> The plane damage iterator therefore reports the entire plane as damaged
> when the plane changes its source area. This triggers an update of the
> video memory, but breaks fast hardware panning.
>
> Framebuffer damage iterators solve this by ignoring plane state. The
> driver now transfers all framebuffer damage areas in atomic_update.

[Severity: Medium]
Can bochs actually perform fast hardware panning with this change?

bochs_primary_plane_helper_atomic_update() never passes plane_state->src
offsets to bochs_hw_setbase(); it passes plane_state->crtc_x and crtc_y,
which are always 0 because bochs_primary_plane_helper_atomic_check() sets
can_position to false.

Even if panning were wired to plane_state->src, userspace cannot submit an
empty FB_DAMAGE_CLIPS blob: __drm_atomic_helper_plane_duplicate_state()
resets it to NULL, drm_property_create_blob() rejects zero-length blobs,
and drm_atomic_plane_check() rejects zero-area rectangles.

A panning commit without pixel changes therefore leaves fb_damage_clips
NULL, causing drm_atomic_helper_fb_damage_iter_init() to upload the entire
framebuffer anyway.

> diff --git a/drivers/gpu/drm/tiny/bochs.c b/drivers/gpu/drm/tiny/bochs.c
> index c24adbcb77a32..4b73eb14277c5 100644
> --- a/drivers/gpu/drm/tiny/bochs.c
> +++ b/drivers/gpu/drm/tiny/bochs.c
> @@ -448,17 +448,16 @@ static void bochs_primary_plane_helper_atomic_updat=
e(struct drm_plane *plane,
>  	struct drm_device *dev =3D plane->dev;
>  	struct bochs_device *bochs =3D to_bochs_device(dev);
>  	struct drm_plane_state *plane_state =3D plane->state;
> -	struct drm_plane_state *old_plane_state =3D drm_atomic_get_old_plane_st=
ate(state, plane);
>  	struct drm_shadow_plane_state *shadow_plane_state =3D to_drm_shadow_pla=
ne_state(plane_state);
>  	struct drm_framebuffer *fb =3D plane_state->fb;
> -	struct drm_atomic_helper_damage_iter iter;
> +	struct drm_atomic_helper_fb_damage_iter iter;
>  	struct drm_rect damage;
> =20
>  	if (!fb || !bochs->stride)
>  		return;
> =20
> -	drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
> -	drm_atomic_for_each_plane_damage(&iter, &damage) {
> +	drm_atomic_helper_fb_damage_iter_init(&iter, plane_state);
> +	drm_atomic_for_each_fb_damage(&iter, &damage) {
>  		struct iosys_map dst =3D IOSYS_MAP_INIT_VADDR_IOMEM(bochs->fb_map);
> =20
>  		iosys_map_incr(&dst, drm_fb_clip_offset(fb->pitches[0], fb->format, &d=
amage));

[Severity: Critical]
Can this overflow bochs->fb_map when the attached framebuffer is larger
than bochs->fb_size?

bochs_kms_init() allows SHMEM framebuffers up to 8192x8192, while
bochs_mode_config_mode_valid() only checks CRTC mode dimensions against
bochs->fb_size and bochs_primary_plane_helper_atomic_check() never checks
the framebuffer size.

Because drm_atomic_helper_fb_damage_iter_next() now yields unclipped
rectangles up to (0, 0, fb->width, fb->height), an oversized framebuffer
(or a large FB_DAMAGE_CLIPS y offset) writes past the devm_ioremap_wc()
mapping via memcpy_toio().

This triggers a kernel page fault on the guard page or corrupts adjacent
ioremap/vmalloc memory from a local DRM master without CAP_SYS_ADMIN.
Should bochs_primary_plane_helper_atomic_check() reject framebuffers whose
size exceeds bochs->fb_size?

[Severity: Medium]
Does dropping old_plane_state leave stale data in bochs->fb_map on
non-modeset commits that supply FB_DAMAGE_CLIPS?

drm_atomic_helper_check_plane_damage() only clears fb_damage_clips when a
modeset is needed, and drm_atomic_helper_damage_iter_init() previously
forced a full update whenever plane_state->src changed.

With drm_atomic_helper_fb_damage_iter_init(), a non-modeset commit changing
plane_state->src along with pitch, format, or framebuffer size only copies
the partial clips before bochs_hw_setbase() and bochs_hw_setformat() update
global stride and endianness, corrupting the rest of bochs->fb_map.

[Severity: Medium]
Will switching to drm_atomic_helper_fb_damage_iter_init() increase copy
overhead into write-combined VRAM for oversized or invisible planes?

Unlike drm_atomic_helper_damage_iter_init(), the framebuffer damage
iterator omits the plane_state->visible check and does not clip to
plane_state->src.

Because fb_damage_clips is cleared to NULL on every commit, page flips
without FB_DAMAGE_CLIPS on an oversized framebuffer now copy the full
fb->width x fb->height buffer over the PCI BAR instead of plane_state->src.

Off-screen damage clips and invisible plane updates allowed by
bochs_primary_plane_helper_atomic_check() also copy into write-combined
VRAM instead of being skipped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216160334.6356=
1-1-tzimmermann@suse.de?part=3D5
