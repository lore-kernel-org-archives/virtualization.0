Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365164;
	b=pps+WR2APMJm4nWTruVzcGly8PmSu3sjLnCieiWvGDXbZ1bNDExxo40e+HEvCMbv9wLF
	 dQ6PBJFfbeM+foWENjOg+1Oy0OyWVLE5d1CbdWJWqLxtsbAj+j7l3uaRHBQgI1SevLUwT
	 6U+hzs4GN6tjSnX19pseJ1fcLLZrWiKCDGMLKWo1tOccFKmKaLkLZ978I1E/FjwEfMuSM
	 yXbr10WHri7yfZ0d5A755DRd9yR1KKxYU2bMj8jVSxwiaeUi1rWTc115EpLNEvNJflcwM
	 w2ZutxAVE8J8RBMnCQ5XZeFBzqYxc1JNHDJqQggSM3l/N/B4TVhqSFhi+xTJ/KnUY5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365164;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BTyb4RLIc09CVIvytlyNEtUorQekUPypKeZMDhpLSWM=;
	b=F6HOCIBf76QOEtnaCEFajbcDmPmmHXOxm5gXljirlrqJyQulQdVSSSULHz/h52H/sPH1
	 L0DIpRgSAuI7COITSDaURR+zdioUUTeaemFM63zaSCAYAgEW/vSVM8Qq6FXCvnPJR8JeM
	 +e+Wqzg2KSy7iRycPEdrcvw+BtReIcOTCQejbcDn4sfSLofoOZqUy3BY6TuyXQzHbYY3q
	 zmVfnTvonh/RpMIdKrzi6keZisVcHR6cbs0hSPwbA0HqVvdwx40w4bBmb3ncBRj+qwpMa
	 UN2oiktceSVzLw0kr4YXLzriLCaFROq/5IaQi8L8t6odgMfcSB74w1tZY59Ls/nYI2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDeVc1kh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8795C606A33D;
	Sun, 27 Dec 2026 09:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDeVc1kh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AB001F008B0;
	Sun, 27 Dec 2026 09:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798365164;
	bh=BTyb4RLIc09CVIvytlyNEtUorQekUPypKeZMDhpLSWM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IDeVc1kh4I3vpTMImgrLu3GiJsaeJZrMP5IEb3mVS0yMZV815JMKxFi9mohJhU9vP
	 53moxsAzLBM9iM6kw3KkBOyR4XmuX9B5z0f+RdbMO3YmMSGzRdmx6oEkA9PtrjlaKm
	 WmURhSDtc+9gE/lA7a1i4UXwL78mY3esm3bVSSA5sS+yc4KDLaBwdsuwaDSYbnHxJ6
	 D0hq6raSBdWnbpJ5+wqvjLKU8bCPbKPm2ONug5qKbS7s5l+jHMvBPTgoNiOztEkysn
	 6vvzZ66mNhBMxQ9oXF7BxSd/M2sU8XY5cg6v05O4ondhNAgKVBLdcpDMYsHK01Fz16
	 74kQ/5j32FZdg==
Subject:
 Re: [PATCH net v5 3/3] virtio_net: keep the XDP program across suspend
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowangio@gmail.com,
 eperezma@redhat.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, kees@kernel.org,
 virtualization@lists.linux.dev, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 09:52:42 +0000
Message-ID: <179836516295.179043.6842580785458360256@kernel.org>
In-Reply-To: <20261223093744.5708-4-yanhaishuang@cmss.chinamobile.com>
References: <20261223093744.5708-4-yanhaishuang@cmss.chinamobile.com>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 3 (3) · Medium: 4 (3) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new netif_device_present() check in virtnet_ndo_xdp_xmit()
  is a point-in-time test, and the teardown side never waits for callers…
- [High] The new absent-device branch of virtnet_xdp_set() does
  'vi->curr_queue_pairs -= vi->xdp_queue_pairs', assuming the XDP queue…
- [High] virtnet_xdp_set() now relies on netif_device_present() under
  RTNL to decide whether the queues are usable, but…
- [Medium] virtnet_restore_xdp() installs the kept program and then only
  logs a warning if virtnet_set_guest_offloads(vi, 0) fails with -ENOMEM…
- [Medium] virtnet_restore_up() installs the XDP program, enables NAPI
  through virtnet_open() and attaches the device before…
- [Medium] virtnet_restore() calls virtnet_set_queues(vi,
  vi->curr_queue_pairs) without RTNL, after virtnet_restore_up() has…
