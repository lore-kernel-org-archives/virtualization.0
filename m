Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592006;
	b=ptI0dMIE8yIao2VtpOB4YgWGWNyzK8JTPX6f0gYJSL+lw+O7T2KOeSTOzmOXN8itf28z
	 tFbx/hyn3FCRg1grH2TIXxT29AMyBKow/RIKqF8D/4KsAuS7F1FuH4FjnrBBNghK7IPeZ
	 qQPgjEjdyCg7truSsIWRNwwwLGjMW8VM9zdag4l1vQ6LM+RKO2xkFs141Elw7bj1x4Ty0
	 BW0DNUKl5NsQwvKxkC257QXbqi69qd1lK34CfTYS0Tl2x6+9SUBRVhG1Kw+5jwlhQnPRg
	 yM0LIUhIlolQpLZDDn6arrBefYR7sn7r+WEk0VocXutJ4iBZ1B6RP7UDyhe2mPG4NbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592006;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gO+TYYtp4L0mcrgCGysygSTRbkFJ5pUeJuCeE0qOfIw=;
	b=tU1e8aGUVNRlsegal7GwpplQHboN9jQTYTq1Al0fsyDLpThcctB9RupCYyvOc33WprGL
	 pI7DWygyI+9NhaLYcZ9n87+k/2HjsBPyV7r+RapvTPtrgRZWwQl7yHIMXH2FSRO2fQtDy
	 Z7ohsGVVucuo6qJw+bj1v57T4veMZqwBNBsX5tggcZT/x+3BXqCqZzKl5MB/ZBHvsgR9J
	 1aAv0NSbYc3kkKbbCdXWGZ2fJlwedcnXQ0/CyERAmzAun41NsOJ7NIIl749rtOoMUmuRY
	 O46kk0LvmDiUl6TpbFvOE49ahLjXY7VL5ENWttBEqcqHHyPeuc+DDryCaT+dpI9WFCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wv0klRDG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D408606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 00:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wv0klRDG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70B7B1F000D9;
	Wed, 30 Dec 2026 00:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798592005;
	bh=gO+TYYtp4L0mcrgCGysygSTRbkFJ5pUeJuCeE0qOfIw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wv0klRDGzqDMOmuK2K6P4sbrBDFOe11s0tvfOD8frD7Bl9CeyTBes6Z56HdRawCgk
	 Ei2NAIx/9et6PikRld6MYD21yUzaTn7Rb+GqIu/UVJOn5reQ4vLK5n+ceI0MERUzZ3
	 Cr0BWbcIGesNWGVog09rcmVqWUKN0/rmn3cnHrHz3A/gmmqfg4jSCi/KUNbWPh3O/Y
	 Nl8d+AzXve9twh0VickGOfqRtyycpE+wo90zL0aEYYzWwgptXUYqW3BFnkJ8YEMfdQ
	 UnNVMI4vgth5K1hYFIMKrfZe+Kv3xQ+o4d63HfZXOjT823fgGSNRH606GxA1owpfTI
	 2+7Sq8BykygVQ==
Message-ID: <sashiko-outbox-292213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/4] drm/virtio: release the suspended state on
 unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230004141.3556022-4-wahidzk0091@gmail.com>
References: <20261230004141.3556022-1-wahidzk0091@gmail.com>
 <20261230004141.3556022-4-wahidzk0091@gmail.com>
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
Date: Wed, 30 Dec 2026 00:53:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm: opt-in suspend_state discard helper leaves leak in other
  DRM drivers
--

commit 6e0548971dceca0f5baf541bf5ea377fbf1f267a
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: release the suspended state on unbind

This commit adds drm_mode_config_helper_discard_state() to drop the
modeset state saved in dev->mode_config.suspend_state, and calls it from
virtio_gpu_remove().

> diff --git a/drivers/gpu/drm/drm_modeset_helper.c b/drivers/gpu/drm/drm_m=
odeset_helper.c
> index cca623eb23e53..d78853668a169 100644
> --- a/drivers/gpu/drm/drm_modeset_helper.c
> +++ b/drivers/gpu/drm/drm_modeset_helper.c

[ ... ]

> @@ -262,3 +263,26 @@ int drm_mode_config_helper_resume(struct drm_device =
*dev)
>  	return ret;
>  }
>  EXPORT_SYMBOL(drm_mode_config_helper_resume);
> +
> +/**
> + * drm_mode_config_helper_discard_state - drop the state saved by suspend
> + * @dev: DRM device
> + *
> + * drm_mode_config_helper_suspend() keeps the modeset state, and with it=
 a
> + * reference on @dev, for drm_mode_config_helper_resume(). A driver whose
> + * device can go away without having been resumed calls this when the de=
vice
> + * is removed. It does nothing if there is no saved state.
> + *
> + * The caller must not run concurrently with suspend or resume.
> + */
> +void drm_mode_config_helper_discard_state(struct drm_device *dev)
> +{
> +	struct drm_atomic_commit *state =3D dev->mode_config.suspend_state;
> +
> +	if (!state)
> +		return;
> +
> +	dev->mode_config.suspend_state =3D NULL;
> +	drm_atomic_commit_put(state);
> +}
> +EXPORT_SYMBOL(drm_mode_config_helper_discard_state);

[Severity: Low]
Should dev->mode_config.suspend_state be discarded centrally in core DRM
unregistration instead of through an opt-in helper?

Over 40 other DRM drivers call drm_mode_config_helper_suspend(),
including hotpluggable USB drivers such as udl, which still leak their
drm_device if disconnected while suspended (for example,
udl_usb_disconnect() -> drm_dev_unplug()).

Once drm_dev_unregister() or drm_modeset_unregister_all() runs, the
device is being torn down and cannot resume, so clearing suspend_state
there would fix all drivers at once without a new exported symbol.

If drm_mode_config_helper_discard_state() is kept as a standalone helper,
it lacks the if (!dev) check present in drm_mode_config_helper_suspend()
and drm_mode_config_helper_resume().

The @suspend_state kernel-doc in include/drm/drm_mode_config.h also still
says it is cleared only by drm_mode_config_helper_resume().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230004141.3556=
022-1-wahidzk0091@gmail.com?part=3D3
