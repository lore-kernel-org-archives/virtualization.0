Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581962;
	b=PD53m33GOpQQ1uYi0yN/Y+f3Rn5oBgUw5ITuKFiUT0NSmHtsmvgueDkF62wyh4Mi7UPP
	 COektas34FYr/shb2x3McK03sWwRq5H/MVhUgQCZzGRQ6XPwGn6/tW2Aucg81ns9te5Qj
	 m5hJmJAS4/IsZO8swgInFYMLQLIv7oaD+fdPPdWvCxIVghlIDt7TwWkV5Sg+WH7zzs+Jn
	 2Tza4KgbzmWmDi2QWRXR7D8a5IiXG/9FLRtLl2d+kO1rs6b9DD1YLZ4gylEhj1v/HBAKj
	 I05C21avorwp5xAFNuYTYEGrHDx1p+mHhYG78skUnCakr5eCQsOGsRaKpjo/35Qm9yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581962;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qrJ0Gg2VhUMRj8L8mZch1Ck2dbufNYTI3uK/7GXLN8c=;
	b=tXda9bFVg886bkgBgzDneY/X+ukNQdTridGDe7R2Zxduum7QX15RFQVLyyflePnnMHgh
	 EO8PRphWbcvWocXopYQpIRcbuiP/sVp+4MxxRzM68Oz6By7P9U4fQbsVi/vWCMRpKFsqf
	 QRkJTdoKFQ/Y1s06BkYnUqVDqfANHOSosc3Ti3yP1sqogLp6Hy3/+fJ5Apwx+cXI/Md24
	 5RbjsNzJOFHWLrRIdlDLGhuNpd/OPgtP49yIUzukYuKE/CAGvnHai41grlUVnpoAvtNsM
	 kOymeSpZ7XQvGJLyGSto43hO8J1i6ri2POOJ6OQ95ZTcNGC9hZTgwpz8V2PFM184+QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k/ePBxGz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779AF606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k/ePBxGz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB5AE1F000DA;
	Tue, 29 Dec 2026 22:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798581962;
	bh=qrJ0Gg2VhUMRj8L8mZch1Ck2dbufNYTI3uK/7GXLN8c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k/ePBxGzb5lokXxfSUABZqmiPLPsV0QgRzmPNtNHtVrbaAiP3zdzj2HDuoEjZG8K1
	 8tFTFNfZKUGxSVLw5Hvz0Qm372RBxcppmJtYTPFcbt0GK4AjBeZSFXv9YCzP/bQoSQ
	 EZIEYYRbf7yhrccYgoOyp+EKwjmg2GN9kLBSZpqBqpBYkpE5wnPRvzE1Q+SAdxgvdw
	 /ncN5avTDrSyX8StoQGwOcc84161eNZclz6TTSaj7fmAr/B9av5384EI/qNDDSx0LI
	 1OVj1Z/wN9q9MTo2tsyyv5LUfUJKNdgF0nCOdezWj0Hh56rGMibVieoYTkWtVP6uXN
	 oFBobAWlKxnVw==
Message-ID: <sashiko-outbox-292120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/4] drm: release the suspended state when the device
 is unregistered
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229215320.3412961-4-wahidzk0091@gmail.com>
References: <20261229215320.3412961-1-wahidzk0091@gmail.com>
 <20261229215320.3412961-4-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 22:06:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm: spurious WARN_ON in drm_mode_config_helper_resume()
  after unregister
- [Medium] drm: -EINVAL in drm_mode_config_helper_resume() breaks
  post-unplug resume
- [Medium] drm: unmarked suspend_state store races with
  drm_modeset_unregister_all()
--

commit 741f8b62db3c32f970501b597ff495574c1db881
Author: Wahid Khan <wahidzk0091@gmail.com>

drm: release the suspended state when the device is unregistered

This commit releases dev->mode_config.suspend_state in
drm_modeset_unregister_all() using xchg(), and updates
drm_mode_config_helper_resume() to also take suspend_state with xchg()
while suppressing the missing-state warning when the device is unplugged.

> diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode=
_config.c
> index 0d814424c6987..ec786ff6a9b02 100644
> --- a/drivers/gpu/drm/drm_mode_config.c
> +++ b/drivers/gpu/drm/drm_mode_config.c
> @@ -72,10 +72,20 @@ int drm_modeset_register_all(struct drm_device *dev)
> =20
>  void drm_modeset_unregister_all(struct drm_device *dev)
>  {
> +	struct drm_atomic_commit *state;
> +
>  	drm_connector_unregister_all(dev);
>  	drm_encoder_unregister_all(dev);
>  	drm_crtc_unregister_all(dev);
>  	drm_plane_unregister_all(dev);
> +
> +	/*
> +	 * A device which goes away while suspended is not resumed, and the
> +	 * saved state holds a reference on it.
> +	 */
> +	state =3D xchg(&dev->mode_config.suspend_state, NULL);
> +	if (state)
> +		drm_atomic_commit_put(state);
>  }

[Severity: Medium]
Can the plain store to dev->mode_config.suspend_state in
drm_mode_config_helper_suspend() race with this xchg()?

amdgpu_pci_remove() calls drm_dev_unplug() before stopping runtime
suspend, so amdgpu_pmops_runtime_suspend() can run concurrently with
drm_modeset_unregister_all():

CPU0                                  CPU1
amdgpu_pmops_runtime_suspend()        amdgpu_pci_remove()
  drm_mode_config_helper_suspend()      drm_dev_unplug()
    drm_atomic_helper_suspend()           drm_modeset_unregister_all()
                                            xchg(&...suspend_state, NULL)
    suspend_state =3D state;  <-- data race / leaked state

The unmarked assignment racing with xchg() is a data race without release
ordering for the new state.  If xchg() runs first and sees NULL, the store
afterwards leaves suspend_state populated and permanently leaks the
drm_atomic_commit and its drm_device reference.

> diff --git a/drivers/gpu/drm/drm_modeset_helper.c b/drivers/gpu/drm/drm_m=
odeset_helper.c
> index cca623eb23e53..bf28cad7ea0a9 100644
> --- a/drivers/gpu/drm/drm_modeset_helper.c
> +++ b/drivers/gpu/drm/drm_modeset_helper.c

[ ... ]

> @@ -238,18 +239,22 @@ EXPORT_SYMBOL(drm_mode_config_helper_suspend);
>   */
>  int drm_mode_config_helper_resume(struct drm_device *dev)
>  {
> +	struct drm_atomic_commit *state;
>  	int ret;
> =20
>  	if (!dev)
>  		return 0;
> =20
> -	if (WARN_ON(!dev->mode_config.suspend_state))
> +	/* drm_modeset_unregister_all() takes it too, when the device goes. */
> +	state =3D xchg(&dev->mode_config.suspend_state, NULL);
> +	if (!state) {
> +		WARN_ON(!drm_dev_is_unplugged(dev));

[Severity: Medium]
Will this WARN_ON() fire spuriously when suspend_state was cleared by
drm_dev_unregister() rather than drm_dev_unplug()?

drm_dev_unregister() clears dev->registered before calling
drm_modeset_unregister_all(), without setting dev->unplugged.

In component-based drivers such as rockchip, component_del() invokes
rockchip_drm_unbind() -> drm_dev_unregister() under component_mutex
without device_lock, so it can clear suspend_state before
rockchip_drm_sys_resume() calls drm_mode_config_helper_resume().

Checking the unregistered state (for example READ_ONCE(dev->registered)
paired with WRITE_ONCE(dev->registered, false) ordered with xchg())
alongside drm_dev_is_unplugged(dev) would avoid the spurious warning.

>  		return -EINVAL;
> +	}

[Severity: Medium]
Should this return -EINVAL when drm_dev_is_unplugged(dev) is true and
drm_modeset_unregister_all() legitimately consumed suspend_state?

amdgpu_pci_remove() calls drm_dev_unplug(dev) before
pm_runtime_get_sync(dev->dev), which on a runtime-suspended device with
amdgpu_device_has_vkms_modeset(adev) invokes amdgpu_pmops_runtime_resume()
-> amdgpu_device_resume() -> drm_mode_config_helper_resume().

This is a regression: -EINVAL makes amdgpu_device_resume() abort early
with adev->in_suspend and adev->in_runpm still set.

On AMDGPU_RUNPM_PX, amdgpu_pmops_runtime_resume() then calls
pci_disable_device(pdev) before amdgpu_driver_unload_kms() and before a
second unbalanced pci_disable_device(pdev) in amdgpu_pci_remove().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229215320.3412=
961-1-wahidzk0091@gmail.com?part=3D3