- [Medium] virtio_net: missing read barrier after netif_device_present()
  in ndo_xdp_xmit
- [Low] virtnet_restore_xdp() sends VIRTIO_NET_CTRL_GUEST_OFFLOADS_SET
  whenever vi->guest_offloads_capable is non-zero, without checking that…
- [Low] virtio_net: data race on curr_queue_pairs in init_vqs() and
  virtnet_xdp_set()

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  documents that the queues are gone while the device is absent and…
- [High] This problem wasn't introduced by this patch, but freeze/restore
  loses AF_XDP zero-copy pool state in the same way it lost the XDP…
- [High] This problem wasn't introduced by this patch, but the state
  after a failed restore is still not recognised by virtnet_remove() or…
- [Medium] This problem wasn't introduced by this patch, but a reset re-
  enables every negotiated guest offload, and restore reprograms them…
- [Medium] This problem wasn't introduced by this patch, but if
  virtnet_set_queues() fails while a BPF link is being detached,…
- [Medium] This problem wasn't introduced by this patch, but on a device
  with guest GSO features and VIRTIO_NET_F_CTRL_GUEST_OFFLOADS and…

--

virtio_net: keep the XDP program across suspend

This patch keeps a reference to the XDP program in virtnet_freeze() and
reinstalls it on all receive queues in virtnet_restore_up(), clearing the
guest offloads that the reset turned back on. While the device is absent,
ndo_xdp_xmit() returns -ENXIO, a detach only drops the kept program and an
attach is refused. The kept program is released if restore fails.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 3885eb95dc661..5a0a4ce3eb6b0 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -1688,6 +1691,16 @@ static int virtnet_xdp_xmit(struct net_device *dev,
>  	return ret;
>  }
>  
> +static int virtnet_ndo_xdp_xmit(struct net_device *dev, int n,
> +				struct xdp_frame **frames, u32 flags)
> +{
> +	/* The queues are freed while the device is suspended */
> +	if (unlikely(!netif_device_present(dev)))
> +		return -ENXIO;

[Severity: Medium]
Does this check in virtnet_ndo_xdp_xmit() need a read barrier before
virtnet_xdp_xmit() loads the queue pointers?

netif_device_present() is a plain test_bit(), which has no acquire
semantics. virtnet_xdp_xmit() then does plain loads of vi->rq and
vi->sq, and only a control dependency separates them from the test. That
does not order one load against another on weakly ordered CPUs such as
arm64, powerpc or RISC-V.

virtnet_free_queues() leaves vi->rq and vi->sq pointing at freed memory
across suspend, so a load that is satisfied early can return the old
array even though the present bit is then seen as set:

CPU0                                CPU1
                                    virtnet_ndo_xdp_xmit()
                                      vi->rq loaded early, returns
                                      the freed array
virtnet_restore_up()
  init_vqs()
    virtnet_alloc_queues()
      vi->rq = new array
  virtnet_restore_xdp()
  netif_device_attach()
                                      netif_device_present() is true
                                      virtnet_xdp_xmit()
                                        reads rq->xdp_prog from the
                                        freed array

Can an XDP_REDIRECT from a device that resumed earlier hit this and use
a freed receive_queue or send_queue? The same reordering could also let
CPU1 see the new arrays before stores such as sq->vq are visible.

On the writer side, the test_and_set_bit() in netif_device_attach() is
fully ordered, but nothing on the reader side pairs with it. Would an
smp_rmb() after the netif_device_present() check, or a
test_bit_acquire() on __LINK_STATE_PRESENT, be enough here? Should the
lockless accesses to vi->rq and vi->sq also be marked with READ_ONCE()
and WRITE_ONCE()?

[Severity: High]
What waits for callers that have already passed this check in
virtnet_ndo_xdp_xmit() before the virtqueues are freed?

virtnet_freeze_down() clears the present bit and returns without a
synchronize_net(). virtnet_freeze() then goes on to remove_vq_common(), and
the only synchronize_net() on that path is in virtnet_free_queues(), after
config->del_vqs() has already freed the rings:

CPU0                                CPU1
virtnet_freeze_down()
                                    virtnet_ndo_xdp_xmit()
                                      netif_device_present() is true
                                      virtnet_xdp_xmit()
  netif_device_detach()
remove_vq_common()
  virtnet_del_vqs()
    config->del_vqs()
      vring_del_virtqueue()
        kfree(vq)
                                      virtqueue_kick_prepare(sq->vq)
    virtnet_free_queues()
      synchronize_net()

Can an XDP_REDIRECT from another device's NAPI use sq->vq after it is freed
here, or add an xdp_frame to a ring that is being drained?

The race itself predates the patch, but the commit message says
ndo_xdp_xmit() is handled while the queues are gone, and virtnet_xdp_set()
now calls synchronize_net() for the same kind of caller.

The virtnet_cpu_notif_add() failure path in virtnet_restore() has the same
detach-then-free sequence. Would a synchronize_net() after
netif_device_detach() in virtnet_freeze_down() cover both?

[Severity: High]
This is a pre-existing issue, but should the other callbacks that use the
queue arrays get the same presence check?

After a failed restore, virtnet_free_queues() has freed the arrays without
clearing the pointers, while the netdev stays registered:

drivers/net/virtio_net.c:virtnet_free_queues() {
    ...
	kfree(vi->rq);
	kfree(vi->sq);
	kfree(vi->ctrl);
    ...
}

These paths in drivers/net/virtio_net.c still index vi->rq and vi->sq
without testing netif_device_present():

  virtnet_stats(), called from dev_get_stats()
  virtnet_xsk_wakeup()
  virtnet_xdp() with XDP_SETUP_XSK_POOL, which reaches
    virtnet_xsk_pool_enable() and virtnet_xsk_pool_disable()

virtnet_xsk_wakeup() only tests netif_running(), which stays true after
netif_device_detach().

Can a plain RTM_GETLINK or /proc/net/dev read after a failed restore return
freed heap memory as counters, and can an AF_XDP wakeup schedule a
napi_struct inside the freed vi->rq?

> +
> +	return virtnet_xdp_xmit(dev, n, frames, flags);
> +}

