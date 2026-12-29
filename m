Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585364;
	b=Lz2b6ryU/cSJ2HOvcCDlWeVFfFxpzyUczJe6OxqGbab9Ew+7FmBnxmptd4FDa3O+nVIU
	 wGIlM9MfsZ1JOc/hNNoohgyXtgAjWBBFUm0keHooABv0eRf8ehfft3eqv10W7cjLMewUe
	 3D3wWSvATk2/lEf7yEh5DNgfPqXdZeAO77fXylsg0/UuA8QbJFqgex8KP8umSq635LDAb
	 5NQ3wg3KI01DUKiXf8CixhjTyujCt/r9q5VdDFrREqfTVphuHB9RTv/d+T/MzPLg4byhD
	 4AqKJyZHoDYwoMF9SAZxJjZ0L5dP19hZMT/kEaJk22S+NzuZiKIyW9BGg4Lr71a+7VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wv5/SAQKtlPU61ihj5iRXd/omPlGfG4JykTx6rYfeiY=;
	b=kiAnGDg33YcWftHKT1ey5NoYdBjPe7y4I6c/SF6Prpk4TNg7NgjZ3E8ZnKesHGJNdFft
	 sE0d+cQ9NP0dx+Tq3xNz4+kYfsvcFu+UlsvYRGF/GPO73xaP/I5vax6p/kfdGwbD1cRNb
	 iqslm/vBdQFRt4X+sWtdhSdy1zGolI+/niHd2ymzve44AiQoYJQcS8d8Gw0eR/8jMbxo2
	 4UXyQlJPCfURHvw09UrnjXqRSET5EF6exa+Xy6/Lz1u/FIzZNCMzATHs3YUKxodMzk1wo
	 gCPywaQAarTcIfa/f5OmTUTO/YmDIyuVFGG3e5Lj4tCNgd7S4PObjMQLDUvvrGgiUNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrlPsiUX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84FA606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 23:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrlPsiUX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 232D61F000D9;
	Tue, 29 Dec 2026 23:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798585364;
	bh=wv5/SAQKtlPU61ihj5iRXd/omPlGfG4JykTx6rYfeiY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HrlPsiUXCOdeunjdVisoI1pDV5sePIqVp/CWnGqYbysmQexVqrqW3IGQNekbxDldx
	 ronCcPwYsyn+5Z2v/u3qD11EoWVYg2WtUNNURB0hrKWrv7k4ZHFDVqYRdnezxBWxbV
	 4dHcRZ7J4Tx5Pj7YXoCqbUtR0Ilj/zY2ADnbFEM3nR1EXHOIvMn6gW6MlHZ1UydGzh
	 Shs+k1DNsVi90DkHMNHNdMgW/gF5Ko+w1TTRWgGNmPj+bj/3nKHsA+LtLIonJxlhc0
	 noykjP2pqvN9Uah6LNRtNqZyGDm5IRv8nq0rkYbHIEljIjQMHMqacQjkBN8XQQ5XzF
	 kVvF9vR5uEf7w==
Message-ID: <sashiko-outbox-292154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/4] drm/virtio: release the suspended state on
 unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229225139.3461470-4-wahidzk0091@gmail.com>
References: <20261229225139.3461470-1-wahidzk0091@gmail.com>
 <20261229225139.3461470-4-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 23:02:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/virtio: virtio_gpu_remove() accesses internal
  mode_config.suspend_state
--

commit 79b1914fb1f94ac1af0cf1ffc6a44490f73ee357
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: release the suspended state on unbind

This commit drops dev->mode_config.suspend_state in virtio_gpu_remove()
so that unbinding a suspended virtio-gpu device does not leak a reference
to the drm_device.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virti=
o/virtgpu_drv.c
> index 196003a57a973..1eb8154be0bec 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_drv.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
> @@ -142,6 +142,15 @@ static void virtio_gpu_remove(struct virtio_device *=
vdev)
>  	if (drm_core_check_feature(dev, DRIVER_ATOMIC))
>  		drm_atomic_helper_shutdown(dev);
> =20
> +	/*
> +	 * A failed resume leaves the state saved by suspend behind, which
> +	 * holds a reference on the device.
> +	 */
> +	if (dev->mode_config.suspend_state) {
> +		drm_atomic_commit_put(dev->mode_config.suspend_state);
> +		dev->mode_config.suspend_state =3D NULL;
> +	}

[Severity: Low]
Should virtio_gpu_remove() reach directly into dev->mode_config.suspend_sta=
te
instead of handling this in DRM core?

struct drm_mode_config::suspend_state is internal to drm_modeset_helper.c,
and no other driver accesses it directly.  Handling the cleanup only in
virtio_gpu_remove() leaves the same drm_device reference leak in other
unbindable DRM drivers that use drm_mode_config_helper_suspend().

Moving this teardown into drm_atomic_helper_shutdown() or a dedicated
drm_mode_config_helper_* helper would keep suspend_state private and cover
all drivers.

Also, when virtgpu_restore() fails in virtio_gpu_find_vqs(), the device
cannot resume afterward, so deferring cleanup to virtio_gpu_remove() keeps
suspend_state and its framebuffers and GEM objects pinned until unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229225139.3461=
470-1-wahidzk0091@gmail.com?part=3D3
