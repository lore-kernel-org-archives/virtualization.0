Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676988;
	b=R1BVEQEx1ZC5xDSUiW9OP42yF2UjV93GPkJYC+ZVAVLu71SYqtrnWxNHRk/dAxyU/Wxi
	 FNskS9lEHxgIj58GflpSeWKc4KHOQZIOsslQTOSZrB6nOGFcVNwBNNjQDzjlBSAuZ6kQI
	 VB5xGRX8p2MOnxL20NWAeDKJECQObOqmm5cUGtj2rh/ihFam4hPspfEIIveNIT/mNaSt7
	 bhpGskzlu0TPCUGqUkCuN/BRA8rn2+80zTch3liUx5Yx7Y99SicY6bAWW1jpBsXMhIgNx
	 lNF5ASq9ouIvkheo2tdb7YTpyraXqrOF16ENWjwL7SVK/lJSVsQokULWXDgzgMa5etg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676988;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Sf6fmqLGMLMS2hpXR+Qixp8MvZlmqiroV1Gm67OVVAY=;
	b=jLLBZhsHZ845y0nWJFzvrYfZviO7s4e2K2mnPUSkzbavmGa8R7XrSHsH8FKmDM+fvyBL
	 uUT6+KOSZVH/6bueNuTGx8sH8q+PZiFvUKYT8exvpcAWcLXi5bQMG4djwE+EuVQexV5u6
	 v9tcm/EURKBh7tBh0+5Wr3arkolr1kZHrHwb8PvvwSAhN/TsDJmfPGmZ8UeAd7VRl9/xw
	 dnQovaTRoEQjVTvouB9LBVRUIjscTIgOc1+fDp1RPZJzWZiGI46a/OXWjCW0hN9AyvB+0
	 MNs07YxPCHXr6ZasYgZEFTTesX/85fVkahiGHTPjSLuXtE9zeEv4CezLR609+eWH3kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BatPEYvN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEF4606A69D;
	Thu, 31 Dec 2026 00:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BatPEYvN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE84D1F000DD;
	Thu, 31 Dec 2026 00:29:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676987;
	bh=Sf6fmqLGMLMS2hpXR+Qixp8MvZlmqiroV1Gm67OVVAY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BatPEYvNJ6gkplkhdRbh9qzG71Mzb1rVjam6BvEWGMQdPsuOJufrmYF2Wfp7p0vxF
	 qUH9D3lS9Lr89t0XdSduF9ViIrOhiNoq4OtLLFuLcPGlJUXolHPNcuIEw4xiErHaZM
	 DVtKOImmEZeTgM4qjYxhtvp300jwLFzrLt4fFNT4r+eKI1kfstP5uKsXolx0vkAPfL
	 1cYBwHC2+29ZR/tgvL9nOxAcfr4Ya7Di5xYYspt66kRB33ycNuXqbkpQn59RcR+lCi
	 Ed7ZILgopqB+EXmg/m2FPMGrfxeiwFQ52/Ye8Cxr6uFLMV8036jw+hogNH12kYEyDS
	 /3PHVllrCuVwg==
Subject:
 Re: [PATCH net v6 3/3] virtio_net: keep the XDP program across suspend
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowangio@gmail.com,
 eperezma@redhat.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, kees@kernel.org,
 fan.jiaming@hotmail.com, virtualization@lists.linux.dev, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 31 Dec 2026 00:29:46 +0000
Message-ID: <179867698636.2435140.16525252012770790172@kernel.org>
In-Reply-To: <20261227022852.12286-4-yanhaishuang@cmss.chinamobile.com>
References: <20261227022852.12286-4-yanhaishuang@cmss.chinamobile.com>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 11 potential
issue(s) to consider.

Critical: 1 · High: 2 (3) · Medium: 6 (2) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Critical] Keeping an AF_XDP pool bound across suspend leads to a heap
  out-of-bounds write on resume.
- [High] virtnet_xdp_drop() subtracts vi->xdp_queue_pairs from
  vi->curr_queue_pairs even when those pairs were never added.
