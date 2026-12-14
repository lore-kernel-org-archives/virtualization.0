Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230015;
	b=IlCLQOEWQ9SwcHnAFa0InlHMfp6+iyqfHPoB/wHagFbeZtEVQQR3CNfb8XOyOpM7gMmD
	 /n6fbuO1A6Y4Xi6yZKPMZQqI09jQomAEOuKEwBbsuRH/aC/z2kvRjdHqzM/4WPdPDpDVd
	 5csSee7YvvFPVySi7nl+YWJvflXW7nveVCWmaXODFdRrZ8kyjb7+3VUVUFBOVRTHYudSy
	 xHDNAJOZZ4SaT4sbinaAhb+NyBeLN40ygsSNYqFKZEhvOYorsTAaYjtIgR0wr9H4VAbNs
	 vL7FaAM0XxLBIVG/KT/F9gjWRUYZuxjtbARy0oeU6i5UAKxJvlE/MNbCblxZqmpnt2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xb1sKDa9sXLeB7G8jhkoh83OnrMMQifD14V6s3yzi78=;
	b=Ob49tRw+GSh9o2FxUza5LMHE9TqSdRrhYTuOzMghXzuId+Ni6VEMR4JbEAst00TryXFb
	 bNZlqADuBumzadGXu/l/NvZ6CA7jkkiz0GsUkQmQT0ZFr9UUvsqKBr8agMrI/BkqnR4GW
	 sdfQwjyiwFo6/00+fAdTXHjOjOPYwaDvsl2gb9E5l4kC2dWG5+bYTAgYvyjAPfcoNmm/3
	 Uff1uhkI+UH7BhFQBb7Fz6pof7lIavm89w/Z7dJwiDutXA93l07lM0Sf+XgOHL1zeQCWd
	 7na1rmiR10yyo0xD0R2PoXr7VpILC1CIElmKURMUr4ABohCdg4uIEShAau6ZhamZK+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OR8g0p0B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C116606A33B
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 06:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OR8g0p0B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E86481F01564;
	Mon, 14 Dec 2026 06:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230014;
	bh=Xb1sKDa9sXLeB7G8jhkoh83OnrMMQifD14V6s3yzi78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OR8g0p0ByHtc5MuuYapDt/AxFhYrnalPGTotqWZxCjhXvzuiVVyMQr824Yh26fMyC
	 PuFzRe3q+7X6rk02N/5P0lpPBq21ZWa+fC7XyGw0Qb4XEPE/C+/eDjQhahOHQZx5qF
	 ZVHYc7CyW0RD1z2f5QZYXlvrRCvGTU5KAXhLdItI/xI981Blz6YcsKEqCkztfLHrBC
	 GMRr8Jh8Ta4b8EeETlMHpbGSpSPbDKWN7fOw1GFJbhbyF/nCoGhpZopiCfhbB8DboD
	 wlgLnxpQ54t8H2FLKQh+2EJT3Izh8fOnSrj4Srhq5z38wpzLSyQgbVekHgXl9w5ABb
	 z8wyyanPP2AqA==
Message-ID: <sashiko-outbox-267912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] virtio_net: fix teardown and queue access after
 a failed restore
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaming Fan" <fan.jiaming@hotmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <OS3PR01MB10251117FA7F17F9A35C844D4E7512@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <OS3PR01MB10251117FA7F17F9A35C844D4E7512@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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
Date: Mon, 14 Dec 2026 06:33:32 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] virtio_net: virtnet_stats() UAF and data race with queue free
  and alloc
- [High] virtio_net: mergeable_rx_buffer_size_show() races locklessly
  with vq teardown
- [High] virtio_net: RTNL callbacks and CVQ race with unlocked
  freeze/restore queue ops
- [Medium] virtio_net: virtnet_xdp() leaks XSK DMA maps and buffers when
  vi->rq is NULL
- [Medium] virtio_net: virtnet_xdp() detach on NULL vi->rq leaves stale
  XDP state
--

commit c77a804fdf954ff238a592101c90f93bf25736fe
Author: Jiaming Fan <fan.jiaming@hotmail.com>

virtio_net: fix teardown and queue access after a failed restore

