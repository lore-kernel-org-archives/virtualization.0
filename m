Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426270;
	b=gwlakR5VPzBUCGy4TGAsgoQjaYXLFx7pxMaKIlifOAG3We7bmZ5DAMd/Likp3nVNqyOj
	 F0LLeH1Nh9KuelyPQKwsABWngm0W9KkdV9RQSpXaAy1Lv6tid6l1IQILFHy2t6AoSgFDn
	 x39A4LyKiflmLikjgLv2jNVsGCwyqh797KdlHfGC952XWjVpR7lroqoJXtJTp4zfaRulf
	 qmJKanHNg6oPaN/gIuMnHWiLfGhzn5hGBC5pdkoNy2KtuHLYITS/uiFTkIOeJJT0+eQrV
	 sXlVKULcp5Q8N+LqPL2hSOhyD3BMAfbT+63HXlO+b1xlBDxeYuCALj0Q21KBFWeOLHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426270;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=25h7M7f79WLUUvhS4DorZHyXxa58z5haoR1FHA4vyD8=;
	b=PEoE77g0gExdb1V7RtjNp6YVc1/5S75dNAxZ40hsh/gQ2JjC9Ro7TMCOHHVjkMj4xJ5N
	 gr4Vt38JQiqxmnOe5oNulO+LVgHwfCJWa5aZWO+qPwPmqOh8ZNf2uSPpFe+IG2Cy5uRqk
	 Wu++BnJR/XOARPMgTeKyjdktJjOjqyi/2io/vpUVRxPr9rS7OZHu+vBoNOpi9YyuwOniV
	 ZW5hC7h9R5UIuiLHqCSXQUIeZA0J2l5JLjE82YvDHPZINHcjop4jSHXz8ucYvYWoOf4nW
	 C3LFMP3MZCfY3SH7yUjrR2OcYWZDw18wfeKqHvHCzc3mbR4lC2AQyp8PUhWc+jY/Ssg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZ1UFMTy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FDDF606A31D;
	Wed, 16 Dec 2026 13:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZ1UFMTy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CA721F01566;
	Wed, 16 Dec 2026 13:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426269;
	bh=25h7M7f79WLUUvhS4DorZHyXxa58z5haoR1FHA4vyD8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cZ1UFMTy7XLUpPqXFUaMqM3lfFPszY+tkug0Jmqsjn37tKKOpdBkUO1mTCgr802rD
	 +v4GkF9bjcEfIEQhWpiPhKiBH73jDsCjCANWLF/HQzSIwdt0n/MYDJeUgGXa7dSTZh
	 NQqbXAmDsG0spI1KS/Wl1NgfieQLGBSpjR+4rg8XQfkIZMvL/vL3FA964RVvRcplLQ
	 o79Bj2voAlkOqdJhbnW42FswPwVxoBUUn5ktI9bYSiJLCosUEzVCRu4lNTntTewM1k
	 220HOaisd5b0+yG/NcASuiWr7IByl8mCFnj2+YlfpmqaTkuSzw0MFt/BtCpXdXiteG
	 cqjdMckrfeuWw==
Subject:
 Re: [PATCH] can: virtio: clear vqs[] on error in virtio_can_find_vqs()
From: netdev-bot+sashiko@kernel.org
To: elkin@google.com
Cc: harald.mommer@oss.qualcomm.com, mvaralar@redhat.com, mkl@pengutronix.de,
 mailhol@kernel.org, virtualization@lists.linux.dev, linux-can@vger.kernel.org,
 mst@redhat.com, llvm@lists.linux.dev, irogers@google.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, kuba@kernel.org
Date: Wed, 16 Dec 2026 13:04:28 +0000
Message-ID: <179742626857.3133.14554490153873412559@kernel.org>
In-Reply-To: <20261214224801.2508494-1-elkin@google.com>
References: <20261214224801.2508494-1-elkin@google.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch stops the crash but leaves the device un-reset on
  unbind after a failed resume.

--

can: virtio: clear vqs[] on error in virtio_can_find_vqs()

This patch clears priv->vqs[] when virtio_find_vqs() fails in
virtio_can_find_vqs(). Transports can leave ERR_PTR() or freed virtqueue
pointers in the array when they fail. Without the clearing, a later
virtio_can_remove() or virtio_can_freeze() after a failed restore passes
those pointers to virtqueue_detach_unused_buf().

> diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
> index f67d0bf09681f..bcfa53ef0c02b 100644
> --- a/drivers/net/can/virtio_can.c
> +++ b/drivers/net/can/virtio_can.c
> @@ -778,10 +778,15 @@ static int virtio_can_find_vqs(struct virtio_can_priv *priv)
>  		{ "can-rx", virtio_can_rx_intr },
>  		{ "can-state-ctrl", virtio_can_control_intr },
>  	};
> +	int err;
>  
>  	/* Find the queues. */
> -	return virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
> -			       vqs_info, NULL);
> +	err = virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
> +			      vqs_info, NULL);
> +	if (err)
> +		memset(priv->vqs, 0, sizeof(priv->vqs));

[Severity: Medium]
If the driver is unbound after a failed restore, is the device left
without a reset?

Suppose virtio_can_find_vqs() fails when called from virtio_can_restore().
By then, virtio_device_restore_priv() has already set ACKNOWLEDGE, DRIVER
and FEATURES_OK. It then adds FAILED:

drivers/virtio/virtio.c:virtio_device_restore_priv() {
    ...
	if (restore) {
		if (drv->restore) {
			ret = drv->restore(dev);
			if (ret)
				goto err;
		}
    ...
err:
	virtio_add_status(dev, VIRTIO_CONFIG_S_FAILED);
	return ret;
}

The device stays bound to virtio_can with that status. Now that vqs[] is
all NULL, a later unbind goes through
virtio_dev_remove()->virtio_can_remove()->virtio_can_del_vq(). That
function returns before it reaches the only device reset on the remove
path:

drivers/net/can/virtio_can.c:virtio_can_del_vq() {
    ...
	if (!vq)
		return;

	/* Reset the device */
	virtio_reset_device(vdev);
    ...
}

The core expects the driver to have reset the device by this point:

drivers/virtio/virtio.c:virtio_dev_remove() {
    ...
	drv->remove(dev);

	/* Driver should have reset device. */
	WARN_ON_ONCE(dev->config->get_status(dev));

	/* Acknowledge the device's existence again. */
	virtio_add_status(dev, VIRTIO_CONFIG_S_ACKNOWLEDGE);
}

Would this WARN_ON_ONCE() fire on the stale ACK|DRIVER|FEATURES_OK|FAILED
status?

After the WARN, ACKNOWLEDGE is ORed into the stale status. On a rebind,
virtio_dev_probe() adds DRIVER and negotiates features without resetting
first. At that point the device still reports FEATURES_OK|FAILED from the
earlier session.

Before this patch, vqs[VIRTIO_CAN_QUEUE_TX] was non-NULL, so the reset did
run, but the bad pointer was used afterwards.

Could virtio_reset_device() be moved ahead of the if (!vq) check in
virtio_can_del_vq()? Another option is to reset unconditionally in
virtio_can_remove(). Either way the new NULL guard stays and the reset
that virtio_dev_remove() expects still happens.

A similar WARN can already happen after other restore failures, such as
devm_krealloc() or virtio_can_open() failing in virtio_can_restore(). In
those cases virtio_can_del_vq() resets the device and clears vqs[], and
then the core adds FAILED. Remove then skips the reset again. Moving the
reset in the same way would fix both cases.

> +
> +	return err;
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214224801.2508494-1-elkin%40google.com