- [High] virtnet_restore() calls virtnet_set_queues() without RTNL after
  virtnet_restore_up() has reattached the device and dropped the lock.
- [Medium] The patch removes the final bpf_prog_put() of rq->xdp_prog
  from free_receive_bufs() and adds no replacement in the final teardown…
- [Medium] virtnet_restore_up() reprograms guest offloads only when
  vi->xdp_enabled is still true, and it never replays the saved…
- [Medium] On resume, virtnet_restore_up() enables NAPI and marks the
  netdev present before the device has been told how many queue pairs to…
- [Medium] virtnet_setup_vqs() zeroes rq->intr_coal because a new
  virtqueue has no coalescing, but it leaves the preserved DIM state…
- [Medium] virtio_net: virtnet_setup_vqs() desyncs sq->intr_coal from
  sq->napi.weight
- [Medium] virtio_net: RTNL gap in virtnet_restore_up() races
  free_unused_bufs() with XSK
- [Low] virtio_net: data race on curr_queue_pairs in virtnet_setup_vqs()
- [Low] virtio_net: virtnet_xdp() reads inactive union member xsk.pool
  when detached

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but a failed
  virtnet_restore() leaves the driver bound in a state that later…
- [High] This problem wasn't introduced by this patch, but after a failed
  virtnet_restore() an unprivileged user can trigger a use-after-free…
- [High] This problem wasn't introduced by this patch, but TX queues can
  be restarted after netif_device_detach() stops them, so start_xmit()…
- [Medium] This problem wasn't introduced by this patch, but interrupt
  coalescing state is inconsistent after resume.
- [Medium] This problem wasn't introduced by this patch, but the RSS and
  hash configuration is not fully restored after resume.

--

virtio_net: keep the XDP program across suspend

This patch keeps the send and receive queue arrays across suspend and only
deletes the virtqueues, so that XDP programs and AF_XDP pools survive resume.
The virtqueues are now deleted in the RTNL section that detaches the device.
While the device is detached, ndo_xdp_xmit() fails and a program or pool can
only be removed.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 091e26caaee88..19b9ac68d37aa 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -5817,18 +5824,26 @@ static void virtnet_freeze_down(struct virtio_device *vdev)

[ ... ]

>  	netif_tx_lock_bh(vi->dev);
>  	netif_device_detach(vi->dev);
>  	netif_tx_unlock_bh(vi->dev);
> +
> +	/* Wait for running ndo_xdp_xmit() calls */
> +	synchronize_net();
> +
> +	remove_vq_common(vi);

[Severity: High]
This is a pre-existing issue, but can a TX queue be restarted after
netif_device_detach() stops it in virtnet_freeze_down()
(drivers/net/virtio_net.c), so that start_xmit() runs while or after
remove_vq_common() frees the virtqueues?

Interrupts are still live during synchronize_net().  With TX NAPI disabled, a
completion interrupt wakes the queue without checking netif_device_present():

skb_xmit_done()
  virtnet_tx_wake_queue()
    netif_tx_wake_queue()

An in-flight ndo_xdp_xmit() can also restart it, through
check_sq_full_and_disable()->netif_start_subqueue().

sch_direct_xmit() in net/sched/sch_generic.c then looks only at the queue
state, not at device presence:

	if (!netif_xmit_frozen_or_stopped(txq))
		skb = dev_hard_start_xmit(skb, dev, txq, &ret);

The window existed before, but the added synchronize_net() makes it longer.

The error path in virtnet_restore_up() has a similar gap.  If virtnet_open()
enables pair 0, whose TX poll wakes its queue, and a later pair fails, then
err_destroy_pools deletes the virtqueues without stopping that queue again.

Could all TX queues be stopped under their locks after the reset and before
the virtqueues are freed?

> +
> +	rtnl_unlock();
>  }

[ ... ]

> @@ -5882,15 +5897,28 @@ static int virtnet_restore_up(struct virtio_device *vdev)
>  
>  	virtnet_send_mac_address(vi, vi->dev->dev_addr);
>  
> +	/* The reset turned the guest offloads back on, XDP needs them off */
> +	if (vi->xdp_enabled &&
> +	    virtio_has_feature(vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS) &&
> +	    virtnet_set_guest_offloads(vi, 0))
> +		netdev_warn(vi->dev, "Failed to disable guest offloads for XDP\n");

