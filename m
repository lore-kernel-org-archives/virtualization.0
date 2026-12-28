Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424959;
	b=p3TPLKJdcnsVal06ebLoKqgix8vImHx3IN/2mgNR6g1/5IEIGmpnSD/ZP8bLHwNZj2s0
	 GFJtWXv3101vMnPFzx5icdsfmHR7rxHIRExn9GYfgboFpjCEcErD2qbTOsCrxw2ZOmJdF
	 WJUjWK0aIjtkvXDsE3FTz1ozyyE1QlcCkESKZo78skcJ8aLsx5EcPSJDJH8mpWoH/jy+H
	 nM5p77iWolyfrP21EsgN/Pu2qgfhTJkIKUriEmIc6CnTzKbhBV9zBHyWZuTM5ADY5Z8cc
	 K+hC0UygSFBFZANpOh7tuJlcGpdZShUM+crpxCtrXpmGbzUhe0PPq32w8V/rFUOrw/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424959;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iKpV6tbTm/i1fqCUFs4cuFmg0tAIYmnt27EvZqh3kmE=;
	b=LgLdnpEca/4DO8k5fGrNgEl6ZIrkYPNelEYmY8CbVdiLRQCHLw6QTVc5LFnuAlAO1Y1T
	 lhNllfwXNFb8MwM/45nfjU4PfTGUEFIGsJc905srYccewkCwt1Yg3wgJ39+aFVJOo1/gZ
	 XNm8EMDr+NL2P/uB476ZpzbWwrXZseweKsJse7rPtpw4g6zz7lqnr7m68weDJA3Bpe5jV
	 i3iHrVActwiz1nLn5ELnf1N0BS1QQvGcER1cpY+NCD20csv0d+YNB4bdak2oTpP9ckufw
	 hSAUdRGp0ytk7EN0iD1yeAyEzxUby81Ba5AZGVUWPxXCt2EGodj0XtuS5NfL/WH30Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axkSfXIl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E232606A687;
	Mon, 28 Dec 2026 02:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axkSfXIl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26251F000DA;
	Mon, 28 Dec 2026 02:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798424958;
	bh=iKpV6tbTm/i1fqCUFs4cuFmg0tAIYmnt27EvZqh3kmE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=axkSfXIl8Dbo5pLTt0Age1psAXBGAvzcGehOeZP+r9+9U2iMtwo3zHz7Gv/px7TLk
	 17sKlcFJn8lOcexOFh9IxuJUXpDfxjnWxpBAizIcv5uFreo66+2fIyPle3SovqcSsS
	 rLfRQ6zoSbyK2sn3vHZ7NedA1Ownr/HXZOHlvklrOXljQqSdJHrGHIZZJAf4UOTmwS
	 6VkuohcmGL17roxFUjiDX5tjedo6b8z0pIMy/+JupwoMyTvmVf6HjRcDmyeoQS6eae
	 feNfCOyWKXlsPnP3rVY7GYN3i371YwpwjJbzYG9JpY/ibuP2iikr/mt2WDQvL9Am3w
	 qU5byrNA9LvvQ==
Message-ID: <sashiko-outbox-289931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v6 3/3] virtio_net: keep the XDP program across
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261227022852.12286-4-yanhaishuang@cmss.chinamobile.com>
References: <20261227022852.12286-1-yanhaishuang@cmss.chinamobile.com>
 <20261227022852.12286-4-yanhaishuang@cmss.chinamobile.com>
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
Date: Mon, 28 Dec 2026 02:29:18 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] virtio_net: heap OOB write in virtnet_add_recvbuf_xsk() after
  suspend/resume
- [Medium] virtio_net: bpf_prog refcount leak in virtnet_free_queues()
  on remove error
- [Medium] virtio_net: RTNL gap in virtnet_restore_up() races
  free_unused_bufs() with XSK
- [Medium] virtio_net: unconditional synchronize_net() IPIs on suspend
  and resume
- [Medium] virtio_net: virtnet_setup_vqs() desyncs sq->intr_coal from
  sq->napi.weight
- [Low] virtio_net: virtnet_xdp() reads inactive union member xsk.pool
  when detached
- [Low] virtio_net: data race on curr_queue_pairs in virtnet_setup_vqs()
--

commit fd28ded5852065c88fc96f5f9de67f2e49221d54
Author: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

virtio_net: keep the XDP program across suspend

