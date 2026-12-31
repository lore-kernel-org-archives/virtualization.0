Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739336;
	b=HFy626MXWwkX2TTaTUXxAvgSqvvwx0FGBZau08JzYM3Eoqhhp04r2PwXNHbHs8u5QMx5
	 iX9kop/81QaTjUMcRfUpV7nGw6FoHma7tdisqHoPaEaGKlQxotNGQQnLume90owjiUgTd
	 /Vzo9Lh/ijrEHba6Bm67f3iYaEcYRQEBThJkDq07Vd6/KVJwOPZ3FfFVz8oJBEsF9sIhr
	 gwlEUPywf8RWm+t/MVXLNzkpbLo9DexkmqGSd+bGPgiN0Z5NyTwaHnp2NtTj5vw7+NP1h
	 8N6XiuP9lFDKtZYqzsqaJM8X4ndQwtNZ8DHsuw0q5LAQjdF4viDnKucA4+p6PHCnJlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739336;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jqdEJzaa8zQwIPmaK5BMNFKBzKk/BELz7qlCy5N5lZc=;
	b=noOH3hKbbHvnjuoeNEBIHapcGMOllgYIFGE0h6Vtt21+LfKzcg84NlatmLWYph1CGKHt
	 fYbLpWqc0MmMbZq68eNBx1oQpOn+H7jT8lnUbWVytFdi9Pj1cONcdq28LwydMZT5vEhrl
	 wklRfAknzxlhLYvEvw/z/wN3ryFw8QxSHlabrjf5yNrC0SZSiAXqtXdq/CsX0/9ugV/zE
	 OmV55W07+udE3B2KZPjxpCsn2vlGrp7KN9MZrU666eGMMMjNdzy06S3b068/ob1ddkTCF
	 mdmHmViG5Gl/2RHWYlAPP6G8cCfipj7UHYcmDtG9WWdjkk9wI5QoYlYIibECk6aIPkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ms7YNT6t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7CB606A68E;
	Thu, 31 Dec 2026 17:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ms7YNT6t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE52E1F000C4;
	Thu, 31 Dec 2026 17:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798739336;
	bh=jqdEJzaa8zQwIPmaK5BMNFKBzKk/BELz7qlCy5N5lZc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ms7YNT6tPVglLvgY3T1XQOG9uQ1YX2PR6nMXdx4pFGkA0UDn4akABKMuSUzsNAINQ
	 p5uam67QTRP07NM38WNi2Abpv99ieHZfsq3jsQNFbAcpm7hfQLf5GZZMPlx9pZ7WLg
	 0pdPu+0ymFysMWNLZzaPm7Ppr1rw6YBv8NgpJ9ThmHG8ngLTUHEn/+lMKHcoXp6Gq6
	 xcl1UrT7YshMdWrcVBqhZNt7tYF2gH6UDkeuvX5FJ8BieQA7AV49ADPVMqO9Lz18Vd
	 0hPd+0fPySr4/4RsW/0xsqZS3EKK+4UL42Z2ndn0LxKAjOYM23Q0zscW9UcUSEUpjy
	 mexj8x/uB/Ivg==
Subject:
 Re: [PATCH net v2 2/2] virtio_net: fix out-of-bounds send queue index for XDP
From: netdev-bot+sashiko@kernel.org
To: omermetekaya0@gmail.com
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, xuanzhuo@linux.alibaba.com,
 sdf@fomichev.me, andrew@daynix.com, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, bpf@vger.kernel.org,
 dust.li@linux.alibaba.com
Date: Thu, 31 Dec 2026 17:48:55 +0000
Message-ID: <179873933535.2435140.9120157343280188851@kernel.org>
In-Reply-To: <20261229175058.577998-3-omermetekaya0@gmail.com>
References: <20261229175058.577998-3-omermetekaya0@gmail.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 (1) · Medium: 0 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The patch makes vi->xdp_queue_pairs the only test for whether
  dedicated, lock-free XDP send queues exist, but that value goes stale…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the XDP
  transmit paths can operate on a TX virtqueue while it is being reset…
- [Medium] This problem wasn't introduced by this patch, but
  virtnet_xdp_xmit() loses TX statistics for regular skbs when XDP…
- [Medium] This problem wasn't introduced by this patch, but
  virtnet_xdp_xmit() reads the XDP queue configuration without ordering…
- [Medium] This problem wasn't introduced by this patch, but
  virtnet_probe() and virtnet_restore() ignore the return value of…