[ ... ]

> @@ -5812,6 +5825,36 @@ static void virtnet_freeze_down(struct virtio_device *vdev)

[ ... ]

> +static void virtnet_restore_xdp(struct virtnet_info *vi)
> +{
> +	struct bpf_prog *prog = vi->frozen_xdp_prog;
> +	int i;
> +
> +	if (!prog)
> +		return;

[Severity: Medium]
This isn't a bug introduced by this patch, but what reapplies
vi->guest_offloads after the reset when no XDP program was kept?

The reset turns every negotiated guest offload back on, and this early
return in virtnet_restore_xdp() skips the only code on the restore path that
programs them.

If rx-gro-hw was turned off with ethtool -K and no program is present at
resume, does the device come back with GRO_HW active while
vi->guest_offloads and dev->features say it is off?

A program detached through the new absent-device branch of virtnet_xdp_set()
ends up in the same state. The ordinary detach path does call
virtnet_restore_guest_offloads().

> +
> +	vi->frozen_xdp_prog = NULL;
> +	bpf_prog_add(prog, vi->max_queue_pairs - 1);
> +	for (i = 0; i < vi->max_queue_pairs; i++)
> +		rcu_assign_pointer(vi->rq[i].xdp_prog, prog);
> +
> +	/* The reset turned all guest offloads back on, whatever
> +	 * vi->guest_offloads says, so clear them unconditionally.
> +	 */
> +	if (vi->guest_offloads_capable && virtnet_set_guest_offloads(vi, 0))

[Severity: Low]
Should virtnet_restore_xdp() also check that
VIRTIO_NET_F_CTRL_GUEST_OFFLOADS was negotiated before sending this command?

virtnet_probe() builds vi->guest_offloads_capable from the individual
feature bits, including VIRTIO_NET_F_GUEST_HDRLEN, independently of the
control feature. The admission check in virtnet_xdp_set() does not list
GUEST_HDRLEN among the features that need CTRL_GUEST_OFFLOADS.

With CTRL_VQ and GUEST_HDRLEN negotiated, but neither CTRL_GUEST_OFFLOADS
nor any guest GSO/CSUM feature, a program can be attached. Would every
resume then send VIRTIO_NET_CTRL_GUEST_OFFLOADS_SET without the feature, and
log two warnings when the device rejects it?

The existing attach path has the same weak guard through
virtnet_clear_guest_offloads().

> +		netdev_warn(vi->dev, "Failed to disable guest offloads for XDP\n");

[Severity: Medium]
Is a warning enough when virtnet_set_guest_offloads(vi, 0) fails with
-ENOMEM or -EINVAL in virtnet_restore_xdp()?

The program is already installed at this point, and virtnet_restore_up()
cannot see the failure, so it opens and attaches the device. The device can
then keep delivering GSO and partially checksummed packets, which are
dropped before the program runs, for example:

drivers/net/virtio_net.c:receive_small_xdp() {
    ...
	if (unlikely(hdr->hdr.gso_type))
		goto err_xdp;
    ...
}

mergeable_xdp_get_buf() has a similar check. Would an XDP_PASS program lose
that traffic until it is detached or the offloads are reprogrammed?

The normal attach path also ignores the result of
virtnet_clear_guest_offloads(). Could the restore path retry, or not install
the program when this fails?

> +}

