Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438626;
	b=B3CAzbb1x0sHzqaO5ODqYlDUH2mldSTJqAY5C4SPp2KIA3hMvg4WlGM6W4k47/TAkOzO
	 QOC54niaqvWaEPFJC/KPEvnaL/ubHvIz2vervBzPSLWJxijM8VFCsP8bZbNi5ugQGoP5X
	 Y/lbwjdOliZYMC9vFL6XWdvzsktPJSIOl7zPe5BElDa6+DAS8SZa/eBrzBhfx6TgzgiQj
	 rroTmOEQzWtYuNM8GobHmui+2gmvsxnQdMwl+tC5Ut7M+AAKqhzJ/mW61tl0TGNCDUTFQ
	 tJtdcT2FjyFSo2Zm6OqpYC1Ip9Ky97M5v/NEYdYjdccBjKBPtN00oyqWkfgYK7bvgoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R6uWqrI9nrUSLIOBDqxT13GlzFUdlwakizuPU6mS5wc=;
	b=0XLhx3ZCacWJIDAnb5Jw5oU+L6mgKCW9d3EdocUyELQheku0eKgAZV73SOrcGEmBLu6w
	 IuW7deZqPg/alwVlptjyK2qspYSwRUXIeW266VfL8dfNqRQ2mVRUk5Ogt0dqmfx8r3NPl
	 qOSe7bhG47CDmklTZLwcaN5vVu2qQX4lDDBE94ZRI/FWcUfaZtoECD3eeu3I8cfwWZ2NY
	 bV8bcFmMQ+Hil8aZb8dJph7dBt54tMEx1VEIpy1xR4Nx0Da9ul/uhwDXcfuSBBQuetmmI
	 xc0d69pxylHeXKqyDTkIy6mZZ+oP/1+XaWxjpqjJqJiB9+Ur+xHticrxxiKyZCaV5dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoDcvPxF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64229606A320
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoDcvPxF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1E021F01562;
	Wed, 16 Dec 2026 16:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438626;
	bh=R6uWqrI9nrUSLIOBDqxT13GlzFUdlwakizuPU6mS5wc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VoDcvPxFSg/tGtsyADcUm+AW38T1JIp/6ed5nKAVm4pQTd9DjwZas2Uy4V7APiR0g
	 kXAjjWz6A2Vo2frXvJ3RPjQnw80aTVX+4FC11lt+6HUgywQ43wy8xyfOSGAutGAJ1A
	 6sX2WSeMaY5CtliHdCd+bm8rr7wAcuotRSpO6JsJ0WaDo5skpiQW6/BNMoucSev8LL
	 k0sVifsWxX4YEf7KuF8H3G0WCYmZMbxkZpMYMIME5w1OFC0spDwP+BJZtdeDZ7SPt2
	 7RYXkHcnKom+2A5oo82lso6pFanTJnbQ9zfENNh4M0eUOLdPm/J0flyHn5qLBj5cLH
	 WaTvq4SwdRDkQ==
Message-ID: <sashiko-outbox-273478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/8] drm/cirrus-qemu: Use framebuffer damage iterator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Zimmermann" <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261216160334.63561-7-tzimmermann@suse.de>
References: <20261216160334.63561-1-tzimmermann@suse.de>
 <20261216160334.63561-7-tzimmermann@suse.de>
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
Date: Wed, 16 Dec 2026 16:30:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] drm/cirrus-qemu: out-of-bounds VRAM write for invisible
  planes
- [Medium] drm/cirrus-qemu: uncached MMIO copy amplification without
  hardware panning
--

commit 6bd3c0588c1077d3e544efc798421cea9ced9d18
Author: Thomas Zimmermann <tzimmermann@suse.de>

drm/cirrus-qemu: Use framebuffer damage iterator

This commit switches cirrus_primary_plane_helper_atomic_update() from the
plane damage iterator to the framebuffer damage iterator so that all
framebuffer damage areas are copied to video memory regardless of plane
state.

> diff --git a/drivers/gpu/drm/tiny/cirrus-qemu.c b/drivers/gpu/drm/tiny/ci=
rrus-qemu.c
> index 98664f573ff8a..fe4fa3308f8e7 100644
> --- a/drivers/gpu/drm/tiny/cirrus-qemu.c
> +++ b/drivers/gpu/drm/tiny/cirrus-qemu.c

[ ... ]

> @@ -350,8 +350,8 @@ static void cirrus_primary_plane_helper_atomic_update=
(struct drm_plane *plane,
>  	if (!old_fb || old_fb->pitches[0] !=3D fb->pitches[0])
>  		cirrus_pitch_set(cirrus, fb->pitches[0]);
> =20
> -	drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
> -	drm_atomic_for_each_plane_damage(&iter, &damage) {
> +	drm_atomic_helper_fb_damage_iter_init(&iter, plane_state);
> +	drm_atomic_for_each_fb_damage(&iter, &damage) {
>  		unsigned int offset =3D drm_fb_clip_offset(fb->pitches[0], fb->format,=
 &damage);
>  		struct iosys_map dst =3D IOSYS_MAP_INIT_OFFSET(&vaddr, offset);

[Severity: Critical]
Can this write out of bounds past cirrus->vram when the plane is not
visible?

With offscreen coordinates on an enabled CRTC,
drm_atomic_helper_check_plane_state() sets visible to false and
cirrus_primary_plane_helper_atomic_check() returns 0 before checking
CIRRUS_MAX_PITCH or CIRRUS_VRAM_SIZE.

drm_atomic_helper_commit_planes() still invokes atomic_update() whenever
crtc is non-NULL.  Unlike drm_atomic_helper_damage_iter_init(), the new
iterator ignores visible, so a local DRM master user can submit an
oversized framebuffer and write past the devm_ioremap() BAR0 mapping.

That causes a page fault on guard pages or corrupts adjacent vmalloc
memory.  Returning early on !plane_state->visible in atomic_update() (or
validating framebuffer size before the visibility check) would avoid this.

[Severity: Medium]
Does this regress update performance by copying unclipped framebuffer areas
into uncached cirrus->vram without any panning benefit?

Because drm_atomic_helper_fb_damage_iter_init() ignores plane_state->src,
every atomic update without FB_DAMAGE_CLIPS now copies the full framebuffer
(up to 4 MB) via memcpy_toio() into the devm_ioremap() mapping instead of
only the visible viewport.

Although the commit message cites fast hardware panning, cirrus-qemu never
reads plane_state->src and cirrus_pitch_set() hardcodes
cirrus_set_start_address(cirrus, 0), so those extra offscreen copies are
never scanned out.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216160334.6356=
1-1-tzimmermann@suse.de?part=3D6
