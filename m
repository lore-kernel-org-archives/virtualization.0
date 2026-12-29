Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570411;
	b=mpKg5KnBFyUzNA3qtLB00wX12Hm5qx7b4kWyQ1fQOh6op+cu5EZCUNOOqNTwrJxZLJ01
	 I7Tn9lEJxF2+/gQw7JkdZ/0d8CzLLOuLOA9yB/zvd+JZQni1Ino3WnoPqAsegSaV3jAZS
	 JQ2fQch/DZ4qvM+CFREpNkyyJbfrmODUpAXCYzREft534KULCqIgClDnHT2AVN3At9kjQ
	 PXmCLEF0Kkoco8WtWwUy6rOz11d5sQnSKSglPR57eAHmXjJw2v0BSYGSLtEez7mirNxf/
	 7Gkjez9DYIEgdhjzS/KBFD5mRYJ9AbWWJFfN81FkE2wkB0Qm2+JMnTcRuyishYmFOxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pvsQUStTqqtBIpH8vS1glbr2cUEHvZ1uw4KXM7zuDTo=;
	b=hXP7vae0oh/WeuyGh2HjVDM3lrsUVXPNjqj3PIDaran80JcMa0TaJ7rs1oeNiiw/XU/5
	 iFqkWjAE/wh6dHQBx2UYMute6aHDhZ0eXhERr96dSzN+ShWFJC5wO33wFeHV8HbhFzi7y
	 QvnSyvk1XsXoZJKZP6RnMFXTqdOWnjeHnjt2zSaPJK+wURit4h48YtmPfjjDKIk0zT6Q+
	 torB7HGRnJYHTkzlICDKR2CU7acjmpfI6C96V3jrbO9MlO9qykXnT5eHpGQrbEOR6yMqI
	 BvxFp/wvLgxbuoYam/Ikj9TpXrqk95sCXI3qrcTqu9H+WbS6FqSj7HuJwPxBQMatg+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P5Wba/Mq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB533606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 18:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5Wba/Mq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0431F000D9;
	Tue, 29 Dec 2026 18:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798570411;
	bh=pvsQUStTqqtBIpH8vS1glbr2cUEHvZ1uw4KXM7zuDTo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P5Wba/Mqo1q3I0EYXj1XfBwzHCNx9VFGc70vG6jKpCl1v1tmk+VleoAJ6ERQAwyd0
	 JUJq6495BdvcibChcfOuXTziq7dafgwqtN5L9wS1Oc1MI+D0tWydXe0wU6a7FilFLx
	 S4f2oO6Wz4VGctFLyUdcynv1mrroG5x8ys52gw7m/QlB/NRQjzDx7hPUyebkhZM+iD
	 HjsHkxJswOPAG6IdKnqfoEK6eIBTy3/0O3zg6LbrS6q/EiVd//Yzz/O3r44AC/oV7v
	 eJC+BC1tsJrudvI6bt8aBs6YL7w2bV9rtg4P8fRuNrj30nqKHeuqFnjLN4ZLxmLp5K
	 Wf8HsT9wivQZA==
Message-ID: <sashiko-outbox-291952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/4] drm/virtio: release the suspended state on
 unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229184237.3310076-4-wahidzk0091@gmail.com>
References: <20261229184237.3310076-1-wahidzk0091@gmail.com>
 <20261229184237.3310076-4-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 18:53:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/virtio: direct access to DRM-internal
  mode_config.suspend_state
--

commit b7856413cedc1290bbfb35d0bdd3db1f7775a13a
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: release the suspended state on unbind

This commit drops any leftover dev->mode_config.suspend_state in
virtio_gpu_remove() so a failed resume does not leave a lingering reference
on the drm_device.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virti=
o/virtgpu_drv.c
> index 09b0d1bf5ba83..969cfb0a7e500 100644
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
Should virtio_gpu_remove() reach into dev->mode_config.suspend_state direct=
ly
instead of handling this in DRM core?

dev->mode_config.suspend_state is internal to drm_mode_config_helper_suspen=
d()
and drm_mode_config_helper_resume(), and no other driver touches it directl=
y.
The same drm_device reference leak affects the other drivers using those
helpers if unbound while suspended or after a failed resume.

Releasing any remaining suspend_state in DRM core teardown, such as
drm_atomic_helper_shutdown() or drm_dev_unregister(), would preserve
encapsulation and fix all callers uniformly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229184237.3310=
076-1-wahidzk0091@gmail.com?part=3D3
