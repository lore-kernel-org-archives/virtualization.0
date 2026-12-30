Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640864;
	b=cwEsszSOB3f5FaJb1by2l1CXs+7mguNccrcD+XySx1eb+XvwkB2z2kWqUfikq8kT/Qoz
	 t9g4BvagxcAIjV/T4XmCBNPNb5GJw5zvSQha0n7FKVapR3AphhYVZSEeWGggohteZNsLM
	 NJq7irgi1d9s0+IY7q+p79SmNcAJfnWDKVX+lbVwuZVzYCRRzrjOZSLhXSbV0HpD2i1tm
	 Zvr4LvMB7RrDhWJBi9nxB2iqpIVSnFPRI7cVAGNSgc32AfPYQ3h3xZ7soNnQw4Oe2IHSa
	 11wCUJptYkmHNs64GH5Trn/ESt54Bn8tXWvTZ5wkz1gPpc2izECVRPc8UPSXjXNXFXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640864;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GNAhrkDMApbVxF7fMZjOpy+z2PsCl1lYEApDGRueHRw=;
	b=NmwSdhjXI2oodEcJorBNJfIKaqLqhMHbzxQvur0REkYpyQdzDVPHBCTw9hbJzVV5Oztj
	 rmiNwV6uyHr23DvDlvtZppNt8TN2x+Sr19hGbLz2LTEv+dD9bZpWkpa+5Es1pmWuHi0yO
	 QsGr2dl1LpOBLy4nQN5cNkYYXfyADgbpCT8Ob22ZCrdQeTptx0t/Z/mzCIYcfooGlYZQR
	 Q0unVJq33yPi35JVvqh+CFYUpxrjGjTdAKZBDMZ50c9vZAUKEOLRre9a4q/EMsY8qvYp/
	 2bqi0XemjFfmxUrNIS/chkZ9Nr24q1vSsgRj636Z4LFgX7DuSPYzRU9zz+HSwgO83lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Vr9S1/V0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F76C606A682;
	Wed, 30 Dec 2026 14:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vr9S1/V0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66B861F000DA;
	Wed, 30 Dec 2026 14:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798640864;
	bh=GNAhrkDMApbVxF7fMZjOpy+z2PsCl1lYEApDGRueHRw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Vr9S1/V0FIXVCYYZlJ0Scqcm/8QGKctis3El72PZkJgS3v/PSiL/0GbYKz2Cc8yEm
	 UATJ6nXjQU3bJMhNVbb7Aw6MI3z3drcrf79dtQs9/UlJoQo121hmSVsjvR62rtT3s3
	 26lGoFCL3qgnqgoUyLHOIUb5Y6+4esSX1ld+ntIb6BmGjXAFuSMJmeuxj7biK2CweQ
	 pKOiG7vb9sWzoQxhPQt5EeACZNZ339ymvHrZWogk/Qg2ZrZSOOca6PcbJH1eJYEZbN
	 Eh4dvikNwiQ6bU3CmDqJOP9OSJXh7PlsqekmcjMCgQZvLFA7qvz3jb3AUtq2z/7cFb
	 IuSD11YQBVkdg==
Subject:
 Re: [PATCH net] virtio_net: fix out-of-bounds send queue index for XDP
From: netdev-bot+sashiko@kernel.org
To: omermetekaya0@gmail.com
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, xuanzhuo@linux.alibaba.com,
 sdf@fomichev.me, dust.li@linux.alibaba.com, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, bpf@vger.kernel.org
Date: Wed, 30 Dec 2026 14:27:42 +0000
Message-ID: <179864086292.2435140.6262498265824183102@kernel.org>
In-Reply-To: <20261228145343.299794-1-omermetekaya0@gmail.com>
References: <20261228145343.299794-1-omermetekaya0@gmail.com>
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

Critical: 0 · High: 1 (2) · Medium: 0 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch makes a non-zero vi->xdp_queue_pairs the only proof
  that dedicated XDP send queues exist.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the XDP
  transmit paths use a send queue without checking sq->reset, so they…
- [High] This problem wasn't introduced by this patch, but the rewritten
  comment above virtnet_xdp_get_sq() repeats an assumption that does not…
- [Medium] This problem wasn't introduced by this patch, but
  virtnet_xdp_get_sq() and virtnet_xdp_put_sq() each do a separate plain…
- [Medium] This problem wasn't introduced by this patch, but the tx lock
  used in shared-queue XDP mode does not serialize all writers of…

--

virtio_net: fix out-of-bounds send queue index for XDP

