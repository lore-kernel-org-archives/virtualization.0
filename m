Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038073;
	b=AbQ7WfnD5TaGhyyubUyqt2GoU+DE4kjmWJg1HmY9ayfvJLqjcA1kG3SwQ1RnhJluB8t1
	 uwH2oYuGxC3UoQwuwKn9q0nOeu2p3/9rsnm6WMBlk4XX2/rgRhWrdgQKq4CHB6kPjN5Oj
	 3EMvp7SZRlJzrZWFiHsyPtn+IDNqmvivczT2TUVitT0F3Bh5rE5Fwf7tP5sXck3usQLPM
	 Qs+bHFXADBtaaSnTwFHreIMV89dSio7iBGP439lsxe3Lh20JqkRJxwZaFQfm6jgfrS5He
	 RuG3sXf/t1P57nawDLkT4Qrun+2Wjcl4qEwZZteuD840tM4YgNtiCbSXKDo3xRjaLuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038073;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GaOhQKmqlVzyNIbZBAe7JUb5DdCpTIw0Hg42lusACVQ=;
	b=nT3x0NzK6e0lIFIOhsX0MUT0bi1Nm8/+tyJlEfFrj5CAkbjslD/fMqZ0C92EhjrTDaqv
	 xlRC9INXEe77DhrXfeqiu9v7GXk0Mf/mT09KfborZgEU/Ws+oVOBKGtzjBHCwBCCffW3A
	 NBGjToa/F6hSbOvJLH5S5lkzlVttlcMI0jg0qyiXm9apaZu3Scc8imHX6KW4t4IQuRYtW
	 JE1Jx386SzQoPlzb5tSgm9OKijs/kbgLm4mUcr9GLRIg6K7gq4yLuZO75slWpt0pb1q28
	 BgPWGlTVylYRt7zzFT0oYFDNMXLClyS2a7IIg7/RkDJoG7mMucKqGAz01v+PdDHtI3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LgCixz/t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB26606A684;
	Wed, 23 Dec 2026 15:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgCixz/t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18CD21F000DA;
	Wed, 23 Dec 2026 15:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798038073;
	bh=GaOhQKmqlVzyNIbZBAe7JUb5DdCpTIw0Hg42lusACVQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LgCixz/tcphqm5jZdPramcyJGBqidU/uN6b+6m0Afa78j6G2gsLXPUiP2wDzc32d4
	 /t8Gv8wjN29mPrBQVtBl4E7/5JjAMK+XCP4OOgux+f2XUNx0TC8NOiKRfLj/3rp8ZR
	 sPGC8qOog/jWoyPC5k5eIE5oGiY4mmPa5jR992wz9y+/Jft9u/sG78t4ePM+vBkn4J
	 zitqC2vTOq0HLoMRumF1wqrP9zYqwLnm4feEiosEwgM1m4PDD3tWWga0q6FVvQUq6I
	 b5l7G2+3gHDKC/tp7J9rZ2oDS83z9AP4PpT9D1myaRBrsT9qW+88CX5SAr/Yyca7zA
	 iccC9DU1P7/Ug==
Subject:
 Re: [PATCH net v4 3/3] virtio_net: keep the XDP program across suspend
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: mst@redhat.com, jasowangio@gmail.com, netdev@vger.kernel.org,
 eperezma@redhat.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 kees@kernel.org, virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, bpf@vger.kernel.org
Date: Wed, 23 Dec 2026 15:01:11 +0000
Message-ID: <179803807168.179043.7469144265705315085@kernel.org>
In-Reply-To: <20261220130103.12506-4-yanhaishuang@cmss.chinamobile.com>
References: <20261220130103.12506-4-yanhaishuang@cmss.chinamobile.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new 'suspended' guard in virtnet_xdp_set()
  (drivers/net/virtio_net.c) is `if (vi->frozen_xdp_prog)`.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  restores only rq->xdp_prog and leaves the AF_XDP zero-copy binding…
- [Medium] Concern: in virtnet_restore_up() the new err_free_bufs path
  calls free_receive_bufs() before…
- [Medium] Concern: freeze/restore resets the device, which turns all
  negotiated guest offloads back on, and…

--

virtio_net: keep the XDP program across suspend

This patch takes an extra reference on the attached XDP program in
virtnet_freeze() and reinstalls it on all receive queues in
virtnet_restore_up() before the device is reopened. A detach while
suspended drops the kept program, an attach while suspended is refused,
and a failed restore releases the program.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 99d74e66d3eeb..4aea1d87f9c77 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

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

[Severity: High]
This is a pre-existing issue, not one introduced by this patch. Since
restore now reinstalls rq->xdp_prog, should the AF_XDP zero-copy
binding be handled here too?

At restore, virtnet_alloc_queues() reallocates the queues zeroed:

    vi->rq = kzalloc_objs(*vi->rq, vi->max_queue_pairs);

After resume, rq->xsk_pool, sq->xsk_pool, rq->xsk_buffs and
sq->xsk_hdr_dma_addr are all zero. The XSK core still considers the
pool bound to the queue.

When the AF_XDP socket is later closed, xp_disable_drv_zc() calls
ndo_bpf(XDP_SETUP_XSK_POOL) with a NULL pool. That reaches
virtnet_xsk_pool_disable():

    pool = rq->xsk_pool;
    ...
    xsk_pool_dma_unmap(pool, 0);

    virtqueue_unmap_single_attrs(sq->vq, sq->xsk_hdr_dma_addr,
                                 vi->hdr_len, DMA_TO_DEVICE, 0);

