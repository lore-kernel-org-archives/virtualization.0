Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095951;
	b=roaVNtOD7fP3r/T758OawgNEUZpEIdepu1F+5+A/pSR+g2xRxC17DayNnYjKGMQKd9sq
	 22SqNCKlvydG39cT3MhfM+BX555+AFgstLfcbPqxWtnYMjdtxaBdFvNPc74rq8WE8PlD6
	 b1WpYHzVDrDwPxbRljkhUn9ol9Ltc5U4hRbjHGgBVbTQPPNXlnzADsvULSerr5y3sZ7xu
	 fSb3JuCDJD99dNP7PmMoQYDo/kYjc5esEkGD3RBrHpk9fWsbr1mlSY/bgx9cu+N2KFp0X
	 7QZka0XtMCN8JaWs/itNw8JI+3KajVTd7io9sOPnyHSeywWAcPgVuL1sMPKx3wKLfkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095951;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hE8uG0AP02qzezBfxD5Enj+Pi4/DQ1dAvXUbFVfgA2g=;
	b=JDNkvQcl9tAKZAMTAWVOEY6A4WtYubOIMsq9z+nd34nK2q+n09kFt5gFQrLWJQYHM8CS
	 9ICjmkaz8eR5DcZEn00aLxsxhpSgrQURN0SnY05VloyjwzCcu949Dz9wYplulnrlH8KxV
	 wp8chakR91meH6obYl1equOpr7pC6Ui23omY3iaMAGrMaeTxGaA9G8oumNoGrgLCmPiO2
	 B0v+hzvCHf5OBaNDPq31ivX/kOAa2335vG5ngqTFXu+AKDIYX9mAsv0XjR3Az5kb4Ryw1
	 HQ04Plgin5A5u18iEmh/cfyINARmDF8kwd+We/FNZfUSdBsZ6CWCt8dyQZexyXzY14Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fljH5gD2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBBC606A31A
	for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 17:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fljH5gD2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB0CF1F00936;
	Sat, 12 Dec 2026 17:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797095951;
	bh=hE8uG0AP02qzezBfxD5Enj+Pi4/DQ1dAvXUbFVfgA2g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fljH5gD2Sj3I0q3vU66su4xC4VjUjVRGuDzk7c463UcijJgonI2X4XGaXi0EBqkk8
	 qTDJT+ZkOR9HN4AX4pFEc9bxf3ytRrPBNx3K7Adg00TTuN3tIIUZ99+bpEpH8YLdoj
	 1lMcrfF6pL5AQ27bkw8kBqHbo9O5eO5nSNvGSKWFjBgISCks4RYbcCsBx+sZMxyfiN
	 NBViLIzRhjbVQ2bgV4comTiaHh1vs2d7jzt5apQ16lVd/gDv/Cx5Ehe+t48jIpeFKU
	 iLpui+maHgOi17G5SD04E1VvrvO8L5NzhyLjXR2IH6WPnt+hDyUeiVL7Wesx+Yv5NV
	 oNPY7hDMyysPQ==
Message-ID: <sashiko-outbox-265829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] virtio_net: fix teardown and queue access after a
 failed restore
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaming Fan" <fan.jiaming@hotmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <OS3PR01MB102512C2F298436B17F7BBEEDE7532@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <OS3PR01MB102512C2F298436B17F7BBEEDE7532@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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
Date: Sat, 12 Dec 2026 17:19:10 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] virtio_net: virtnet_xdp() detach while !vi->rq leaves stale
  driver XDP state
- [Medium] virtio_net: TX queues stay stopped after failed restore,
  down, restore, up
- [Medium] virtio_net: vi->rq loaded before presence check in
  virtnet_xdp_xmit()
- [Medium] virtio_net: virtnet_close() skips cleanup before
  netif_device_attach()
--

commit 57bc9a57c6701a02b6161b6784f531d1fe0a201d
Author: Jiaming Fan <fan.jiaming@hotmail.com>

virtio_net: fix teardown and queue access after a failed restore