This commit treats a detached netdev as already torn down in freeze, remove,
and close, holds RTNL across detach and attach, starts stopped TX queues on
restore when the netdev is down, and clears vi->rq, vi->sq, and vi->ctrl on
free while checking them in callbacks.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 1cd64f9e12e74..e1f2ddb4f1105 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -3616,6 +3634,9 @@ static bool virtnet_send_command_reply(struct virtn=
et_info *vi, u8 class, u8 cmd
>  	/* Caller should know better */
>  	BUG_ON(!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_VQ));
> =20
> +	if (!vi->ctrl)
> +		return false;
> +
>  	mutex_lock(&vi->cvq_lock);
>  	vi->ctrl->status =3D ~0;
>  	vi->ctrl->hdr.class =3D class;

[Severity: High]
Can RTNL callbacks and virtnet_send_command_reply() race with
remove_vq_common() and init_vqs() and trigger a use-after-free on vi->ctrl,
vi->cvq, or the queue arrays?

CPU0                              CPU1
virtnet_freeze()
  virtnet_freeze_down()
    rtnl_lock()
    netif_device_detach()
    rtnl_unlock()
                                  netdev_nl_qstats_get_dumpit()
                                    virtnet_get_queue_stats_rx()
                                      if (!vi->rq) /* non-NULL */
                                      virtnet_get_hw_stats()
                                        virtnet_send_command_reply()
                                          if (!vi->ctrl) /* non-NULL */
  remove_vq_common()
    virtnet_del_vqs()
      del_vqs() /* frees cvq */
      virtnet_free_queues()
        kfree(vi->rq)
        kfree(vi->ctrl)
        vi->ctrl =3D NULL
                                          mutex_lock(&vi->cvq_lock)
                                          vi->ctrl->status =3D ~0;
                                            <-- use-after-free

virtnet_freeze_down() drops rtnl_lock() before remove_vq_common() runs, and
virtnet_send_command_reply() checks vi->ctrl outside cvq_lock while
virtnet_free_queues() never clears vi->cvq.  An unprivileged
NETDEV_CMD_QSTATS_GET dump can pass the !vi->rq and !vi->ctrl checks and
then write to freed vi->ctrl, submit to freed vi->cvq, or read freed
vi->rq/vi->sq stats after sleeping in virtnet_get_hw_stats().

During virtnet_restore_up(), init_vqs() likewise runs before rtnl_lock() and
allocates vi->ctrl, vi->sq, and vi->rq before virtnet_find_vqs() populates
vi->cvq and the queue vqs, so concurrent virtnet_get_queue_stats_{rx,tx}(),
virtnet_xdp(), or virtnet_set_features() calls can hit the dangling vi->cvq
or a NULL rq->vq/sq->vq.

Gating these RTNL callbacks on netif_device_present(dev) serializes them
against remove_vq_common() and init_vqs().

