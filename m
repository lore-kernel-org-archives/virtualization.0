Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800328;
	b=gxI9vKptUkUPZNRrORobFUQuNRmFnGbryIshTUEK4xekR0mAoXjfecfEP4Pctj+DijAo
	 vYS3D6UL/Wi93iUOCf6qGv/j9T7CzW/Mge17qEpwFpVjIcCWy50Ezm3H4be/HmVj3VCvL
	 GiJk6MRiKzag08K3zhmgTa0VKf4YPSOcHxYjD9yl/M7OGS9kQM0p1k2VhnX71ZI/mRbJ2
	 S3T2OtgTfn4537NO2CzX766mQbnFwPNrpwUMAQscbzmiAaLBITJJp7SHgUPx+VhJXvtgp
	 3TLO70wrkNhWsTuEfC2tshkPopHs4U6zSKsLN7uMqzY+9TZZNIiuSkWV3F/Fo23VIhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1vxc2JpDHFE9RtEId1de0xPAkxquMDdl/1kq+R1FuyA=;
	b=mLGrYmJm1yMy1i0RQSFBs+v/o8/n8QYWJlfLJ2sNhks2r4blf9CivknIu2Y674cTPmNd
	 jkwREymZyBtdrMXnKpCLb8+3hX5vhgMCIu0gKrd2x02EZdI88zKDtDkBAN6w9NuXjiUbL
	 9EJAeltyGdFBmJl+6d0goMa4R+kiAA9vbpYdbmHs4Hp63ks2Z9cRBurUBuQExvrt2lkb0
	 BJngJTBKXxMcDmoBQbmb9rijdBUSfnilT33m2c+tQFnzo0Micw3+16hAecWzuY2m+PWw/
	 KnMuy+yGg5+pfNb6H4Qxm1fDMIg1wmuz5gHDLKE7iPHRU7WiVagHC2G1A5RZP/3nS5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ngpam5th;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111D9606A31F;
	Fri,  1 Jan 2027 10:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ngpam5th
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73BF01F000C4;
	Fri,  1 Jan 2027 10:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798800327;
	bh=1vxc2JpDHFE9RtEId1de0xPAkxquMDdl/1kq+R1FuyA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ngpam5thR+BPi9G3/CZe37V2Nxd2G4lux5/QVa8Tz/E5wLUtk4OIvmgtViQgMSAeD
	 EOOY3Aufm7J6kX+x0DbOjTPK3J9DuZ3lJpksT9yKZA6RNlLaLhGUrBE/5U0mM8JA9K
	 26brqcdgyojr0Gh/7nWDB2HmKjibdS2BvzqvglrK4om8a3UM2ojUTBborTCXa628Bu
	 aIbaJThX0eIIw+CEnFGIz7Rmjd6z9hsgluPzmi6lO3JMmxzbfrJ8xidcq18m9KnYjZ
	 DCe7kxZ41w3UVkBwSi4FZxsVUHVinn6LZoiqGLhhh9+npaUB/bgogFkFSrJ1PBMY+0
	 RcshaeNGALLkg==
Message-ID: <sashiko-outbox-294665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] virtio_net: fix use-after-free between XDP xmit and
 tx ring reset
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261231104504.299749-1-omermetekaya0@gmail.com>
References: <20261231104504.299749-1-omermetekaya0@gmail.com>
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
Date: Fri, 01 Jan 2027 10:45:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] virtio_net: double-free of xdp_buff_xsk and page leak in
  virtnet_xdp_handler()
- [Medium] virtio_net: per-queue synchronize_net() in virtnet_tx_pause()
  scales O(CPUs)
--

commit 5f5558f9d7a4dee3e8f637aabc97696899792821
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

virtio_net: fix use-after-free between XDP xmit and tx ring reset

This commit checks sq->reset in virtnet_xdp_xmit() and before kicking the
XDP TX queue in virtnet_poll(), and adds a synchronize_net() call in
virtnet_tx_pause() for dedicated XDP queues.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3159638..fe42a75a4b3ce 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -1654,6 +1660,11 @@ static int virtnet_xdp_xmit(struct net_device *dev,
>  		goto out;
>  	}
> =20
> +	if (unlikely(virtnet_sq_in_reset(sq))) {
> +		ret =3D -ENETDOWN;
> +		goto out;
> +	}
> +
>  	/* Free up any pending old buffers before queueing new ones. */
>  	virtnet_free_old_xmit(sq, netdev_get_tx_queue(dev, sq - vi->sq),
>  			      false, &stats);

[Severity: High]
Can returning -ENETDOWN here double-free an xdp_buff_xsk and leak an order-0
page when called from virtnet_xdp_handler()?

On an AF_XDP zero-copy RX queue, virtnet_xdp_handler() handles XDP_TX by
calling xdp_convert_buff_to_frame(xdp) -> xdp_convert_zc_to_xdp_frame(xdp),
which allocates a new order-0 page for xdpf and frees xdp via
xsk_buff_free(xdp).

When virtnet_xdp_xmit() then returns -ENETDOWN (for example during
virtnet_xsk_pool_enable(), which resumes the RX queue before pausing the TX
queue), virtnet_xdp_handler() takes the err < 0 branch:

drivers/net/virtio_net.c:virtnet_xdp_handler() {
	...
		err =3D virtnet_xdp_xmit(dev, 1, &xdpf, 0);
		if (unlikely(!err)) {
			xdp_return_frame_rx_napi(xdpf);
		} else if (unlikely(err < 0)) {
			trace_xdp_exception(dev, xdp_prog, act);
			return XDP_DROP;
		}
	...
}

This skips xdp_return_frame_rx_napi(xdpf), leaking the newly allocated page,
and returns XDP_DROP to virtnet_receive_xsk_small() or
virtnet_receive_xsk_merge(), which calls xsk_buff_free(xdp) a second time
and corrupts xsk_buff_pool->free_list.

[ ... ]

> @@ -3555,6 +3568,9 @@ static void virtnet_tx_pause(struct virtnet_info *v=
i, struct send_queue *sq)
>  	u64_stats_update_end(&sq->stats.syncp);
> =20
>  	__netif_tx_unlock_bh(txq);
> +
> +	if (is_xdp_raw_buffer_queue(vi, qindex))
> +		synchronize_net();
>  }

[Severity: Medium]
Does calling synchronize_net() per queue here scale poorly during a TX ring
resize?

When dedicated XDP queues are enabled, vi->xdp_queue_pairs equals
nr_cpu_ids.  virtnet_set_ringparam() loops over all vi->max_queue_pairs
queues under rtnl_lock() and calls virtnet_tx_resize() -> virtnet_tx_pause()
on each one.

Because rtnl_is_locked() is true, each synchronize_net() calls
synchronize_rcu_expedited(), issuing nr_cpu_ids sequential broadcast IPIs
across all online CPUs while holding global rtnl_lock().

Batching the pause across queues and calling synchronize_net() once outside
the loop, as virtnet_xdp_set() and virtnet_free_queues() do, would avoid the
per-queue grace period.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231104504.2997=
49-1-omermetekaya0@gmail.com?part=3D1