[ ... ]

> @@ -5859,16 +5902,25 @@ static int virtnet_restore_up(struct virtio_device *vdev)
>  
>  	virtnet_send_mac_address(vi, vi->dev->dev_addr);
>  	virtnet_restore_vlans(vi);
> +	virtnet_restore_xdp(vi);

[Severity: Medium]
Can XDP transmit use send queues that the device has not enabled yet?

virtnet_restore_up() installs the program, opens the device and attaches it
before virtnet_restore() sends the queue-pairs (or RSS) command. After a
reset the device uses one queue pair until that command is accepted, but
XDP_TX and ndo_xdp_xmit() already pick a queue from the counts saved before
suspend:

drivers/net/virtio_net.c:virtnet_xdp_get_sq() {
    ...
	qp = v->curr_queue_pairs - v->xdp_queue_pairs;
	qp += cpu;
    ...
}

virtnet_restore() also ignores the return value of virtnet_set_queues(). If
that command fails, does the driver keep using the disabled XDP send queues
while resume reports success?

virtnet_xdp_set() programs the queue count, checks the result and only then
publishes the program. Could restore use the same order?

Ordinary skb transmit already had this ordering, but before this patch
rq->xdp_prog was NULL after resume, so XDP transmit could not get here.

>  
> -	if (netif_running(vi->dev))
> +	if (netif_running(vi->dev)) {
>  		err = virtnet_open(vi->dev);

[ ... ]

> +	/* Attach under RTNL, so virtnet_xdp_set() never sees the device
> +	 * absent while the queues are back in use.
> +	 */
>  	netif_tx_lock_bh(vi->dev);
>  	netif_device_attach(vi->dev);
>  	netif_tx_unlock_bh(vi->dev);
> +	rtnl_unlock();

[Severity: Medium]
Can a detach that was waiting for RTNL race with the rest of
virtnet_restore() once virtnet_restore_up() drops the lock here?

virtnet_restore() makes this call without RTNL:

	virtnet_set_queues(vi, vi->curr_queue_pairs);

CPU0                                CPU1
virtnet_restore_up()
  rtnl_unlock()
virtnet_restore()
  reads curr_queue_pairs = N
                                    virtnet_xdp_set(NULL)
                                      curr_queue_pairs = N - xdp_qp
                                      xdp_queue_pairs = 0
  virtnet_set_queues(vi, N)
    curr_queue_pairs = N

Does this leave N queue pairs in use while xdp_queue_pairs is 0 and
real_num_rx_queues is N - xdp_qp? The vi->rss_hdr replacement in
virtnet_set_queues() looks unserialized in the same way.

The unlocked call predates the patch, but the program used to be NULL after
resume, so a detach returned early without touching the counts.

Could the call move into the RTNL section, before virtnet_restore_xdp() and
virtnet_open()?

>  
>  	enable_rx_mode_work(vi);
>  	return 0;

[ ... ]

> @@ -6126,6 +6182,25 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>  	u16 xdp_qp = 0, curr_qp;
>  	int i, err;
>  
> +	/* Suspended, or the restore failed: the queues are gone, only
> +	 * forget the program.
> +	 */
> +	if (!netif_device_present(dev)) {

[Severity: High]
Is netif_device_present() reliable under RTNL on the freeze side?

virtnet_freeze_down() closes the queues in one RTNL section and clears the
present bit later, without RTNL:

drivers/net/virtio_net.c:virtnet_freeze_down() {
    ...
		rtnl_lock();
		virtnet_close(vi->dev);
		rtnl_unlock();
	}

	netif_tx_lock_bh(vi->dev);
	netif_device_detach(vi->dev);
    ...
}

If a detach takes RTNL in between, the device is still present, and
netif_running() is still true because virtnet_close() is called directly.
virtnet_xdp_set() would then skip this branch and disable NAPI a second
time:

virtnet_xdp_set()
  virtnet_rx_pause_all()
    virtnet_napi_disable()
      napi_disable()
        napi_disable_locked()

Wouldn't napi_disable_locked() then loop forever waiting for
NAPIF_STATE_SCHED and NAPIF_STATE_NPSVC to clear, with RTNL held, while
virtnet_freeze() blocks on its new rtnl_lock()?

User tasks are frozen here, but bpf_link_put() can defer the link release
with schedule_work(), which is not on a freezable workqueue.

The window predates the patch, but the new branch depends on it being
closed. Could virtnet_close() and netif_device_detach() be done in one RTNL
section, matching what the patch does on the restore side?

> +		if (prog) {
> +			NL_SET_ERR_MSG_MOD(extack, "Device is suspended");
> +			return -EBUSY;
> +		}
> +		/* Let a running ndo_xdp_xmit() finish with the old counts */
> +		synchronize_net();
> +		virtnet_put_frozen_xdp(vi);
> +		vi->curr_queue_pairs -= vi->xdp_queue_pairs;

[Severity: Low]
Can this update of vi->curr_queue_pairs in virtnet_xdp_set() race with
init_vqs() on the restore side?

virtnet_restore_up() calls init_vqs() before it takes RTNL and while the
device is still marked absent, so a detach can enter this new branch at
the same time. init_vqs() only holds cpus_read_lock() around
virtnet_set_affinity(), and this path only holds RTNL, so no common lock
protects the field.

virtnet_set_affinity() reads the count several times:

drivers/net/virtio_net.c:virtnet_set_affinity() {
    ...
	stride = max_t(int, num_cpu / vi->curr_queue_pairs, 1);
	stragglers = num_cpu >= vi->curr_queue_pairs ?
			num_cpu % vi->curr_queue_pairs :
			0;

	for (i = 0; i < vi->curr_queue_pairs; i++) {
    ...
}

If the subtraction lands between those reads, stride and stragglers are
computed for the old count while the loop runs with the new one. Would
that leave the restored queues with skewed IRQ affinity and XPS maps? It
is also a plain data race that KCSAN can report.

User tasks are normally frozen at this point, but a deferred
bpf_xdp_link_release() runs from a workqueue that is not freezable, so a
detach can still arrive in this window.

Could virtnet_restore_up() take RTNL before init_vqs(), so that the
queue setup and this branch are serialized? If that is not practical,
would it be enough for virtnet_set_affinity() to work from a single
snapshot of vi->curr_queue_pairs?

[Severity: High]
Can this subtraction in virtnet_xdp_set() take curr_queue_pairs to zero or
wrap it?

On a device with VIRTIO_NET_F_RSS but not VIRTIO_NET_F_MQ,
virtnet_set_queues() reports success without changing curr_queue_pairs:

drivers/net/virtio_net.c:virtnet_set_queues() {
    ...
	if (!vi->has_cvq || !virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ))
		return 0;
    ...
}

The attach path still records xdp_queue_pairs = nr_cpu_ids. With
max_queue_pairs = 4, two online CPUs and nr_cpu_ids = 2, both counts are 2,
so a detach while the device is absent sets curr_queue_pairs to 0.

The error from netif_set_real_num_rx_queues(dev, 0) is ignored, and the next
restore reaches this through init_vqs():

drivers/net/virtio_net.c:virtnet_set_affinity() {
    ...
	stride = max_t(int, num_cpu / vi->curr_queue_pairs, 1);
    ...
}

Does this divide by zero? With one online CPU and nr_cpu_ids = 2, the u16
would wrap to 65535 instead. Would the loop in virtnet_set_affinity() then
run past the end of vi->rq and vi->sq?

> +		vi->xdp_queue_pairs = 0;
> +		netif_set_real_num_rx_queues(dev, vi->curr_queue_pairs);
> +		xdp_features_clear_redirect_target(dev);
> +		vi->xdp_enabled = false;
> +		return 0;
> +	}
> +
>  	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS)
>  	    && (virtio_has_feature(vi->vdev, VIRTIO_NET_F_GUEST_TSO4) ||
>  	        virtio_has_feature(vi->vdev, VIRTIO_NET_F_GUEST_TSO6) ||

[Severity: Medium]
This is a pre-existing issue, but should these admission checks in
virtnet_xdp_set() also reject big_packets without mergeable buffers?

With guest GSO features and VIRTIO_NET_F_CTRL_GUEST_OFFLOADS, but without
VIRTIO_NET_F_MRG_RXBUF, virtnet_set_big_packets() sets vi->big_packets and
the attach succeeds. receive_buf() then sends every packet to receive_big(),
which builds the skb without looking at rq->xdp_prog:

drivers/net/virtio_net.c:receive_big() {
    ...
	skb = page_to_skb(vi, rq, page, 0, len, PAGE_SIZE, 0);
    ...
}

Is an attached XDP_DROP program bypassed in this configuration, both before
and after suspend? This could be handled in a separate patch.

[ ... ]

> @@ -7301,6 +7376,7 @@ static void virtnet_remove(struct virtio_device *vdev)
>  	net_failover_destroy(vi->failover);
>  
>  	remove_vq_common(vi);
> +	virtnet_put_frozen_xdp(vi);

[Severity: High]
This isn't a bug introduced by this patch, but can virtnet_remove() get as
far as this virtnet_put_frozen_xdp() after a failed restore?

virtnet_freeze() has already removed the CPU hotplug instances, and
virtnet_restore() only adds them back on success. The next virtnet_remove()
or virtnet_freeze() starts with:

virtnet_cpu_notif_remove()
  cpuhp_state_remove_instance_nocalls()
    __cpuhp_state_remove_instance()
      hlist_del(node)

Does that hlist_del() fault on the already poisoned node?

Past that point, both paths would use and free vi->rq, vi->sq and vi->ctrl
again through remove_vq_common(), since virtnet_free_queues() leaves the
pointers dangling.

The new block in virtnet_freeze() adds one more read of the freed array,
vi->rq[0].xdp_prog, followed by bpf_prog_inc(). It is gated only on
vi->xdp_enabled, which stays true after a failed restore.

>  
>  	free_netdev(vi->dev);
>  }
> @@ -7311,6 +7387,18 @@ static __maybe_unused int virtnet_freeze(struct virtio_device *vdev)
>  
>  	virtnet_cpu_notif_remove(vi);
>  	virtnet_freeze_down(vdev);
> +
> +	/* remove_vq_common() drops the XDP program, keep it for restore,
> +	 * unless it was detached after the device was detached above.
> +	 */
> +	rtnl_lock();
> +	if (vi->xdp_enabled) {
> +		vi->frozen_xdp_prog = rtnl_dereference(vi->rq[0].xdp_prog);

[Severity: Medium]
This is a pre-existing issue, but can the program kept here by
virtnet_freeze() be one that the core no longer tracks?

If virtnet_set_queues() fails while a BPF link is being detached,
virtnet_xdp_set() puts old_prog back on all queues and leaves
vi->xdp_enabled true. The core only warns about the error and then forgets
the link:

net/core/dev.c:dev_xdp_detach_link() {
    ...
	WARN_ON(dev_xdp_install(dev, mode, bpf_op, NULL, 0, NULL));
	dev_xdp_set_link(dev, mode, NULL);
	return 0;
}

Does the driver then keep running that program, with GRO_HW changes still
failing with -EBUSY, and now also carry it across suspend?

> +		if (vi->frozen_xdp_prog)
> +			bpf_prog_inc(vi->frozen_xdp_prog);
> +	}
> +	rtnl_unlock();
> +
>  	remove_vq_common(vi);