[Severity: Medium]
What restores the saved vi->guest_offloads mask in virtnet_restore_up()
(drivers/net/virtio_net.c) if the XDP program was removed while the device
was detached?

Consider this sequence:

  - rx-gro-hw is turned off, so virtnet_set_features() stores a reduced mask
    in vi->guest_offloads
  - an XDP program is attached
  - during suspend, a pending bpf_link release calls virtnet_xdp_set(NULL),
    which takes the new virtnet_xdp_drop() path and clears vi->xdp_enabled

The ordinary removal path calls virtnet_restore_guest_offloads(), but
virtnet_xdp_drop() doesn't record that the mask still has to be sent.  On
resume vi->xdp_enabled is false, so no offload command is sent at all.

Would the device then come back with all negotiated guest offloads on, while
vi->guest_offloads and dev->features still report GRO_HW as off?  Repeating
ethtool -K rx-gro-hw off wouldn't help, because virtnet_set_features() acts
only when the feature bit changes.

The same omission without XDP predates this patch, but the detached removal
path is new.

> +
>  	if (netif_running(vi->dev))
>  		err = virtnet_open(vi->dev);
> -	rtnl_unlock();
> -	if (err)
> +	if (err) {
> +		rtnl_unlock();
>  		goto err_destroy_pools;
> +	}

[Severity: Medium]
Is it safe to drop RTNL in virtnet_restore_up()
(drivers/net/virtio_net.c) before err_destroy_pools has drained the
virtqueues?

When virtnet_open() fails on a later queue pair, try_fill_recv() has
already posted AF_XDP buffers to the earlier RX rings, since
rq->xsk_pool is now kept across suspend.  Those buffers are still in the
rings here, and the device is still marked as not present.

An xp_release_deferred() work item that is waiting for RTNL can then run
in parallel with the unwind:

CPU0                              CPU1
virtnet_restore_up()
  rtnl_unlock()
                                  xp_release_deferred()
                                    rtnl_lock()
                                    virtnet_xsk_pool_disable()
                                      virtnet_rq_bind_xsk_pool(NULL)
                                        rq->xsk_pool = NULL
                                      xsk_pool_dma_unmap()
  free_unused_bufs()
    virtnet_rq_unmap_free_buf()

The new !netif_device_present() branch in virtnet_rq_bind_xsk_pool()
skips virtqueue_reset(), on the assumption that a detached device has no
virtqueues.  That isn't true in this window.

virtnet_rq_unmap_free_buf() picks the free routine from rq->xsk_pool:

	if (rq->xsk_pool) {
		xsk_buff_free((struct xdp_buff *)buf);
		return;
	}

	virtnet_rq_free_buf(vi, rq, buf);

If it sees NULL, an xdp_buff pointer goes to page_pool_put_page() and
corrupts the page pool.  If it sees the old pointer, xsk_buff_free() can
run on a pool that is being torn down, which is a use-after-free.

This error path also never calls free_receive_bufs(), so in big_packets
mode the pages on rq->pages stay allocated.

Could RTNL be held until the virtqueues are deleted, perhaps by calling
remove_vq_common() before rtnl_unlock() on this path?

[Severity: High]
This isn't a bug introduced by this patch, but can later operations cope with
the state left behind when virtnet_restore() fails?

If virtnet_setup_vqs(), virtnet_create_page_pools(), virtnet_open() or
virtnet_cpu_notif_add() fails during resume, the netdev stays registered and
the driver stays bound.  The virtqueues are gone, vi->rq[i].vq, vi->sq[i].vq
and vi->cvq dangle, NAPI is disabled and the CPU hotplug instances have
already been removed.

A later ip link set down still reaches ndo_stop on the detached device:

__dev_close_many()
  virtnet_close()
    virtnet_disable_queue_pair()
      virtnet_napi_tx_disable()

