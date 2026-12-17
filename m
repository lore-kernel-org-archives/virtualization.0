Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506770;
	b=DvVUF9JUZK4+NRv61DV6joGXL5EQA2cUlF5DQWr1rP2ov3kBWdtx2k0//vvhxUdRyNCW
	 3mcc3FzWIYsJc2ADyQ6L9pwtt/b3/rOsQzB60p6DXRFexWrUUKo4VNLPzE7kPJT0NBDNH
	 Z6pL7HNAsbVA2Fr4Z0bBh/OoR8B4WflwT2UcRQBm3Gcyr3FdD2xg8l+IvxJlESug24WgD
	 5D3y3wBE0iTKg9ANEZ7Nrg65OxvSnPyIWHg1DDD1pFchNp98cD228XMxrexNR8BkJlc6M
	 9VyiF5x/rYz1XpAsWNl5fiN0CEV9zWoKW57dnbxQkdX2sSWK+IWxRaKUOCCzyUNsvWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506770;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lsCWeps/OoEwAQnpfmx/i86TiG8QK41qyn7AiJ1mBH4=;
	b=jtHwbAZ2GNx9DEq7fDd/KyIZBSrbLzb39igsEWURMjoStRyMVKV8bfElrvWSai7rF3e6
	 bNQ+cO/3ohSIm52zpopUs4XRjWbKQrWfEf0awh7Meh1DQBoA4Dz2gu5fMpAY0EIx5NOqW
	 MxLZs6MffWUTY/kmjta3i+/utNNh9IqamCgWdjHEvUukdfU/aP10acOIP509dM8PYwZJg
	 KpDmz0jgc44UXMWGOW0kd8UUbbxDk/DnmncJy8Rqr4HQ9NzWWm28hNmTE+lDtD192fIEp
	 s9KhpBMC+wkbdtpbK//iq4Pnf7eFxc47ddmpeyHEtkZFENZu3DhGm0xuDsopJVpkMVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/+AWcA7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60491606A6B4;
	Thu, 17 Dec 2026 11:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/+AWcA7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05A4E1F01566;
	Thu, 17 Dec 2026 11:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506770;
	bh=lsCWeps/OoEwAQnpfmx/i86TiG8QK41qyn7AiJ1mBH4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=a/+AWcA7b8Yi90d/Shntn3SJFS19QIJkKww0UFpmvwY//9J8vDsOOESYXiUSqzJPy
	 6B5GQ4+cZhAHGMNNdZ+kteSr50aKDW/8c8R7Wl8+PN4pHGQ6FlGhMp+dhZyPmI1YPC
	 eug/21hO4PzSyQLIDFTGR4oj7VM3R9+2UxFCwoCqanuoZ4nVapli2U7b1kzHd68qxy
	 Ok+N0Qjw5EJSw/s5RJrOSGDKgPF3y4kiGE780kjHnIeDrGnhVbkcfsaR+xved2RchF
	 +v6P9W9QnjxnaYRKvdH8RugQuO9BCss4OqkpZePGPEsu287xNJbsav5qxEthAo0QcA
	 HUX5bw3I2iqXQ==
Subject:
 Re: [PATCH net v3 3/3] virtio_net: keep the XDP program across suspend
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowangio@gmail.com,
 eperezma@redhat.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, virtualization@lists.linux.dev,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 17 Dec 2026 11:26:08 +0000
Message-ID: <179750676860.3147.16196737272102296217@kernel.org>
In-Reply-To: <20261214082314.15115-4-yanhaishuang@cmss.chinamobile.com>
References: <20261214082314.15115-4-yanhaishuang@cmss.chinamobile.com>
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

Critical: 0 · High: 0 (3) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new 'suspended' guard in virtnet_xdp_set()
  (drivers/net/virtio_net.c, around lines 6153-6166) tests…