[Severity: High]
This isn't a bug introduced by this patch, but does AF_XDP zero-copy state
get lost here in the same way the XDP program was?

virtnet_freeze()->remove_vq_common()->virtnet_free_queues() frees the arrays
holding rq->xsk_pool, sq->xsk_pool, rq->xsk_buffs and sq->xsk_hdr_dma_addr
without calling virtnet_xsk_pool_disable(). Does this leak rq->xsk_buffs and
the header DMA mapping?

virtnet_restore_up() then allocates zeroed arrays and never rebinds the
pool, so zero-copy RX/TX stops while the XSK core still treats the pool as
bound.

When the socket is closed after a successful resume, rq->xsk_pool is NULL:

drivers/net/virtio_net.c:virtnet_xsk_pool_disable() {
    ...
	pool = rq->xsk_pool;

	err = virtnet_rq_bind_xsk_pool(vi, rq, NULL);
	err |= virtnet_sq_bind_xsk_pool(vi, sq, NULL);

	xsk_pool_dma_unmap(pool, 0);
    ...
}

xsk_pool_dma_unmap() passes that to xp_dma_unmap():

net/xdp/xsk_buff_pool.c:xp_dma_unmap() {
    ...
	if (!pool->dma_pages)
		return;
    ...
}

Is this a NULL pointer dereference with RTNL held by xp_release_deferred()?

>  
>  	return 0;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223093744.5708-1-yanhaishuang%40cmss.chinamobile.com