This patch treats a detached netdev as already torn down in freeze, remove,
and close, and clears vi->rq, vi->sq, and vi->ctrl when freed so callbacks
on a detached device avoid accessing freed queues.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 1cd64f9e12e74..5372e226070b0 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -1638,6 +1638,9 @@ static int virtnet_xdp_xmit(struct net_device *dev,
>  	int ret;
>  	int i;
> =20
> +	if (!netif_device_present(dev))
> +		return -ENXIO;
> +
>  	/* Only allow ndo_xdp_xmit if XDP is loaded on dev, as this
>  	 * indicate XDP resources have been successfully allocated.
>  	 */

[Severity: Medium]
Can virtnet_xdp_xmit() still dereference a NULL rq if virtnet_restore_up()
attaches the device concurrently?

rq is initialized from vi->rq at the top of virtnet_xdp_xmit(), before the
netif_device_present(dev) check.  During dpm_resume(), another already
resumed interface can redirect XDP frames here in NAPI softirq context,
because freeze leaves IFF_UP and NETDEV_XDP_ACT_NDO_XMIT set and
xdp_ok_fwd_dev() does not check netif_device_present():

CPU0                                 CPU1
virtnet_restore_up()                 bq_xmit_all() -> virtnet_xdp_xmit()
  ...                                  rq =3D vi->rq;  /* observes NULL */
  init_vqs()  /* sets vi->rq */
  netif_device_attach(vi->dev)
                                       if (!netif_device_present(dev))
                                         /* passes */
                                       rcu_access_pointer(rq->xdp_prog)
                                         <-- NULL pointer dereference

Even if the vi->rq load is moved after the presence check,
netif_device_present() uses unordered test_bit().  Pairing with
netif_device_attach() needs read-side ordering (such as smp_rmb() or
test_bit_acquire()) before READ_ONCE(vi->rq) and a NULL check on rq.

[ ... ]

> @@ -3855,6 +3861,9 @@ static int virtnet_close(struct net_device *dev)
>  	struct virtnet_info *vi =3D netdev_priv(dev);
>  	int i;
> =20
> +	if (!netif_device_present(dev))
> +		return 0;
> +
>  	/* Prevent the config change callback from changing carrier
>  	 * after close
>  	 */

[Severity: Medium]
Do TX queues stay permanently stopped if an interface is brought down after
a failed restore, restored on a second cycle, and then brought back up?

When virtnet_freeze_down() calls netif_device_detach() on a running device,
netif_tx_stop_all_queues() sets __QUEUE_STATE_DRV_XOFF on every TX queue.
After a failed restore, bringing the link down clears __LINK_STATE_START
without clearing __QUEUE_STATE_DRV_XOFF, and this early return skips close.

On a subsequent successful restore, virtnet_restore_up() skips
virtnet_open() and netif_device_attach() skips netif_tx_wake_all_queues()
because netif_running() is false.  When the link is later brought up,
virtnet_open() never calls netif_tx_start_all_queues() or
netif_tx_wake_all_queues().  With TX NAPI disabled (sq->napi.weight =3D=3D =
0),
neither virtnet_napi_tx_enable() nor virtnet_poll_cleantx() wakes the
queues, leaving outbound traffic stalled and hitting TX timeouts.

[Severity: Medium]
Will this early return skip NAPI and XDP cleanup if virtnet_close() races
with virtnet_restore_up() before netif_device_attach()?

In virtnet_restore_up(), virtnet_open() enables queue pairs and registers
xdp_rxq_info under rtnl_lock(), then releases rtnl_lock() before calling
netif_device_attach().  Because netns_wq is not WQ_FREEZABLE, cleanup_net()
can close a device in a dying namespace during that window:

CPU0                                 kworker (netns_wq)
virtnet_restore_up()                 cleanup_net()
  rtnl_lock()                          ...
  virtnet_open(vi->dev)                __dev_change_net_namespace()
  rtnl_unlock()                          rtnl_lock()
                                         netif_close(dev)
                                           virtnet_close(dev)
                                             !netif_device_present() -> 0
                                             <-- skips teardown
                                           clears IFF_UP
                                         rtnl_unlock()
  netif_device_attach(vi->dev)

The device ends up down with NAPIs still enabled and xdp_rxq_info still
registered.  Bringing the interface back up then hits a BUG_ON in
napi_enable_locked() when napi_enable() runs on an already enabled NAPI.

[ ... ]

> @@ -6188,10 +6201,16 @@ static int virtnet_xdp_set(struct net_device *dev=
, struct bpf_prog *prog,
> =20
>  static int virtnet_xdp(struct net_device *dev, struct netdev_bpf *xdp)
>  {
> +	struct virtnet_info *vi =3D netdev_priv(dev);
> +
>  	switch (xdp->command) {
>  	case XDP_SETUP_PROG:
> +		if (!vi->rq)
> +			return xdp->prog ? -ENODEV : 0;
>  		return virtnet_xdp_set(dev, xdp->prog, xdp->extack);
>  	case XDP_SETUP_XSK_POOL:
> +		if (!vi->rq)
> +			return xdp->xsk.pool ? -ENODEV : 0;
>  		return virtnet_xsk_pool_setup(dev, xdp);
>  	default:
>  		return -EINVAL;

[Severity: Medium]
Does returning 0 on XDP_SETUP_PROG detach while !vi->rq leave driver XDP
state permanently out of sync with the core netdev state?

During freeze, _free_receive_bufs() drops the vi->rq[i].xdp_prog references
but leaves vi->xdp_enabled, vi->xdp_queue_pairs, and redirect-target XDP
features set.  Returning 0 here lets dev_xdp_install() clear the core XDP
program without ever invoking ndo_bpf for detach again.

After a subsequent restore, stale vi->xdp_enabled permanently blocks
toggling NETIF_F_GRO_HW in virtnet_set_features() with -EBUSY, and stale
vi->xdp_queue_pairs causes is_xdp_raw_buffer_queue() to misclassify active
TX queues and skip them in virtnet_poll_tx() and virtnet_poll_cleantx().
Clearing vi->xdp_enabled, vi->xdp_queue_pairs, and the redirect-target
feature before returning 0 would keep driver state consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/OS3PR01MB102512C2F2=
98436B17F7BBEEDE7532@OS3PR01MB10251.jpnprd01.prod.outlook.com?part=3D1
