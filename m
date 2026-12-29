Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573999;
	b=vR+IfZ19hmjxaOomToHReNcfuM0WSgOAgM1ykXnBOXzVNVUvU/TU9PO2KFH3EupnGwX4
	 ksopstEwblFa9RIj6MR5F2wHEHgUDEF5WySHKKuQaFfZm30r9ibffwJwLkuaXqGYSqcmR
	 mCj9tx70R5yLLNxux6CnlTyO3TekKdSfKlVXbdwUGeCqXFKjBVM5nxaw8WmT8ZfTLj2nX
	 eF+fbVR2ezUFUhNxCHGKe1ngBU3LgQqVb8iFARxt+XYUGgIbRNuKjBttzvvILpBS/yOcx
	 /YKdBQ8znSRfjeu3SOdpFPizW4B67c4hGRTTrsYi6dahjt76htmLn2Dqw2nP/10SqAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573999;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pFlWnGJu3YH4eZEtIaNXrJGGUeUkhS7Tqc32w+B9m/E=;
	b=RHRmUmYAIXT6ts3eG/nAfgzmYgGbJpghSVPjLt9obJc6VFxPM6tcDltB69iyQHm4qVih
	 G35HHSZizQDRfd+eQRMCWcUyZsTdje8/TQ7DQDCPBWn9jrBrO0Iz7iqWAwzfvAT3HmAxv
	 A1AykVrc9FDR5pyN56iYIXw3kWcKXU3MRR+qxGLaOH6ejr2RrFVceySmLjVCkbegnQ9iA
	 sJiERLsV2+3buKTP7cRbGRAWIWmb8mQWc+lCFzyJOdKAVLU9SJKJ+PTEm14uOPW0kz+Pj
	 BQMWKQ/Ialse7ChxoegQIJECFERdku771+3/YoJPaY7gjWmWN3JtWqcqrsT0p1J0pOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEui+RXq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A0E606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 19:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEui+RXq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E8961F000D9;
	Tue, 29 Dec 2026 19:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798573999;
	bh=pFlWnGJu3YH4eZEtIaNXrJGGUeUkhS7Tqc32w+B9m/E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WEui+RXq8I0J5c8wq/o79f96rKzc/vD8SK393CMrsX80gKfqeg9vU6aiu1PZODuby
	 0Z935aalWsfm15DLfeJXRU+q+bYGjvvFUJRBpyFB7QHXarPuZDTam2TdvEXZq79cyo
	 eGHGI967AwshgimnBnDgx1bBTVF940+pxtMI8bktGxuL9dD3l9cA6oxI1RYMGzhNeh
	 QS7opx74CDDg3bIqjX2pVjxWb0DCH8rFZQslqT71qezCXND3srRs5Mq/6aMAaYi1q3
	 7fGYNzwtQtsWfoyJIXRBiLK6mKyjPv+FS/3KTunQY0NEa56nuht3Q+gSIpXEz03sTU
	 //yyb6U4aOUhg==
Message-ID: <sashiko-outbox-292033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/4] drm/atomic-helper: release the suspended state
 on shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229194259.3341229-4-wahidzk0091@gmail.com>
References: <20261229194259.3341229-1-wahidzk0091@gmail.com>
 <20261229194259.3341229-4-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 19:53:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm: suspend_state still leaks without
  drm_atomic_helper_shutdown()
- [Low] drm: wrong Fixes tag cites virtio-gpu commit instead of
  4e076c73e4f6
--

commit 0e744329cda32df7db8e340bf5d1e790c2ecac24
Author: Wahid Khan <wahidzk0091@gmail.com>

> drm/atomic-helper: release the suspended state on shutdown
>
> drm_mode_config_helper_suspend() keeps a duplicate of the modeset state in
> dev->mode_config.suspend_state until drm_mode_config_helper_resume() uses
> it. The state holds a reference on the drm_device. A driver whose device
> fails to resume does not get that far, so unbinding it leaves the
> reference in place and the drm_device is never released. virtio-gpu does
> this when it cannot set up its virtqueues again.
>
> Drop the state in drm_atomic_helper_shutdown(), which drivers call when
> they are unbound.
>
> Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support sus=
pend and resume")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>

[Severity: Low]
Should the Fixes tag point to 4e076c73e4f6 ("drm/atomic: Fix potential
use-after-free in nonblocking commits") instead?

Commit cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support
suspend and resume") only added a virtio-gpu caller, while the core commit
added the drm_dev_get() that creates the cycle.  Citing virtio-gpu keeps
older stable trees from picking up this fix.

> diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_at=
omic_helper.c
> index ccfe3840d5052..e0bffd56e79ec 100644
> --- a/drivers/gpu/drm/drm_atomic_helper.c
> +++ b/drivers/gpu/drm/drm_atomic_helper.c
> @@ -3694,6 +3694,15 @@ void drm_atomic_helper_shutdown(struct drm_device =
*dev)
>  			ret);
> =20
>  	DRM_MODESET_LOCK_ALL_END(dev, ctx, ret);
> +
> +	/*
> +	 * A device which is removed without having been resumed still has the
> +	 * state saved by suspend, which holds a reference on it.
> +	 */
> +	if (dev->mode_config.suspend_state) {
> +		drm_atomic_commit_put(dev->mode_config.suspend_state);
> +		dev->mode_config.suspend_state =3D NULL;
> +	}
>  }
>  EXPORT_SYMBOL(drm_atomic_helper_shutdown);

[Severity: Medium]
Does dev->mode_config.suspend_state still leak for drivers that do not
call drm_atomic_helper_shutdown() on disconnect or remove?

For example, udl_usb_suspend() calls drm_mode_config_helper_suspend(),
while udl_usb_disconnect() only calls drm_dev_unplug() (sysfb drivers and
tilcdc_pdev_remove() do the same).  Unplugging a suspended device leaves
suspend_state and its drm_dev_get() reference behind, leaking drm_device.

Releasing dev->mode_config.suspend_state in drm_modeset_unregister_all(),
which drm_dev_unregister() and drm_dev_unplug() call for all modeset
drivers, would cover these paths as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229194259.3341=
229-1-wahidzk0091@gmail.com?part=3D3