--

virtio_net: fix out-of-bounds send queue index for XDP

This commit changes virtnet_xdp_get_sq() and virtnet_xdp_put_sq() to test
xdp_queue_pairs instead of curr_queue_pairs > nr_cpu_ids when deciding
whether dedicated XDP send queues exist. The old test could be true while XDP
was sharing the regular send queues, which gave an index past the end of the
sq array and skipped the tx lock.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 8c805c1f3f71c..9c20eae72bd6a 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -1603,7 +1603,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
>  	typeof(vi) v = (vi);                                            \
>  	unsigned int qp;                                                \
>  									\
> -	if (v->curr_queue_pairs > nr_cpu_ids) {                         \
> +	if (v->xdp_queue_pairs) {                                       \

[Severity: High]
Can xdp_queue_pairs be stale here after a suspend/resume cycle, so that
virtnet_xdp_get_sq() takes the lock-free branch on send queues owned by the
stack?

The freeze path drops the XDP programs:

virtnet_freeze()
  remove_vq_common()
    _free_receive_bufs()
      RCU_INIT_POINTER(vi->rq[i].xdp_prog, NULL);

Neither virtnet_freeze() nor virtnet_restore() clears xdp_queue_pairs or
xdp_enabled. Only virtnet_xdp_set() writes xdp_queue_pairs.

For example, with nr_cpu_ids = 4, max_queue_pairs = 8 and 4 regular pairs:

1. Attaching XDP gives curr_queue_pairs = 8 and xdp_queue_pairs = 4.

2. Suspend and resume clears xdp_prog and leaves both counts unchanged.

3. ethtool -L <dev> combined 4 is accepted, because virtnet_set_channels()
   only checks rq[0].xdp_prog. Now curr_queue_pairs = 4 and xdp_queue_pairs
   is still 4.

4. Attaching XDP again runs this in virtnet_xdp_set():

	curr_qp = vi->curr_queue_pairs - vi->xdp_queue_pairs;

   This gives curr_qp = 0 and xdp_qp = 4, so both counts end up as 4.

5. virtnet_xdp_get_sq() returns sq[0 + cpu] with only __netif_tx_acquire(),
   while the stack transmits on the same sq[0..3] under the real tx lock.

In this state the old test was 4 > 4, which is false, so the tx lock was
taken. With the new test, could two producers modify the same virtqueue at
the same time and corrupt the ring state?

A related effect predates this patch. After step 3, is_xdp_raw_buffer_queue()
returns true for all four stack tx queues, so virtnet_poll_tx() and
virtnet_poll_cleantx() stop reclaiming completed skbs and tx can stall.

Would it make sense to clear xdp_queue_pairs and xdp_enabled, and reduce
curr_queue_pairs, when the freeze path drops the programs? Restoring XDP on
resume would also work.

>  		qp = v->curr_queue_pairs - v->xdp_queue_pairs;          \
>  		qp += cpu;                                              \
>  		txq = netdev_get_tx_queue(v->dev, qp);                  \

[Severity: High]
This is a pre-existing issue, but can the XDP transmit paths use this sq
while its virtqueue is being resized or reset, leading to a use-after-free of
the vring?

virtnet_tx_pause() sets the flag under the tx lock and then drops the lock:

	__netif_tx_lock_bh(txq);

	/* Prevent rx poll from accessing sq. */
	sq->reset = true;
	...
	__netif_tx_unlock_bh(txq);

virtnet_tx_resize() then calls virtqueue_resize(), and
virtnet_sq_bind_xsk_pool() calls virtqueue_reset(), both without the tx lock.
Exclusion depends on every other user of the sq testing sq->reset.

virtnet_poll_cleantx() does test it. virtnet_xdp_get_sq(), virtnet_xdp_xmit()
and the XDP_TX kick in virtnet_poll() do not. With dedicated XDP queues there
is only the __netif_tx_acquire() annotation, so that path does not wait for
the locked section in virtnet_tx_pause() either.

If XDP_TX or XDP_REDIRECT traffic is flowing on a device with
VIRTIO_F_RING_RESET, and an administrator runs ethtool -G <dev> tx N or
binds/unbinds an AF_XDP zero-copy pool, is this sequence possible?

CPU1
virtnet_set_ringparam()
  virtnet_tx_resize()
    virtnet_tx_pause()
    virtqueue_resize()
      virtqueue_resize_split()
        vring_free(&vq->vq);

CPU2
virtnet_xdp_xmit()
  virtnet_xdp_get_sq()
  virtnet_free_old_xmit()
  __virtnet_xdp_xmit_one()
    virtnet_add_outbuf()

Checking sq->reset after taking the tx lock would cover shared mode.
Dedicated mode would also need real synchronization with the reset path.

> @@ -1621,7 +1621,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
>  	typeof(vi) v = (vi);                                            \
>  									\
>  	txq = netdev_get_tx_queue(v->dev, (q) - v->sq);                 \
> -	if (v->curr_queue_pairs > nr_cpu_ids)                           \
> +	if (v->xdp_queue_pairs)                                         \
>  		__netif_tx_release(txq);                                \

[Severity: Medium]
This isn't a bug introduced by this patch, but is there anything ordering
these reads of xdp_queue_pairs and curr_queue_pairs against the xdp_prog
check in virtnet_xdp_xmit()?

On attach, virtnet_xdp_set() updates the counts and then publishes the
program with release semantics:

	vi->xdp_queue_pairs = xdp_qp;
	...
	rcu_assign_pointer(vi->rq[i].xdp_prog, prog);

virtnet_xdp_xmit() has no matching acquire:

	xdp_prog = rcu_access_pointer(rq->xdp_prog);
	if (!xdp_prog)
		return -ENXIO;

	sq = virtnet_xdp_get_sq(vi);

The control dependency does not order the later plain loads of the counts.
The memory model permits this reordering, though it has not been shown to
happen on real hardware.

If ndo_xdp_xmit() races with the first XDP attach on a weakly ordered CPU,
could virtnet_xdp_get_sq() combine a new xdp_queue_pairs with an old
curr_queue_pairs? That would select a stack-owned queue without the lock, or
underflow the unsigned qp when the old count is smaller than xdp_queue_pairs.

Could virtnet_xdp_get_sq() also read a stale 0 and take the tx lock, with
virtnet_xdp_put_sq() then re-reading a non-zero value? In that case only the
__netif_tx_release() annotation runs and the spinlock stays held.

An acquire load of xdp_prog would order the count reads. Passing the locking
decision from get to put would remove the second outcome.

>  	else                                                            \
>  		__netif_tx_unlock(txq);                                 \

[Severity: Medium]
This is a pre-existing issue, but does virtnet_xdp_xmit() lose tx statistics
for regular skbs when XDP shares the send queues with the stack?

With xdp_queue_pairs == 0 and tx NAPI enabled, start_xmit() queues skbs as
VIRTNET_XMIT_TYPE_SKB on the same send queues that XDP uses. When
virtnet_xdp_xmit() reaps them through virtnet_free_old_xmit(),
__free_old_xmit() counts them only in the napi fields:

	stats->napi_packets++;
	stats->napi_bytes += skb->len;

The exit path of virtnet_xdp_xmit() then adds only the other pair:

	u64_stats_add(&sq->stats.bytes, stats.bytes);
	u64_stats_add(&sq->stats.packets, stats.packets);

The skbs are already off the virtqueue, so no later path can count them, and
tx_packets and tx_bytes stay under-reported.

free_old_xmit() adds both pairs:

	u64_stats_add(&sq->stats.bytes, stats.bytes + stats.napi_bytes);
	u64_stats_add(&sq->stats.packets, stats.packets + stats.napi_packets);

Should virtnet_xdp_xmit() do the same?

[Severity: Medium]
This isn't a bug introduced by this patch, but should virtnet_probe() and
virtnet_restore() check the return value of virtnet_set_queues()? Both
ignore it:

	virtnet_set_queues(vi, vi->curr_queue_pairs);

virtnet_set_queues() returns -EINVAL when the device rejects the RSS or
VQ_PAIRS_SET command, and -ENOMEM when it cannot allocate the command buffer.
Both cases leave vi->curr_queue_pairs unchanged.

After a device reset only the first queue pair is active until this command
succeeds, but curr_queue_pairs already holds the larger probe-time or
pre-suspend value.

If the command fails, can frames sent on send queues above 0 never complete,
leading to stuck rings and tx timeouts? XDP in shared mode would be affected
too, since virtnet_xdp_get_sq() selects sq[cpu % curr_queue_pairs].

Could these callers fall back to one queue pair, or fail the operation?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229175058.577998-1-omermetekaya0%40gmail.com