This patch preserves the queue arrays, XDP programs, and AF_XDP pools across
suspend/resume by deleting and recreating only the virtqueues while holding
RTNL across device detach.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 091e26caaee88..19b9ac68d37aa 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -5817,18 +5824,26 @@ static void virtnet_freeze_down(struct virtio_dev=
ice *vdev)
>  	flush_work(&vi->config_work);
>  	disable_rx_mode_work(vi);
> =20
> -	if (netif_running(vi->dev)) {
> -		rtnl_lock();
> +	/* Under RTNL, the device is present only while it has virtqueues */
> +	rtnl_lock();
> +
> +	if (netif_running(vi->dev))
>  		virtnet_close(vi->dev);
> -		rtnl_unlock();
> -	}
> =20
>  	netif_tx_lock_bh(vi->dev);
>  	netif_device_detach(vi->dev);
>  	netif_tx_unlock_bh(vi->dev);
> +
> +	/* Wait for running ndo_xdp_xmit() calls */
> +	synchronize_net();

[Severity: Medium]
Does synchronize_net() need to run unconditionally here (and in
virtnet_restore_up()) when no XDP program is attached?

Because rtnl_lock() is held, synchronize_net() calls
synchronize_rcu_expedited(), broadcasting IPIs to all online non-idle CPUs
twice per device on every suspend/resume cycle.

When !vi->xdp_enabled, rq->xdp_prog is already NULL so virtnet_xdp_xmit()
returns -ENXIO without touching sq->vq.  Gating both calls on
vi->xdp_enabled avoids the expedited RCU IPIs for non-XDP devices.

[ ... ]

> @@ -5865,7 +5880,7 @@ static int virtnet_restore_up(struct virtio_device =
*vdev)
>  	struct virtnet_info *vi =3D vdev->priv;
>  	int err;
> =20
> -	err =3D init_vqs(vi);
> +	err =3D virtnet_setup_vqs(vi);
>  	if (err)
>  		return err;

[Severity: Low]
Can virtnet_setup_vqs() race with virtnet_xdp_drop() on vi->curr_queue_pair=
s?

virtnet_restore_up() calls virtnet_setup_vqs() before acquiring rtnl_lock()
while the device is still detached, and virtnet_set_affinity() reads
vi->curr_queue_pairs four times under only cpus_read_lock():

CPU0 (resume)                       CPU1 (XDP detach)
virtnet_restore_up()
  virtnet_setup_vqs()
    cpus_read_lock()
    virtnet_set_affinity()
      reads vi->curr_queue_pairs    rtnl_lock()
                                    virtnet_xdp_drop()
                                      vi->curr_queue_pairs -=3D xdp_qp
      reads vi->curr_queue_pairs    <-- data race

This triggers a KCSAN data race and can skew IRQ affinity and XPS mappings
if stride and stragglers are computed with the old queue count while the
loop uses the new one.

[ ... ]

>  	if (netif_running(vi->dev))
>  		err =3D virtnet_open(vi->dev);
> -	rtnl_unlock();
> -	if (err)
> +	if (err) {
> +		rtnl_unlock();
>  		goto err_destroy_pools;
> +	}

[Severity: Medium]
Can dropping rtnl_lock() before err_destroy_pools race free_unused_bufs()
with virtnet_xsk_pool_disable()?

If virtnet_open() fills earlier queues with XSK buffers via try_fill_recv()
and then fails on a later queue, releasing rtnl_lock() while the device is
still detached lets xp_release_deferred() run virtnet_xsk_pool_disable() in
the gap:

CPU0 (resume error)                 kworker (xp_release_deferred)
virtnet_restore_up()
  rtnl_lock()
  virtnet_open() -> try_fill_recv()
    queues XSK bufs into rq->vq
    fails on later queue
  rtnl_unlock()
                                    rtnl_lock()
                                    virtnet_xsk_pool_disable()
                                      rq->xsk_pool =3D NULL
                                      xsk_pool_dma_unmap()
err_destroy_pools:
  free_unused_bufs()
    virtnet_rq_unmap_free_buf()     <-- use-after-free

Depending on timing, virtnet_rq_unmap_free_buf() either calls
xsk_buff_free() on a torn-down pool or sees rq->xsk_pool =3D=3D NULL and pa=
sses
an xdp_buff_xsk pointer to page_pool_put_page() (since rq->page_pool is now
created even for XSK queues), corrupting memory.

err_destroy_pools also omits free_receive_bufs(vi), leaking any rq->pages
in big-packets mode.  Keeping rtnl_lock() held across remove_vq_common(vi)
on this error path fixes both.

[ ... ]