> @@ -3721,7 +3742,7 @@ static void virtnet_stats(struct net_device *dev,
>  	unsigned int start;
>  	int i;
> =20
> -	for (i =3D 0; i < vi->max_queue_pairs; i++) {
> +	for (i =3D 0; vi->rq && i < vi->max_queue_pairs; i++) {
>  		u64 tpackets, tbytes, terrors, rpackets, rbytes, rdrops;
>  		struct receive_queue *rq =3D &vi->rq[i];
>  		struct send_queue *sq =3D &vi->sq[i];

[Severity: High]
Can virtnet_stats() read freed vi->rq and vi->sq memory during freeze or
restore?

CPU0                              CPU1
virtnet_free_queues()
  synchronize_net()
                                  dev_seq_printf_stats()
                                    rcu_read_lock()
                                    virtnet_stats()
                                      if (vi->rq) /* non-NULL */
  kfree(vi->rq)
  kfree(vi->sq)
  vi->rq =3D NULL
  vi->sq =3D NULL
                                      u64_stats_fetch_begin(&sq->stats...)
                                        <-- use-after-free

Reading /proc/net/dev invokes virtnet_stats() under rcu_read_lock() without
RTNL.  Because virtnet_free_queues() calls synchronize_net() and kfree()
before clearing vi->rq and vi->sq, a concurrent reader can observe non-NULL
pointers and copy freed slab memory into stats returned to unprivileged
userspace (or loop forever in u64_stats_fetch_begin() on 32-bit kernels if
reallocated memory has bit 0 set at the seqcount offset).

During restore, virtnet_alloc_queues() also publishes vi->rq without
ordering against vi->sq and before u64_stats_init() runs, so a concurrent
reader can observe an uninitialized syncp or a NULL vi->sq on weakly ordered
CPUs.

Clearing vi->rq and vi->sq before synchronize_net() and checking
virtnet_present(dev) in virtnet_stats() avoids both races.

[ ... ]

> @@ -6188,10 +6222,16 @@ static int virtnet_xdp_set(struct net_device *dev=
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

[Severity: Medium]
Does returning 0 here on XDP program detach leave stale driver XDP state in
virtnet_info?

If an XDP program was attached before hibernation and detached while vi->rq
is NULL after a failed restore, returning 0 lets dev_xdp_install() clear
dev->xdp_state without clearing vi->xdp_enabled, vi->xdp_queue_pairs, or the
redirect-target XDP feature.  After a later restore, vi->xdp_enabled
permanently blocks toggling NETIF_F_GRO_HW in virtnet_set_features(), and
non-zero vi->xdp_queue_pairs causes is_xdp_raw_buffer_queue() to skip active
TX queues in virtnet_poll_tx() and check_sq_full_and_disable().

>  	case XDP_SETUP_XSK_POOL:
> +		if (!vi->rq)
> +			return xdp->xsk.pool ? -ENODEV : 0;
>  		return virtnet_xsk_pool_setup(dev, xdp);
>  	default:
>  		return -EINVAL;

[Severity: Medium]
Does returning 0 here on XSK pool teardown leak DMA mappings and per-queue
XSK allocations?

During freeze, remove_vq_common() frees vi->rq and vi->sq without disabling
bound AF_XDP zero-copy pools, leaking rq->xsk_buffs and leaving pool->rxq
pointing to freed vi->rq memory, sq->xsk_hdr_dma_addr mapped, and UMEM pages
DMA-mapped.  When restore fails and the AF_XDP socket later closes (or the
device is unbound), xp_disable_drv_zc() calls ndo_bpf(XDP_SETUP_XSK_POOL,
pool=3DNULL) expecting the driver to call xsk_pool_dma_unmap(); returning 0
silently skips that cleanup while xp_release_deferred() unpins the UMEM
pages and frees the pool with active DMA mappings still in place.

[ ... ]

> @@ -6646,6 +6691,8 @@ static ssize_t mergeable_rx_buffer_size_show(struct=
 netdev_rx_queue *queue,
>  	struct ewma_pkt_len *avg;
> =20
>  	BUG_ON(queue_index >=3D vi->max_queue_pairs);
> +	if (!vi->rq)
> +		return -ENODEV;
>  	avg =3D &vi->rq[queue_index].mrg_avg_pkt_len;
>  	return sprintf(buf, "%u\n",
>  		       get_mergeable_buf_len(&vi->rq[queue_index], avg,

[Severity: High]
Can mergeable_rx_buffer_size_show() race with freeze or restore and hit a
NULL pointer dereference or use-after-free on rq->vq or vi->rq?

CPU0                              CPU1
virtnet_restore_up()
  init_vqs()
    virtnet_alloc_queues()
      vi->rq =3D kzalloc_objs(...)
                                  rx_queue_attr_show()
                                    mergeable_rx_buffer_size_show()
                                      if (!vi->rq) /* non-NULL */
                                      get_mergeable_buf_len()
                                        rq->vq->vdev->priv
                                          <-- NULL dereference
    virtnet_find_vqs()
      vi->rq[i].vq =3D vqs[...]

The mergeable_rx_buffer_size sysfs attribute is world-readable and
rx_queue_attr_show() invokes mergeable_rx_buffer_size_show() without RTNL,
netdev_lock, or rcu_read_lock().  get_mergeable_buf_len() unconditionally
dereferences rq->vq->vdev->priv, so a read during virtnet_find_vqs() hits a
NULL rq->vq.

During freeze, virtnet_del_vqs() frees rq->vq before virtnet_free_queues()
runs, and virtnet_free_queues() frees vi->rq before setting it to NULL
without synchronizing against non-RCU sysfs readers, causing a
use-after-free on rq->vq or vi->rq.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/OS3PR01MB10251117FA=
7F17F9A35C844D4E7512@OS3PR01MB10251.jpnprd01.prod.outlook.com?part=3D1