- [Medium] virtnet_freeze() takes its snapshot of the XDP program under
  one rtnl critical section (`vi->frozen_xdp_prog =…

Pre-existing issues:
- [High] This problem was not introduced by this patch, but it is the
  AF_XDP-pool counterpart of the bug the patch fixes.
- [High] This problem was not introduced by this patch, but
  remove_vq_common() (drivers/net/virtio_net.c ~7294-7315) tears down…
- [High] This problem was not introduced by this patch, but after
  remove_vq_common() completes (during freeze, or permanently after a…

--

virtio_net: keep the XDP program across suspend

This patch keeps a reference to the attached XDP program across
virtnet_freeze() and virtnet_restore(). It reinstalls the program on all
receive queues before the device is reopened. While suspended, a detach
drops the kept program and an attach is refused, and the restore error
paths release the program.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 2e854fd7f8b74..769b2a3c3c81f 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -5844,12 +5875,13 @@ static int virtnet_restore_up(struct virtio_device *vdev)
>  
>  	virtnet_send_mac_address(vi, vi->dev->dev_addr);
>  	virtnet_restore_vlans(vi);
> +	virtnet_restore_xdp(vi);

[Severity: High]
This isn't a bug introduced by this patch. Since this now reinstalls the
XDP program, though, what happens to an AF_XDP zero-copy pool bound to
one of these queues?

init_vqs()->virtnet_alloc_queues() reallocates vi->rq and vi->sq zeroed.
That loses rq->xsk_pool, sq->xsk_pool, rq->xsk_buffs and the
xsk_rxq_info registration.

The pool's rxq pointer, set by
xsk_pool_set_rxq_info(pool, &rq->xsk_rxq_info), still points into the
old, freed vi->rq. Nothing on the restore path binds the pool again, but
the core and the AF_XDP socket still treat it as bound.

After resume, virtnet_poll_tx() no longer calls virtnet_xsk_xmit()
because sq->xsk_pool is NULL. try_fill_recv() fills from the page pool,
so AF_XDP traffic stops without any error.

When the socket is later closed:

xp_release_deferred()
  xp_clear_dev()
    xp_disable_drv_zc()
      virtnet_xdp(XDP_SETUP_XSK_POOL, pool = NULL)
        virtnet_xsk_pool_disable()
          pool = rq->xsk_pool;      /* now NULL */
          ...
          xsk_pool_dma_unmap(pool, 0);
            xp_dma_unmap()          /* reads pool->dma_pages */

Can this oops in xp_dma_unmap()? Before that there is also a WARN in
xdp_rxq_info_unreg_mem_model(). The real pool's DMA mapping and the old
rq->xsk_buffs also look like they are leaked.

In AF_XDP setups the program restored here usually redirects into an
XSKMAP. Should the pool binding also be restored or invalidated? The
commit message doesn't mention it.

>  
>  	if (netif_running(vi->dev))
>  		err = virtnet_open(vi->dev);
>  	rtnl_unlock();
>  	if (err)
> -		goto err_destroy_pools;
> +		goto err_free_bufs;
>  
>  	netif_tx_lock_bh(vi->dev);
>  	netif_device_attach(vi->dev);
> @@ -5858,7 +5890,10 @@ static int virtnet_restore_up(struct virtio_device *vdev)
>  	enable_rx_mode_work(vi);
>  	return 0;
>  
> -err_destroy_pools:
> +err_free_bufs:
> +	/* Drop the XDP program first, so ndo_xdp_xmit() stops using the queues */
> +	free_receive_bufs(vi);
> +	synchronize_net();

[Severity: High]
This is a pre-existing issue. Does dropping the program here still stop
ndo_xdp_xmit() from using the queues once virtnet_del_vqs() has run?

virtnet_free_queues() frees the arrays and leaves the pointers
dangling:

virtnet_free_queues() {
	...
	synchronize_net();

	kfree(vi->rq);
	kfree(vi->sq);
	kfree(vi->ctrl);
}

Neither freeze nor these restore error paths call
xdp_features_clear_redirect_target(). IFF_UP also stays set, because
virtnet_freeze_down() calls virtnet_close() directly instead of
dev_close().

__xdp_enqueue() in kernel/bpf/devmap.c only checks
NETDEV_XDP_ACT_NDO_XMIT and xdp_ok_fwd_dev(). So a devmap XDP_REDIRECT
from another device still reaches:

virtnet_xdp_xmit() {
	struct receive_queue *rq = vi->rq;
	...
	xdp_prog = rcu_access_pointer(rq->xdp_prog);
	if (!xdp_prog)
		return -ENXIO;
	...
}

Can this read freed memory through vi->rq? If the memory has been reused
and is non-NULL at that offset, the code goes on to use freed send queue
structures through virtnet_xdp_get_sq(), the txq lock,
virtnet_free_old_xmit() and virtqueue_add_outbuf().

This can happen during suspend, when a device that redirects into this
one is frozen after it (dpm_suspend walks in reverse registration
order). After any failed restore, the condition is permanent.

>  	virtio_reset_device(vdev);
>  	free_unused_bufs(vi);
>  	virtnet_destroy_page_pools(vi);

[ ... ]

> @@ -6111,6 +6150,21 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>  	u16 xdp_qp = 0, curr_qp;
>  	int i, err;
>  
> +	/* Suspended: the queues are gone, only forget the program */
> +	if (vi->frozen_xdp_prog) {
> +		if (prog) {
> +			NL_SET_ERR_MSG_MOD(extack, "Device is suspended");
> +			return -EBUSY;
> +		}
> +		virtnet_put_frozen_xdp(vi);

[Severity: Medium]
The comment says the queues are gone, and the commit message says attach
is refused while suspended. The guard, however, tests
vi->frozen_xdp_prog, not whether the queues exist. Are there states
where the queues are freed but frozen_xdp_prog is NULL?

There seem to be several:

- virtnet_freeze() always calls remove_vq_common(), but only sets
  frozen_xdp_prog when rq[0].xdp_prog was non-NULL.

- This detach branch calls virtnet_put_frozen_xdp() while the device is
  still frozen, which turns the guard off for any later call.

- After a failed restore, err_put_xdp drops the program, and
  err_free_bufs runs after virtnet_restore_xdp() has already consumed
  it. The virtnet_cpu_notif_add() failure path in virtnet_restore() also
  calls virtnet_freeze_down() and remove_vq_common() again.

In each failed-restore case, vi->xdp_enabled, vi->xdp_queue_pairs, the
redirect target xdp_features and dev->xdp_state[].prog all stay set.

In those states, an XDP attach or detach takes the normal path. That
includes dev_xdp_uninstall() from unregister_netdevice_many_notify() in
virtnet_remove(). The normal path starts with:

	old_prog = rtnl_dereference(vi->rq[0].xdp_prog);

That line reads the freed vi->rq. It is followed by
virtnet_rx_pause_all(), virtnet_set_queues() over the freed vi->ctrl and
cvq, and rcu_assign_pointer(vi->rq[i].xdp_prog, ...).

dev_xdp_install() and dev_xdp_attach() in net/core/dev.c don't check
netif_device_present(), so nothing earlier blocks these calls.
XDP_SETUP_XSK_POOL in virtnet_xdp() goes to virtnet_xsk_pool_setup()
with no suspended check at all.

The failed-restore use-after-free also existed before this patch, which
had no guard at all. The new guard doesn't cover it, though. The
frozen-window cases need userspace running during device freeze, which
only seems possible with CONFIG_SUSPEND_FREEZER=n on powerpc.

Would a separate "queues torn down" state work better? It would be set
at freeze, cleared only after a successful restore, and checked for
every ndo_bpf command. That would match what the comment and the commit
message describe.

> +		vi->curr_queue_pairs -= vi->xdp_queue_pairs;
> +		vi->xdp_queue_pairs = 0;
> +		netif_set_real_num_rx_queues(dev, vi->curr_queue_pairs);
> +		xdp_features_clear_redirect_target(dev);
> +		vi->xdp_enabled = false;
> +		return 0;
> +	}

[ ... ]

> @@ -7287,6 +7342,14 @@ static __maybe_unused int virtnet_freeze(struct virtio_device *vdev)
>  
>  	virtnet_cpu_notif_remove(vi);
>  	virtnet_freeze_down(vdev);
> +
> +	/* remove_vq_common() drops the XDP program, keep it for restore */
> +	rtnl_lock();
> +	vi->frozen_xdp_prog = rtnl_dereference(vi->rq[0].xdp_prog);
> +	if (vi->frozen_xdp_prog)
> +		bpf_prog_inc(vi->frozen_xdp_prog);
> +	rtnl_unlock();

[Severity: Medium]
The snapshot is taken in one rtnl section, but the program is removed
later in a separate one:

remove_vq_common()
  virtio_reset_device()          /* no rtnl */
  free_unused_bufs()             /* no rtnl */
  free_receive_bufs()
    rtnl_lock()
    _free_receive_bufs()
      RCU_INIT_POINTER(vi->rq[i].xdp_prog, NULL);
      bpf_prog_put(old_prog);

Suppose an XDP_SETUP_PROG arrives between the rtnl_unlock() here and the
rtnl_lock() in free_receive_bufs(), while frozen_xdp_prog is NULL. It
skips the new suspended guard and runs the normal virtnet_xdp_set() path
against a device that is being reset.

That path installs the new program on every rq, sets xdp_enabled and
updates xdp_queue_pairs. _free_receive_bufs() then drops the program
without it ever being kept.

Wouldn't that leave the program gone after resume, with xdp_enabled and
xdp_queue_pairs still set? That is the symptom this commit sets out to
fix. Could the snapshot and the removal be done in the same rtnl
section?

This needs userspace to run during device freeze, which only seems
possible with CONFIG_SUSPEND_FREEZER=n. That option can only be chosen
on powerpc, via ARCH_WANTS_FREEZER_CONTROL.

> +
>  	remove_vq_common(vi);

[Severity: High]
This isn't a bug introduced by this patch. remove_vq_common() tears down
the virtqueues while rq[].xdp_prog is still published, and that pointer
is the only thing gating virtnet_xdp_xmit().

netif_device_detach() doesn't block devmap redirects, and IFF_UP stays
set. So frames redirected from another device can still enter
virtnet_xdp_xmit() during freeze.

Inside remove_vq_common():

remove_vq_common()
  virtio_reset_device()
  free_unused_bufs()
    virtqueue_detach_unused_buf()     /* sq vqs, no txq lock */
  free_receive_bufs()
    RCU_INIT_POINTER(rq->xdp_prog, NULL)  /* no grace period after */
  virtnet_destroy_page_pools()
  virtnet_del_vqs()
    del_vqs()                         /* vrings freed */
    virtnet_free_queues()
      synchronize_net()               /* first grace period */

A concurrent virtnet_xdp_xmit() can hold the txq lock while it runs
virtqueue_add_outbuf() or virtqueue_kick_prepare(). Can that race with
the unlocked virtqueue_detach_unused_buf() on the same vring? Can it
also use the vq after del_vqs() has freed it?

The err_free_bufs path added by this patch clears the program and calls
synchronize_net() before the reset, as its comment describes. Should
remove_vq_common() use the same ordering?

This patch also adds a caller that runs with XDP live. Restore now
reinstalls the program, so the virtnet_cpu_notif_add() failure path in
virtnet_restore() calls remove_vq_common() with XDP installed.

>  
>  	return 0;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214082314.15115-1-yanhaishuang%40cmss.chinamobile.com