With pool == NULL, xsk_pool_dma_unmap()->xp_dma_unmap() begins with:

    if (!pool->dma_pages)
        return;

Can this NULL pointer dereference oops the kernel after a single
suspend/resume cycle while a zero-copy socket is bound?

This path also seems to unmap DMA address 0 on sq->vq. It leaks the
original header mapping and the pool's DMA mapping as well.

> +
> +	/* The reset turned the guest offloads back on */
> +	if (virtnet_clear_guest_offloads(vi))
> +		netdev_warn(vi->dev, "Failed to disable guest offloads for XDP\n");
> +}

[ ... ]

> @@ -5841,12 +5872,13 @@ static int virtnet_restore_up(struct virtio_device *vdev)
>  
>  	virtnet_send_mac_address(vi, vi->dev->dev_addr);
>  	virtnet_restore_vlans(vi);
> +	virtnet_restore_xdp(vi);

[Severity: Medium]
This isn't a bug introduced by this patch. After the reset, the MAC,
the VLANs and now XDP are replayed, but vi->guest_offloads is not.
Should the user's guest offload settings be sent again here too?

Suppose rx-gro-hw was turned off before suspend. After resume,
dev->features and vi->guest_offloads both say GRO_HW is off. The
device, though, is back at its reset defaults and does hardware GRO.

Running "ethtool -K eth0 rx-gro-hw off" again does not help, because
virtnet_set_features() only acts when the bit changes:

    if ((dev->features ^ features) & NETIF_F_GRO_HW) {

The new suspended-detach branch in virtnet_xdp_set() also skips
virtnet_restore_guest_offloads(). The result after resume is the same
as a plain resume without XDP.

>  
>  	if (netif_running(vi->dev))
>  		err = virtnet_open(vi->dev);

[ ... ]

> @@ -5855,7 +5887,10 @@ static int virtnet_restore_up(struct virtio_device *vdev)
>  	enable_rx_mode_work(vi);
>  	return 0;
>  
> -err_destroy_pools:
> +err_free_bufs:
> +	/* Drop the XDP program first, so ndo_xdp_xmit() stops using the queues */
> +	free_receive_bufs(vi);
> +	synchronize_net();
>  	virtio_reset_device(vdev);
>  	free_unused_bufs(vi);

[Severity: Medium]
This is a pre-existing issue. Does this ordering still leak the
rq->pages chains in big-packets mode?

Without a page_pool, free_unused_bufs() puts detached RX buffers back
on rq->pages instead of freeing them:

virtnet_rq_free_buf() {
	if (!rq->page_pool)
		give_pages(rq, buf);
	...
}

By this point free_receive_bufs() has already drained rq->pages. Then
virtnet_del_vqs()->virtnet_free_queues() kfree()s vi->rq, and those
pages are lost.

The old err_destroy_pools label never called free_receive_bufs(), so
it leaked all of rq->pages. This patch makes the leak smaller; it does
not create it.

>  	virtnet_destroy_page_pools(vi);

[ ... ]

> @@ -6108,6 +6147,21 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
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
> +		vi->curr_queue_pairs -= vi->xdp_queue_pairs;
> +		vi->xdp_queue_pairs = 0;
> +		netif_set_real_num_rx_queues(dev, vi->curr_queue_pairs);
> +		xdp_features_clear_redirect_target(dev);
> +		vi->xdp_enabled = false;
> +		return 0;
> +	}

[Severity: Medium]
Can vi->frozen_xdp_prog be relied on to mean that the queues are gone?

The commit message says "A detach while suspended drops the kept
program and refuses attach". However, virtnet_put_frozen_xdp() in this
branch clears the very pointer the guard checks. An attach after the
detach would fall through to the normal path.

Also, virtnet_freeze() only sets frozen_xdp_prog when rq[0].xdp_prog
was non-NULL. remove_vq_common()->virtnet_del_vqs()->
virtnet_free_queues() frees the queue arrays in every case and leaves
the pointers set:

    kfree(vi->rq);
    kfree(vi->sq);
    kfree(vi->ctrl);

The err_put_xdp path in virtnet_restore_up() also leaves
frozen_xdp_prog NULL while the queues are freed. In addition,
virtio_device_restore_priv() can fail in
finalize_features()/virtio_features_ok() before drv->restore runs.

Three sequences fall through to the normal path:

  - freeze with a program, detach, then attach
  - freeze with no program, then attach
  - an XDP attach or detach, or the unregister dev_xdp_uninstall(),
    after a failed restore

The normal path then runs:

    old_prog = rtnl_dereference(vi->rq[0].xdp_prog);

That is followed by virtnet_rx_pause_all(),
virtnet_napi_tx_disable(&vi->sq[i]), virtnet_set_queues() through
vi->ctrl, and rcu_assign_pointer(vi->rq[i].xdp_prog, prog).

Would these read and write the freed vi->rq, vi->sq and vi->ctrl?

Userspace is frozen during a normal freeze, so the likelier trigger is
a privileged XDP attach or detach after a failed restore. Before this
patch, every ndo_bpf call on freed queues could hit the same
use-after-free, and the patch narrows that window. Would a dedicated
"queues freed" state match what the commit message describes better?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220130103.12506-1-yanhaishuang%40cmss.chinamobile.com