> @@ -6270,6 +6331,11 @@ static int virtnet_xdp_set(struct net_device *dev,=
 struct bpf_prog *prog,
> =20
>  static int virtnet_xdp(struct net_device *dev, struct netdev_bpf *xdp)
>  {
> +	/* Without virtqueues, a program or pool can only be removed */
> +	if (!netif_device_present(dev) &&
> +	    (xdp->command =3D=3D XDP_SETUP_PROG ? !!xdp->prog : !!xdp->xsk.pool=
))
> +		return -EBUSY;

[Severity: Low]
Does this ternary read the inactive xdp->xsk.pool union member for
unsupported BPF commands when the device is detached?

dev_xdp_bpf_op() dispatches XDP_SETUP_PROG_HW to ndo_bpf with xdp->flags set
to XDP_FLAGS_HW_MODE, which shares offset 0 of the netdev_bpf union with
xdp->xsk.pool.  While detached, virtnet_xdp() evaluates !!xdp->xsk.pool as
true and returns -EBUSY instead of falling through to -EINVAL.  Checking
!netif_device_present(dev) inside the XDP_SETUP_PROG and XDP_SETUP_XSK_POOL
cases avoids this.

[ ... ]

> @@ -6468,29 +6534,16 @@ static void virtnet_free_queues(struct virtnet_in=
fo *vi)
>  	kfree(vi->ctrl);
>  }
> =20
> -static void _free_receive_bufs(struct virtnet_info *vi)
> +static void free_receive_bufs(struct virtnet_info *vi)
>  {
> -	struct bpf_prog *old_prog;
>  	int i;
> =20
>  	for (i =3D 0; i < vi->max_queue_pairs; i++) {
>  		while (vi->rq[i].pages)
>  			__free_pages(get_a_page(&vi->rq[i], GFP_KERNEL), 0);
> -
> -		old_prog =3D rtnl_dereference(vi->rq[i].xdp_prog);
> -		RCU_INIT_POINTER(vi->rq[i].xdp_prog, NULL);
> -		if (old_prog)
> -			bpf_prog_put(old_prog);
>  	}
>  }

[Severity: Medium]
Can removing the bpf_prog_put() loop here leak vi->max_queue_pairs
references to the attached bpf_prog on virtnet_remove()?

During virtnet_remove(), netif_device_present(vi->dev) is still true when
unregister_netdev() -> dev_xdp_uninstall() calls virtnet_xdp_set(dev, NULL,
NULL).  If virtnet_set_queues() fails (for example on surprise removal or a
broken control virtqueue), virtnet_xdp_set() restores old_prog into every
vi->rq[i].xdp_prog and returns an error.

dev_xdp_uninstall() only warns and continues unregistering, after which
virtnet_free_queues() frees vi->rq without releasing those references.
Relocating the fallback bpf_prog_put() cleanup to virtnet_free_queues()
avoids the leak.

[ ... ]

> @@ -6692,6 +6743,27 @@ static int virtnet_alloc_queues(struct virtnet_inf=
o *vi)
>  	return -ENOMEM;
>  }
> =20
> +static int virtnet_setup_vqs(struct virtnet_info *vi)
> +{
> +	int ret, i;
> +
> +	ret =3D virtnet_find_vqs(vi);
> +	if (ret)
> +		return ret;

[Severity: High]
Can recreating the virtqueues in virtnet_setup_vqs() cause a heap
out-of-bounds write into rq->xsk_buffs on resume?

If an RX ring was shrunk via ethtool -G before binding an AF_XDP zero-copy
pool, virtnet_xsk_pool_enable() allocates rq->xsk_buffs for that smaller
vring size.  After suspend deletes the virtqueues, virtnet_find_vqs()
recreates rq->vq at the hardware default vring size while keeping the
smaller rq->xsk_buffs.

virtnet_restore_up() then calls virtnet_open() -> try_fill_recv() ->
virtnet_add_recvbuf_xsk(), which passes the larger rq->vq->num_free to
xsk_buff_alloc_batch(pool, xsk_buffs, rq->vq->num_free).  When the fill
queue has more entries than the shrunk ring size, xp_alloc_new_from_fq()
writes xdp_buff pointers past the end of rq->xsk_buffs.

> +
> +	/* A new virtqueue has no interrupt coalescing */
> +	for (i =3D 0; i < vi->max_queue_pairs; i++) {
> +		memset(&vi->rq[i].intr_coal, 0, sizeof(vi->rq[i].intr_coal));
> +		memset(&vi->sq[i].intr_coal, 0, sizeof(vi->sq[i].intr_coal));
> +	}

[Severity: Medium]
Does zeroing vi->sq[i].intr_coal here break the invariant with
vi->sq[i].napi.weight on devices with VIRTIO_NET_F_VQ_NOTF_COAL?

virtnet_probe() sets vi->sq[i].intr_coal.max_packets =3D 1 whenever
vi->sq[i].napi.weight is non-zero, and this patch preserves
sq[i].napi.weight across suspend.  Zeroing sq[i].intr_coal leaves
tx_max_coalesced_frames at 0 while TX NAPI is enabled, so later per-queue
ethtool coalescing updates fail with -EBUSY while IFF_UP or silently clear
sq[queue].napi.weight to 0 when the interface is down.

The device-wide vi->intr_coal_rx and vi->intr_coal_tx fields are also left
stale relative to the reset device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227022852.1228=
6-1-yanhaishuang@cmss.chinamobile.com?part=3D3