drivers/net/virtio_net.c:virtnet_napi_tx_disable() {
	struct virtnet_info *vi = sq->vq->vdev->priv;
    ...
}

That reads a freed virtqueue.  Disabling NAPI a second time then never leaves
this loop in napi_disable_locked() (net/core/dev.c), with RTNL held:

	while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {

A later virtnet_remove() or virtnet_freeze() starts with
virtnet_cpu_notif_remove(), which reaches an unconditional hlist_del(node) in
__cpuhp_state_remove_instance() (kernel/cpu.c) on a node that was already
removed.  After that, remove_vq_common()->free_unused_bufs() walks the
dangling vq pointers.

Before this patch the same failures dereferenced the freed vi->rq and vi->sq
arrays.  Now that the arrays are kept, could these paths check whether the
virtqueues still exist?

> +
> +	/* An ndo_xdp_xmit() that sees the device present must also see the
> +	 * new virtqueues.
> +	 */
> +	synchronize_net();
>  
>  	netif_tx_lock_bh(vi->dev);
>  	netif_device_attach(vi->dev);
>  	netif_tx_unlock_bh(vi->dev);

[Severity: Medium]
Can XDP_TX, XDP_REDIRECT and AF_XDP TX use transmit queues that the device
hasn't enabled yet at this point in virtnet_restore_up()
(drivers/net/virtio_net.c)?

After a reset only the first queue pair is active until the driver sends
VIRTIO_NET_CTRL_MQ_VQ_PAIRS_SET or an RSS command.  virtnet_restore() sends
that only after virtnet_restore_up() has returned, and ignores the result:

	err = virtnet_restore_up(vdev);
	if (err)
		return err;
	virtnet_set_queues(vi, vi->curr_queue_pairs);

By then virtnet_open() has enabled NAPI and netif_device_attach() has let
virtnet_ndo_xdp_xmit() through.  Since xdp_prog, curr_queue_pairs and
xdp_queue_pairs are now retained, virtnet_xdp_get_sq() normally picks a queue
above pair 0.

Frames could be dropped or stuck in those rings during this window, and if the
command fails, XDP TX keeps targeting the disabled queues.

virtnet_probe() sends the command under RTNL before the device can be opened.
Could the restore path use the same order?

> +	rtnl_unlock();

[Severity: High]
Once RTNL is dropped here in virtnet_restore_up() (drivers/net/virtio_net.c),
can an XDP detach race with the unlocked virtnet_set_queues() call in
virtnet_restore()?

bpf_link_put() uses schedule_work(), which isn't freezable, so a pending link
release can be waiting in bpf_xdp_link_release() for RTNL during resume.  The
program now survives suspend, so virtnet_xdp_set(NULL) no longer returns early
at if (!prog && !old_prog) and runs in full:

CPU0                                  CPU1
virtnet_restore()
  virtnet_restore_up()
    rtnl_unlock()
  reads curr_queue_pairs = N + X
  virtnet_set_queues(vi, N + X)
                                      bpf_xdp_link_release()
                                        rtnl_lock()
                                        virtnet_xdp_set(NULL)
                                          virtnet_set_queues(vi, N)
                                          xdp_queue_pairs = 0
    curr_queue_pairs = N + X

This leaves curr_queue_pairs out of step with real_num_rx_queues.

With RSS enabled, both callers also replace and free vi->rss_hdr.  CPU0 can
sleep in devm_kzalloc() while CPU1 frees the header that CPU0 saved:

drivers/net/virtio_net.c:virtnet_set_queues() {
    ...
		old_rss_hdr = vi->rss_hdr;
    ...
		vi->rss_hdr = devm_kzalloc(&vi->vdev->dev, virtnet_rss_hdr_size(vi), GFP_KERNEL);
    ...
		*vi->rss_hdr = *old_rss_hdr;
    ...
}

Is that last line then a use-after-free read of old_rss_hdr?  cvq_lock covers
only the individual commands, not this state.

Would sending the queue command inside the RTNL section, before
netif_device_attach(), close this?

>  
>  	enable_rx_mode_work(vi);
>  	return 0;

[ ... ]

> @@ -6152,6 +6189,24 @@ static int virtnet_xsk_pool_setup(struct net_device *dev, struct netdev_bpf *xdp
>  		return virtnet_xsk_pool_disable(dev, xdp->xsk.queue_id);
>  }
>  
> +/* Remove the XDP program while there are no virtqueues */
> +static void virtnet_xdp_drop(struct virtnet_info *vi)
> +{

[ ... ]

> +	vi->curr_queue_pairs -= vi->xdp_queue_pairs;

[Severity: High]
Can this subtraction in virtnet_xdp_drop() (drivers/net/virtio_net.c) take
curr_queue_pairs to zero, or wrap it, when the XDP pairs were never added?

On a device that negotiates VIRTIO_NET_F_RSS but not VIRTIO_NET_F_MQ,
virtnet_set_queues() returns success without updating curr_queue_pairs:

	if (!vi->has_cvq || !virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ))
		return 0;

virtnet_xdp_set() still records the requested pairs afterwards:

	vi->xdp_queue_pairs = xdp_qp;

When xdp_qp is nr_cpu_ids and curr_queue_pairs is the number of CPUs online at
probe, a detach while the device is suspended gives 0 if all CPUs were online
at probe, and wraps the u16 otherwise.

On the next resume, virtnet_setup_vqs() calls virtnet_set_affinity():

	stride = max_t(int, num_cpu / vi->curr_queue_pairs, 1);

Does this divide by zero in the first case, and does the loop over
curr_queue_pairs run past the end of vi->rq[] and vi->sq[] in the second?

The ordinary detach path isn't affected, because virtnet_set_queues() leaves
curr_queue_pairs alone there.

> +	vi->xdp_queue_pairs = 0;
> +	netif_set_real_num_rx_queues(vi->dev, vi->curr_queue_pairs);
> +	xdp_features_clear_redirect_target(vi->dev);
> +	vi->xdp_enabled = false;
> +}

