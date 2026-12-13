Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171783;
	b=31tl7XYHf63+MRtGaX2iu1JmPnKZ/xZttrpKUy5MgXy0Z3aOokwhe2yfEyYr80e21YnQ
	 CB3vtmXQmGLVlUk/eVdpztXAM4cGD7AO7Nu9hcrY/97oKcY+G1sb6j/1aGKH/Ynrm9cux
	 ypW5T5ovb6aAPgZS1rm+LP8nJe7i0VYpTu+ir6CK1YghbrBtHTuI7dtoT/esyedB9gb/R
	 Oc7NRRtH7plhjBMKICBw7y+q4wjYINRnaCjxgq256Y6IP38GdK1Iwmmj8jZKNVge01Ulf
	 hAbnpWTcI4ZHHd2REmDZq2gscBykuZkB9ilcGaYKdOakDX7iTvGVf4JYBhoArw7KaWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171783;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5SF2djIb4Xzy0VQ2Odd4rrF8Xj2zAlNusOXQi2V9N2o=;
	b=zU0RSHwi5gEus+4itoJ0c/rv+PUuol6TPyLb4TQ3es2sW2TEhq7Epr4NcRkLL64nZaZM
	 KpaME+CsCylU/XJ6KnKzEv1ckV8Ub5sZssuyjlpeXaJfOCisf8Su/v6VdLry5B5cWU2C7
	 YIglzpkg16i+C50Z5XFlES5ghDklQVzvJvOqlJa+uGcG0VmxZCuahpOM3HL133uMW/+cI
	 HgTcFVTnBHwXSP7/ngVNJq9EebEsAsZxSrOZMyFUM5HYvspRC54XCVFxEFTmj3V+uRTv2
	 HvXWZMvyl8NQSjYIi6r0hC9MQJGWljfb4OcFaBSq6MI+2eU9ZykMVbRU0HQuY23tcwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6V1J8Qj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D72606A699;
	Sun, 13 Dec 2026 14:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6V1J8Qj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353431F00936;
	Sun, 13 Dec 2026 14:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171783;
	bh=5SF2djIb4Xzy0VQ2Odd4rrF8Xj2zAlNusOXQi2V9N2o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=I6V1J8QjOrjsf58qxkmpnzXcXI7k38AMVv7eRMOezKgsJOxOoGhUqZxXFczw9PGs0
	 nPrVSZ5316/hyzojGAZyQxuoe23tZP2LFusXJHOfEDDx+64SU1KiJ57Skont7ciMhC
	 xfMfarLoRj5jRaFvGwiALGGb5pLdLfNcDVVJjpV+RL3/qzexdZtq6KHiJp7Kk4hgeo
	 122lt9ehDO6rAZ/4FdULfyUkRUKJJMgOnnaSVWf2iW5bt4qjGyxwkewgBye4fBTLo4
	 WvWMVtt0GlGHdIBCgjdB7VU8gPwLESsgzHIx8tR6rjjFRZ4ABLseLJ1myE0faGaKau
	 6F14gcu873cnQ==
Subject:
 Re: [PATCH net v2 3/3] virtio_net: keep the XDP program across suspend
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowangio@gmail.com,
 eperezma@redhat.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, virtualization@lists.linux.dev,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Sun, 13 Dec 2026 14:23:01 +0000
Message-ID: <179717178167.3136.12096838786608202125@kernel.org>
In-Reply-To: <20261212140643.47640-4-yanhaishuang@cmss.chinamobile.com>
References: <20261212140643.47640-4-yanhaishuang@cmss.chinamobile.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The bpf_prog reference that virtnet_freeze() stores in the new
  vi->frozen_xdp_prog field leaks on several exits.
- [Medium] virtio_net: unchecked virtnet_clear_guest_offloads() in
  virtnet_restore_xdp()

Pre-existing issues:
- [Medium] When rx-gro-hw was turned off (by the user, or via
  dev_disable_gro_hw()) and no XDP program is attached, the setting is…

--

virtio_net: keep the XDP program across suspend

This commit takes an extra reference on the XDP program in virtnet_freeze()
and stores it in vi->frozen_xdp_prog. virtnet_restore_up() then installs it
on all receive queues before the device is opened. It also clears the guest
offloads again after the reset, and frees the receive buffers if
virtnet_open() fails during restore.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index fea8ce256eed0..158a6171b0720 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -5806,6 +5809,25 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
>  }
>  
>  static int init_vqs(struct virtnet_info *vi);
> +static int virtnet_clear_guest_offloads(struct virtnet_info *vi);
> +static void free_receive_bufs(struct virtnet_info *vi);
> +
> +static void virtnet_restore_xdp(struct virtnet_info *vi)
> +{
> +	struct bpf_prog *prog = vi->frozen_xdp_prog;
> +	int i;
> +
> +	if (!prog)
> +		return;
> +
> +	vi->frozen_xdp_prog = NULL;
> +	bpf_prog_add(prog, vi->max_queue_pairs - 1);
> +	for (i = 0; i < vi->max_queue_pairs; i++)
> +		rcu_assign_pointer(vi->rq[i].xdp_prog, prog);
> +
> +	/* The reset turned the guest offloads back on */
> +	virtnet_clear_guest_offloads(vi);
> +}

