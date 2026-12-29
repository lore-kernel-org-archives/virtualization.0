Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564206;
	b=czC/qt71B/SPDM4M6dWuF263vdCXyiXsQEYkdJbMoP6PWM/DZmKdWH0r3LvXiLs/6Caw
	 bpiZcwWATKr4Aa09Qsbz3j5xQOKrEX4rRL716WpZKoyYRvGLpurpysfw/YFmH3A0KQTPG
	 ZSumrgieGpHazyDj8QaugyESyQX/AXIMGjYu8EIe9RMMgwTt/I+KXDnXEnqiBX4to6luW
	 p7Ut3sb72vmAxUWVpRs9ynMwz/kmwm42mZWTXaiuz8BjJAgAqOf/PgBDjlIpr6ac7MQ+L
	 zYVN4tbsoaKZfWw4+g+scxb2Saya3sJL3PV4iel0NTcRAJCFnf47wQ3KdNjr8NjXnWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cmq1qL8E1whiUtrm3sGB6hZVGcpyiJX3HIM7+n4Kp2k=;
	b=rbp4deRUFF2eACDXt++OGNAmtfXKgLzjjM5ciWMGfl6GkxBe9wXfhfDP7s78n9cB1rt1
	 yu70cjUFW+AdC114Y2PVKb9FOAafJSZItk7E9kcbiOZapLQxtOjqLcFSwHJY7j47Bgfah
	 7fFiMlCZnC+yhMj5VKJwDHZs4wG9vS94SZ1Kwdir68w3cmpIkzDBNhQ5S85si+DQjRPdi
	 GbTMM+m6i5mnTIdWmO19vsbsVtwZZFyt0l+JeJTIe4gCvTe9dOnT6gEn1O1nao3lyiIW0
	 Gb+7iNtYNZ4T5va5b6FaHot/LloLa6JHLY2AQqh3NBvYXz00eNQrGbKqVFhd8r/ZrWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYUB5Ahn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3816F606A335
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 17:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYUB5Ahn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6CAF1F000DA;
	Tue, 29 Dec 2026 17:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564206;
	bh=cmq1qL8E1whiUtrm3sGB6hZVGcpyiJX3HIM7+n4Kp2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lYUB5Ahn81ilgO84OChLUcl/gFXnQ9NXFE/OmDSeM8sh43giAnEKwMkb+TFQ039D4
	 WcJsImN2xiE/xLzB+waEwFl5RU7aYSzvSAYDjMnw2t6iyVRHyRBxs72aV2nRr5RG0u
	 g+kRAa7v9uhArAYMBcJ+UigIv/xxQPXU3LZZfH/Si7qSBzslfZPppyYw/f9vZ3AUlo
	 DV4Xw9ddZAqcQAbPybxqikY+l2h9H2wiWt7qvjXcn/sIj027LS5htyUG26O5OZ/W9E
	 Ze/CoG68r0c26tQB6v81VdxtEBkrOtmJYBOfgox6KjEUgRkI3m5H8ABAwqv9MtVUWF
	 a+0/xKEo3uTZw==
Message-ID: <sashiko-outbox-291895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] drm/virtio: release the suspended state on unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229170049.3268035-4-wahidzk0091@gmail.com>
References: <20261229170049.3268035-1-wahidzk0091@gmail.com>
 <20261229170049.3268035-4-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 17:10:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/virtio: direct access to helper-internal
  mode_config.suspend_state
--

commit 5e25345a906b4b66e5815a8896b9334a60c639f1
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: release the suspended state on unbind

This commit drops any leftover dev->mode_config.suspend_state in
virtio_gpu_remove() so that a failed resume does not leak a reference
on the drm_device during driver unbind.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virti=
o/virtgpu_drv.c
> index 1b5ca5e3ce16e..b16020cd252fc 100644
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
Should DRM core release dev->mode_config.suspend_state instead of
open-coding it in virtio_gpu_remove()?

struct drm_mode_config documents suspend_state as helper-internal state
managed by drm_mode_config_helper_suspend() and
drm_mode_config_helper_resume(), and no other driver touches it directly.

The same drm_device reference leak affects every other driver using
drm_mode_config_helper_suspend() when unbound after a failed resume.
Releasing a lingering suspend_state in drm_dev_unregister() or
drm_atomic_helper_shutdown() would fix all callers at once.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229170049.3268=
035-1-wahidzk0091@gmail.com?part=3D3