This commit changes virtnet_xdp_get_sq() and virtnet_xdp_put_sq() to test
vi->xdp_queue_pairs instead of comparing vi->curr_queue_pairs with nr_cpu_ids.
The goal is to use the locked, shared send queues whenever no dedicated XDP
queues were allocated, rather than indexing past the end of vi->sq[].

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3159638..69dc55b4e2636 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -1589,7 +1589,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
>  	return 0;
>  }
>  
> -/* when vi->curr_queue_pairs > nr_cpu_ids, the txq/sq is only used for xdp tx on
> +/* when vi->xdp_queue_pairs is not zero, the txq/sq is only used for xdp tx on
>   * the current cpu, so it does not need to be locked.

[Severity: High]
This is a pre-existing issue, but does the assumption in this comment hold on
PREEMPT_RT?

In the dedicated queue case, virtnet_xdp_get_sq() in drivers/net/virtio_net.c
only calls __netif_tx_acquire(), which is a sparse annotation and gives no
mutual exclusion.

On PREEMPT_RT, __local_bh_disable_ip() in kernel/softirq.c does this:

	if (IS_ENABLED(CONFIG_PREEMPT_RT_NEEDS_BH_LOCK))
		local_lock(&softirq_ctrl.lock);
	else
		migrate_disable();

Without CONFIG_PREEMPT_RT_NEEDS_BH_LOCK, the BH-disabled section stays on its
CPU but can be preempted.

Can two NAPI contexts polling different RX queues then interleave on one CPU?

NAPI for rq A
  virtnet_xdp_handler()
    virtnet_xdp_xmit()
      virtnet_xdp_get_sq()    <- picks sq from smp_processor_id()
      <preempted>

NAPI for rq B, same CPU
  virtnet_xdp_handler()
    virtnet_xdp_xmit()
      virtnet_xdp_get_sq()    <- picks the same sq

Both would modify sq->sg, the virtqueue and sq->stats with no lock held. The
devmap bq_lock covers XDP_REDIRECT through devmap, but the XDP_TX path calls
virtnet_xdp_xmit() directly and doesn't take it.

>   *
>   * Here we use marco instead of inline functions because we have to deal with
> @@ -1603,7 +1603,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
>  	typeof(vi) v = (vi);                                            \
>  	unsigned int qp;                                                \
>  									\
> -	if (v->curr_queue_pairs > nr_cpu_ids) {                         \
> +	if (v->xdp_queue_pairs) {                                       \
>  		qp = v->curr_queue_pairs - v->xdp_queue_pairs;          \
>  		qp += cpu;                                              \

[Severity: High]
Is a non-zero xdp_queue_pairs enough to show that dedicated XDP send queues
exist, when the device negotiates VIRTIO_NET_F_RSS without VIRTIO_NET_F_MQ?

virtnet_validate_features() only requires the control virtqueue for RSS, and
virtnet_probe() reads max_virtqueue_pairs when either MQ or RSS is present, so
max_queue_pairs can be greater than 1 without MQ.

In that configuration virtnet_set_queues() returns success without updating
curr_queue_pairs:

	if (!vi->has_cvq || !virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ))
		return 0;

but virtnet_xdp_set() still records the requested XDP queue count:

	err = virtnet_set_queues(vi, curr_qp + xdp_qp);
	if (err)
		goto err;
	netif_set_real_num_rx_queues(dev, curr_qp + xdp_qp);
	vi->xdp_queue_pairs = xdp_qp;

With max_queue_pairs = 8, 2 CPUs online at probe and nr_cpu_ids = 4, can qp
underflow here?

	qp = 2 - 4 + 0 = 0xfffffffe

Both netdev_get_tx_queue() and v->sq + qp would then be far out of bounds.

With max_queue_pairs = 8, nr_cpu_ids = 2 and both CPUs online, qp is equal to
cpu. That is a regular stack TX queue, so could XDP transmit on it race with
start_xmit() running on another CPU, given that the tx lock isn't taken?

The old curr_queue_pairs > nr_cpu_ids test was false in both cases and used
cpu % curr_queue_pairs under __netif_tx_lock(), so this looks like a
regression for this feature combination.

Should virtnet_set_queues() handle RSS without MQ, or should virtnet_xdp_set()
force xdp_qp to 0 when the queue count can't be changed?

>  		txq = netdev_get_tx_queue(v->dev, qp);                  \

[Severity: High]
This isn't a bug introduced by this patch, but can virtnet_xdp_get_sq() return
a send queue that is in the middle of a reset or resize?

virtnet_tx_pause() sets sq->reset under the tx lock and then drops the lock.
After that, virtnet_tx_resize() calls virtqueue_resize() and
virtnet_sq_bind_xsk_pool() calls virtqueue_reset(), both without the tx lock.

virtnet_poll_cleantx() checks for this:

	if (sq->reset) {
		__netif_tx_unlock(txq);
		return;
	}

but virtnet_xdp_get_sq(), virtnet_xdp_xmit() and the XDP_TX kick in
virtnet_poll() don't, in either the locked or the lockless branch.

If ethtool -G <dev> tx N runs during XDP_TX or XDP_REDIRECT traffic, is this
sequence possible with a split ring?

CPU1
virtnet_set_ringparam()
  virtnet_tx_resize()
    virtnet_tx_pause()          <- sets sq->reset, drops the tx lock
    virtqueue_resize()
      virtqueue_resize_split()
        vring_free()            <- frees old ring, desc_state, desc_extra

CPU2, NAPI for another RX queue
virtnet_xdp_xmit()
  virtnet_free_old_xmit()       <- uses the same vq
  __virtnet_xdp_xmit_one()

The virtqueue operations only check vq->broken, and
vp_modern_disable_vq_and_reset() only sets that under
CONFIG_VIRTIO_HARDEN_NOTIFICATION. Can this lead to a use-after-free of the old
vring, or a double free of an skb or xdp_frame?

> @@ -1621,7 +1621,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
>  	typeof(vi) v = (vi);                                            \
>  									\
>  	txq = netdev_get_tx_queue(v->dev, (q) - v->sq);                 \
> -	if (v->curr_queue_pairs > nr_cpu_ids)                           \
> +	if (v->xdp_queue_pairs)                                         \
>  		__netif_tx_release(txq);                                \

[Severity: Medium]
This is a pre-existing issue, but can this load of xdp_queue_pairs in
virtnet_xdp_put_sq() return a different value from the one used in
virtnet_xdp_get_sq()?

virtnet_xdp_set() updates the queue counts and then publishes the program with
rcu_assign_pointer(). On the reader side, virtnet_xdp_xmit() does:

	xdp_prog = rcu_access_pointer(rq->xdp_prog);
	if (!xdp_prog)
		return -ENXIO;

	sq = virtnet_xdp_get_sq(vi);

Nothing there orders the later loads of the queue counts after the program
check on a weakly ordered CPU.

virtnet_xdp_set() only pauses NAPI for its own device, so a redirect from
another device can call virtnet_xdp_xmit() during XDP attach. Could it then
see the new program with a stale xdp_queue_pairs?

  virtnet_xdp_get_sq()    <- reads 0, takes the tx lock
  virtnet_xdp_put_sq()    <- reads nr_cpu_ids, only annotates

That would leave the tx lock held. If curr_queue_pairs is stale while
xdp_queue_pairs is new, the qp subtraction in virtnet_xdp_get_sq() could also
underflow.

The window looks narrow, since the devmap path also checks
NETDEV_XDP_ACT_NDO_XMIT, which is set after the program is published. That
check is itself a plain load, though. The old test had the same double read
and the same missing ordering.

>  	else                                                            \
>  		__netif_tx_unlock(txq);                                 \

[Severity: Medium]
This isn't a bug introduced by this patch, but does the tx lock used in shared
queue mode serialize all writers of sq->stats.syncp?

When TX NAPI is disabled (napi->weight == 0), skb_xmit_done() in
drivers/net/virtio_net.c calls virtnet_tx_wake_queue() directly from the
virtqueue callback, without the tx lock:

	if (netif_tx_queue_stopped(txq)) {
		u64_stats_update_begin(&sq->stats.syncp);
		u64_stats_inc(&sq->stats.wake);
		u64_stats_update_end(&sq->stats.syncp);
		netif_tx_wake_queue(txq);
	}

If virtnet_xdp_xmit() fills the ring, check_sq_full_and_disable() stops the
queue and enables callbacks. virtnet_xdp_xmit() then updates sq->stats under
the same syncp while holding only the tx lock, which doesn't mask interrupts.
The XDP_TX kick accounting in virtnet_poll() is another writer with the same
protection.

Can the completion interrupt overlap with either of those updates on a 32-bit
kernel? That would break the u64_stats_sync rule that writers are mutually
exclusive. On 32-bit SMP, a lost sequence increment could leave the seqcount
odd, and statistics readers would spin until another update changes it.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228145343.299794-1-omermetekaya0%40gmail.com