[ ... ]

> @@ -6468,29 +6534,16 @@ static void virtnet_free_queues(struct virtnet_info *vi)
>  	kfree(vi->ctrl);
>  }
>  
> -static void _free_receive_bufs(struct virtnet_info *vi)
> +static void free_receive_bufs(struct virtnet_info *vi)
>  {
> -	struct bpf_prog *old_prog;
>  	int i;
>  
>  	for (i = 0; i < vi->max_queue_pairs; i++) {
>  		while (vi->rq[i].pages)
>  			__free_pages(get_a_page(&vi->rq[i], GFP_KERNEL), 0);
> -
> -		old_prog = rtnl_dereference(vi->rq[i].xdp_prog);
> -		RCU_INIT_POINTER(vi->rq[i].xdp_prog, NULL);
> -		if (old_prog)
> -			bpf_prog_put(old_prog);

[Severity: Medium]
Does removing this bpf_prog_put() from free_receive_bufs()
(drivers/net/virtio_net.c) leak the BPF program and its maps when XDP detach
fails during device removal?

On surprise removal of a multiqueue device, virtio_pci_remove() breaks the
device first, and the detach then fails:

virtnet_remove()
  unregister_netdev()
    dev_xdp_uninstall()
      virtnet_xdp_set(NULL)
        virtnet_set_queues()    <- fails on the broken control virtqueue

The error path in virtnet_xdp_set() puts the old program back on every queue
and keeps its references:

	for (i = 0; i < vi->max_queue_pairs; i++)
		rcu_assign_pointer(vi->rq[i].xdp_prog, old_prog);

dev_xdp_uninstall() (net/core/dev.c) only wraps the call in WARN_ON() and
doesn't retry.  The code removed here used to drop the remaining references.
Now virtnet_remove() calls virtnet_free_queues() with the pointers still set.

Could the final teardown path release rq->xdp_prog before freeing the arrays?

>  	}
>  }

[ ... ]

> @@ -6551,8 +6604,6 @@ static void virtnet_del_vqs(struct virtnet_info *vi)
>  	virtnet_clean_affinity(vi);
>  
>  	vdev->config->del_vqs(vdev);