[Severity: Medium]
virtnet_restore_xdp() returns void, so the result of
virtnet_clear_guest_offloads() is discarded. Can this leave the device
running XDP with the guest offloads still enabled after resume?

When vi->guest_offloads is non-zero, virtnet_clear_guest_offloads()
calls virtnet_set_guest_offloads(vi, 0). That function can fail in two
ways. It allocates the command buffer with kzalloc_obj() and returns
-ENOMEM without logging anything. It also returns -EINVAL if
virtnet_send_command() for VIRTIO_NET_CTRL_GUEST_OFFLOADS_SET fails.

In either case virtnet_restore_up() continues, calls virtnet_open()
and attaches the device. The program is then installed on every rq,
but the device still has the offloads that the reset turned back on.
The XDP receive paths drop GSO and partially checksummed frames
unconditionally. In receive_small_xdp():

	if (unlikely(hdr->hdr.gso_type))
		goto err_xdp;

	/* Partially checksummed packets must be dropped. */
	if (unlikely(hdr->hdr.flags & VIRTIO_NET_HDR_F_NEEDS_CSUM))
		goto err_xdp;

mergeable_xdp_get_buf() has the same checks. After such a resume, the
interface would silently drop all TSO and NEEDS_CSUM traffic until the
program is detached and attached again. In the -ENOMEM case, nothing in
the log would explain why.

The other steps in virtnet_restore_up() that can fail all propagate
their error: init_vqs(), virtnet_create_page_pools() and
virtnet_open(). The existing call in virtnet_xdp_set() also ignores
this return value. However, this patch adds a new unchecked call on
the resume path, where nobody is in a position to retry.

Should virtnet_restore_xdp() return an error so that
virtnet_restore_up() can unwind through err_free_bufs? Or would you
rather keep the device up and at least warn when clearing the offloads
fails?

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but the
same reset also matters when no XDP program is attached. Suppose rx-gro-hw
was turned off, either with ethtool -K or through dev_disable_gro_hw().
Is the reduced offload mask ever sent to the device again after resume?

virtnet_set_features() records the setting:

	err = virtnet_set_guest_offloads(vi, offloads);
	if (err)
		return err;
	vi->guest_offloads = offloads;

The reset in remove_vq_common() and the feature renegotiation in
virtio_device_restore() bring the device back with every negotiated guest
offload turned on.

Neither virtnet_restore_up() nor virtnet_restore() sends vi->guest_offloads
again. The only caller of virtnet_restore_guest_offloads() is
virtnet_xdp_set().

After resume, the device would do GRO_HW coalescing while dev->features
still shows NETIF_F_GRO_HW as off. This patch already re-programs the
offloads on restore in the XDP case. Could vi->guest_offloads also be
re-applied when no program is attached?

[ ... ]

> @@ -5856,6 +5880,10 @@ static int virtnet_restore_up(struct virtio_device *vdev)
>  err_del_vqs:
>  	virtio_reset_device(vdev);
>  	virtnet_del_vqs(vi);
> +	if (vi->frozen_xdp_prog) {
> +		bpf_prog_put(vi->frozen_xdp_prog);
> +		vi->frozen_xdp_prog = NULL;
> +	}
>  	return err;
>  }

[Severity: Medium]
Can the reference taken by bpf_prog_inc() in virtnet_freeze() leak on the
other restore failure paths?

Only a virtnet_create_page_pools() failure reaches this label. If
init_vqs() fails at the top of virtnet_restore_up(), the function returns
before it reaches either virtnet_restore_xdp() or this bpf_prog_put():

	err = init_vqs(vi);
	if (err)
		return err;

virtio_device_restore_priv() can also fail before it calls drv->restore,
for example when feature negotiation fails:

	ret = virtio_features_ok(dev);
	if (ret)
		goto err;
	...
err:
	virtio_add_status(dev, VIRTIO_CONFIG_S_FAILED);
	return ret;

In both cases vi->frozen_xdp_prog is still set. virtnet_remove() does not
release it either:

	remove_vq_common(vi);

	free_netdev(vi->dev);

remove_vq_common() only drops the per-rq references, through
_free_receive_bufs(). If the device is then removed, the program and its
maps are never freed.

Should virtnet_remove() put vi->frozen_xdp_prog? And should the init_vqs()
failure path release it too?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212140643.47640-1-yanhaishuang%40cmss.chinamobile.com