[Severity: High]
This is a pre-existing issue, but after a failed virtnet_restore(), can an
unprivileged user reach the freed vi->cvq through a netdev qstats dump?

virtnet_del_vqs() (drivers/net/virtio_net.c) leaves vi->cvq pointing at the
freed virtqueue, and the netdev stays registered and detached.  With
VIRTIO_NET_F_DEVICE_STATS negotiated:

netdev_nl_qstats_get_dumpit()
  netdev_nl_stats_by_netdev()
    netdev_stat_queue_sum()
      virtnet_get_queue_stats_rx()
        virtnet_get_hw_stats()
          virtnet_send_command_reply()
            virtqueue_add_sgs(vi->cvq, ...)

There is no netif_device_present() check along this path in
net/core/netdev-genl.c or in the driver, and virtnet_get_hw_stats() tests only
the feature bit.  virtnet_get_queue_stats_tx() does the same.
NETDEV_CMD_QSTATS_GET has only GENL_CMD_CAP_DUMP set, so no capability is
needed.

Before this patch the same dump used the freed vi->rq, vi->sq and vi->ctrl.
Could the queue stats callbacks check for device presence, following the rule
that the device is present only while it has virtqueues?

> -
> -	virtnet_free_queues(vi);
>  }

[ ... ]

> @@ -6692,6 +6743,27 @@ static int virtnet_alloc_queues(struct virtnet_info *vi)
>  	return -ENOMEM;
>  }
>  
> +static int virtnet_setup_vqs(struct virtnet_info *vi)
> +{
> +	int ret, i;
> +
> +	ret = virtnet_find_vqs(vi);
> +	if (ret)
> +		return ret;

[Severity: Critical]
Can the first refill after resume write past the end of rq->xsk_buffs[] when
virtnet_setup_vqs() (drivers/net/virtio_net.c) recreates the RX ring at a
larger size?

virtnet_xsk_pool_enable() sizes the array from the ring size at bind time:

	size = virtqueue_get_vring_size(rq->vq);

	rq->xsk_buffs = kvzalloc_objs(*rq->xsk_buffs, size);

If the ring was reduced before binding, for example with ethtool -G eth0 rx 64
and then a zero-copy socket, the array has 64 entries.  On resume, setup_vq()
in drivers/virtio/virtio_pci_modern.c takes the size from the freshly reset
device, and the ethtool size isn't applied again.

The refill is then bounded only by the new ring:

virtnet_restore_up()
  virtnet_open()
    try_fill_recv()
      virtnet_add_recvbuf_xsk()

drivers/net/virtio_net.c:virtnet_add_recvbuf_xsk() {
    ...
	num = xsk_buff_alloc_batch(pool, xsk_buffs, rq->vq->num_free);
    ...
}

xsk_buff_alloc_batch() stores up to that many xdp_buff pointers in the old
array.

virtnet_rx_resize() handles this case by reallocating when a ring grows with a
pool bound:

	if (rq->xsk_pool && ring_num > old_ring_num) {
		tmp_xsk_buffs = kvzalloc_objs(*tmp_xsk_buffs, ring_num);

Should the restore path do the same, or restore the previous ring size?
Before this patch the pool pointer was lost on resume, so this path wasn't
reached.

> +
> +	/* A new virtqueue has no interrupt coalescing */
> +	for (i = 0; i < vi->max_queue_pairs; i++) {
> +		memset(&vi->rq[i].intr_coal, 0, sizeof(vi->rq[i].intr_coal));

[Severity: Medium]
Should rq->dim be reset in virtnet_setup_vqs() (drivers/net/virtio_net.c) as
well?  rq->intr_coal is cleared, but rq->dim and rq->dim_enabled now survive
the device reset.

With adaptive RX coalescing enabled, net_dim() (lib/dim/net_dim.c) schedules
virtnet_rx_dim_work() only when the profile changes:

	if (net_dim_decision(&curr_stats, dim)) {
		dim->state = DIM_APPLY_NEW_PROFILE;
		schedule_work(&dim->work);

A stable profile is therefore never sent to the new virtqueue, which runs with
no moderation while DIM assumes the old profile is programmed.

There also seems to be a case that doesn't recover.  If
virtnet_close()->virtnet_cancel_dim() cancels a queued work item during
freeze, dim->state stays at DIM_APPLY_NEW_PROFILE.  Only virtnet_rx_dim_work()
moves it back to DIM_START_MEASURE, and net_dim() does nothing in that state.
Does adaptive coalescing then never run again on that queue?

A plain interface down/up can also leave the stuck state, but on resume the
array used to be reallocated zeroed.

> +		memset(&vi->sq[i].intr_coal, 0, sizeof(vi->sq[i].intr_coal));
> +	}

[Severity: Medium]
Does zeroing sq->intr_coal in virtnet_setup_vqs()
(drivers/net/virtio_net.c) break its pairing with sq->napi.weight on
devices with VIRTIO_NET_F_VQ_NOTF_COAL?

virtnet_probe() keeps the two in step:

	if (vi->sq[i].napi.weight)
		vi->sq[i].intr_coal.max_packets = 1;

vi->sq, including napi.weight, now survives suspend, but this memset()
clears max_packets and nothing sets it back to 1.  After resume,
virtnet_get_per_queue_coalesce() reports tx_max_coalesced_frames as 0
while TX NAPI is enabled.

ethtool reads the current settings and writes them all back, so even an
RX-only per-queue change passes that 0 to
virtnet_set_per_queue_coalesce():

	napi_weight = ec->tx_max_coalesced_frames ? NAPI_POLL_WEIGHT : 0;

virtnet_should_update_vq_weight() then sees a weight change and returns
-EBUSY if the interface is up.  If it is down, sq->napi.weight is
silently set to 0, which turns TX NAPI off for that queue, even if an
AF_XDP pool is still bound to it.

With the default napi_tx=1, the reallocated arrays had the same mismatch
before this patch.  With napi_tx=0 and TX NAPI enabled per queue through
ethtool it is new, because the weight used to be reset together with
intr_coal.

The device-wide vi->intr_coal_rx and vi->intr_coal_tx also keep values
that the reset device no longer has.

Should max_packets be set back to 1 here for queues with a non-zero NAPI
weight, or should the restore path resend the saved coalescing settings
instead of clearing them?

[Severity: Medium]
This isn't a bug introduced by this patch, but is the coalescing state
consistent after resume?

virtnet_setup_vqs() (drivers/net/virtio_net.c) zeroes the per-queue values,
while the device-wide vi->intr_coal_rx and vi->intr_coal_tx are neither
cleared nor sent to the device again.  virtnet_get_coalesce() keeps reporting
them through ethtool -c:

	ec->rx_coalesce_usecs = vi->intr_coal_rx.max_usecs;

The TX default that virtnet_probe() sets when TX NAPI is enabled isn't set
again either:

	if (vi->sq[i].napi.weight)
		vi->sq[i].intr_coal.max_packets = 1;

With VIRTIO_NET_F_VQ_NOTF_COAL, reading the per-queue settings and writing
them back then computes a NAPI weight of 0, and
virtnet_should_update_vq_weight() returns -EBUSY while the interface is up.

The queue arrays were reallocated zeroed on restore before this patch, so the
behavior is the same as before.  Could the restore path resend the coalescing
parameters, as virtnet_set_ringparam() does after a virtqueue reset?

> +
> +	cpus_read_lock();
> +	virtnet_set_affinity(vi);
> +	cpus_read_unlock();
> +
> +	return 0;
> +}

[Severity: Low]
Can virtnet_set_affinity() race with an XDP detach here?
virtnet_restore_up() (drivers/net/virtio_net.c) calls
virtnet_setup_vqs() before it takes RTNL, while the device is still
detached, and this patch allows a program to be removed in that state:

CPU0                              CPU1
virtnet_restore_up()
  virtnet_setup_vqs()
    cpus_read_lock()
    virtnet_set_affinity()
      reads curr_queue_pairs
                                  bpf_xdp_link_release()
                                    rtnl_lock()
                                    virtnet_xdp_set(NULL)
                                      virtnet_xdp_drop()
                                        curr_queue_pairs -= ...
      reads curr_queue_pairs

CPU0 holds only cpus_read_lock() and CPU1 holds only RTNL, so nothing
serializes the accesses to vi->curr_queue_pairs.

virtnet_set_affinity() reads the field several times with plain loads,
for stride, for stragglers and for the loop bound.  It can compute the
CPU grouping from the old count and then loop over the new one, or set
IRQ affinity and XPS maps for XDP queues that are just being dropped.

As long as the count stays in range, the result is only a skewed
affinity and XPS setup, but it stays that way until something calls
virtnet_set_affinity() again, and KCSAN can report the race.

Could virtnet_restore_up() take RTNL before virtnet_setup_vqs(), so that
the whole transition from detached to present is covered, as it now is
in virtnet_freeze_down()?

[ ... ]

> @@ -7366,7 +7435,6 @@ static __maybe_unused int virtnet_restore(struct virtio_device *vdev)
>  	err = virtnet_cpu_notif_add(vi);

[Severity: Medium]
This is a pre-existing issue, but does virtnet_restore()
(drivers/net/virtio_net.c) lose a user-configured RSS table and hash key?

Just before this call, virtnet_restore() relies on virtnet_set_queues() to
reprogram the device, and that function commits RSS only in this case:

	if (vi->has_rss && !netif_is_rxfh_configured(dev)) {

After ethtool -X has set a custom indirection table, or on a device with only
VIRTIO_NET_F_HASH_REPORT, the restore path sends at most
VIRTIO_NET_CTRL_MQ_VQ_PAIRS_SET.  That command doesn't carry the table, the
key or the hash types.

virtnet_get_rxfh() still reports the saved settings, while traffic steered to
particular queues, including those with retained AF_XDP sockets, may go
elsewhere.

virtnet_probe() calls virtnet_commit_rss_command() explicitly.  Could the
restore path do the same?

>  	if (err) {
>  		virtnet_freeze_down(vdev);
> -		remove_vq_common(vi);
>  		return err;
>  	}

[ ... ]

> @@ -6270,6 +6331,11 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>  
>  static int virtnet_xdp(struct net_device *dev, struct netdev_bpf *xdp)
>  {
> +	/* Without virtqueues, a program or pool can only be removed */
> +	if (!netif_device_present(dev) &&
> +	    (xdp->command == XDP_SETUP_PROG ? !!xdp->prog : !!xdp->xsk.pool))
> +		return -EBUSY;
> +
>  	switch (xdp->command) {
>  	case XDP_SETUP_PROG:
>  		return virtnet_xdp_set(dev, xdp->prog, xdp->extack);

[Severity: Low]
Does this check in virtnet_xdp() (drivers/net/virtio_net.c) read the
wrong union member for commands other than XDP_SETUP_PROG and
XDP_SETUP_XSK_POOL?

The conditional treats everything that isn't XDP_SETUP_PROG as a pool
request.  dev_xdp_bpf_op() in net/core/dev.c also returns ndo_bpf for
XDP_MODE_HW, so an attach with XDP_FLAGS_HW_MODE gets here as
XDP_SETUP_PROG_HW.  In struct netdev_bpf, xsk.pool shares its storage
with flags:

	union {
		/* XDP_SETUP_PROG */
		struct {
			u32 flags;
			struct bpf_prog *prog;
			...
		};
		...
		/* XDP_SETUP_XSK_POOL */
		struct {
			struct xsk_buff_pool *pool;
			u16 queue_id;
		} xsk;
	};

flags is non-zero in that case, so xsk.pool looks set and a detached
device returns -EBUSY.  The switch below would have returned -EINVAL.
Userspace is then told that the device is busy when the command isn't
supported at all.

Nothing is dereferenced, so the only effect is the wrong errno.  Could
the presence checks move into the XDP_SETUP_PROG and XDP_SETUP_XSK_POOL
cases, so that each one looks only at its own union member?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227022852.12286-1-yanhaishuang%40cmss.chinamobile.com
