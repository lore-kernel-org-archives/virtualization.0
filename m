Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676986;
	b=dVZZnEfthiBJ5bhk3XvDg7OHYJgTx/raGHEXpSHFTALsLvSUCt5FAN5rPL++23AY8Mw/
	 emescjbCVqejv76ZWTopdbL++bYRO75ggTR0lQbNZg+4X6D/cVYXraksmIV2fE1pivs/J
	 iMsIL6hU3bK6Gizz9ouwXSGF5kMj2Oex62P4BvuA6KxAW16JbSv9lekUfKIP7MLH2ZbvX
	 0luhR147u+oRMgVMr2oiJY5k4JMlzu7E9JXp09rcf4XfFIsqfJiEPs6tbSbI/K2fJqiTp
	 3T0nNzh81zC0hu/I6oIZUYgnToNt07NO+Yk3jPOxSHX8GiRnZ8uf7Z+hserxUNKSLFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676986;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=C5NSvOhPQZbU2uorLicsTYGcTk1WcCI4BzciXq67270=;
	b=ys4j9ZqVr5qpPu2hdw20qg9oQe8WgX7p+Zqta6KUzzobIccZ5ZyL90yeKubyN9dIaJHc
	 /I9Le8HN+iuxhjvNg0A0p8xJSIitrS9T5nUx3SutO5l08mGJcvsf5Wr6hNhtpZgv/+VBv
	 yImMVMbVwatqRL0D+HNlxgfmfhMzZP6pDSZzH8DX5efG/EZAV+bpK9uVgFE2E6oeKiaZy
	 pVMzpb44itcioWUtdb3QJQA9cw8PqH0SQCYrOAUzaLEnJaNi75GJfFom3R81mQ6b6/aZ4
	 BS5CTsav7tY5DJmM2D6tiR2pEN4lS/CqaUN8xG5SuWC7tm9GtwkSMUdr6jcJwo++NpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOFzFN1z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 560F6606A31F;
	Thu, 31 Dec 2026 00:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOFzFN1z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241E51F000DA;
	Thu, 31 Dec 2026 00:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676986;
	bh=C5NSvOhPQZbU2uorLicsTYGcTk1WcCI4BzciXq67270=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eOFzFN1zKS4rg9ZUshp8eRzrdbDrjmSqvmthJDDAD1JHFhe9tQpWxWSvDAscktkYs
	 RC0V7nIr2Os/+0rWBMgktiPn26g1i3pGe5tyJajcufyY2yH5ERLJveFxkm2ktQVeb/
	 bsVpQboU+AMEqaXK37x3uWEyNMiljDJNgbs2cxAoFJq8AYhDDG82zVEUsi2Nil9mPm
	 yY6suZRaIpYSy+amLerr+/E7Mw0JqydceRjk9iyhFOiKzu3lgrLeNcFoP623yYE7sI
	 pug2yCQHroitvfT7L0JwYuI34c8C4EDUmfmgUsmsfVY7gJBFDrbLCWxIjeZ98Idwff
	 xIIKR20hBljWg==
Subject:
 Re: [PATCH net v6 2/3] virtio_net: restore the VLAN filter table on resume
From: netdev-bot+sashiko@kernel.org
To: yanhaishuang@cmss.chinamobile.com
Cc: netdev@vger.kernel.org, mst@redhat.com, jasowangio@gmail.com,
 eperezma@redhat.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, kees@kernel.org,
 fan.jiaming@hotmail.com, virtualization@lists.linux.dev, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 31 Dec 2026 00:29:44 +0000
Message-ID: <179867698472.2435140.14963090288946814017@kernel.org>
In-Reply-To: <20261227022852.12286-3-yanhaishuang@cmss.chinamobile.com>
References: <20261227022852.12286-3-yanhaishuang@cmss.chinamobile.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 (2) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] A VLAN ID deleted while the device is detached stays set in
  vi->active_vlans, and virtnet_restore_vlans() programs it back into…
- [Low] virtio_net: virtnet_restore_vlans() under-reports or skips
  broken-cvq warning

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but if
  virtnet_restore() fails, a later unbind, hot-unplug or module unload…
- [Medium] This problem wasn't introduced by this patch, but the restore
  path does not reapply the guest offload setting after the device reset.
- [Medium] This problem wasn't introduced by this patch, but global
  interrupt coalescing values set with ethtool are not sent to the…

--

virtio_net: restore the VLAN filter table on resume

Suspend resets the device and empties its VLAN filter table, so tagged
packets are dropped after resume once promiscuous mode is off. This patch
tracks the VLAN IDs added through ndo_vlan_rx_add_vid() in a bitmap and sends
them to the device again from virtnet_restore_up().

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 1fab45cd8c5d1..091e26caaee88 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -4008,6 +4012,8 @@ static int virtnet_vlan_rx_kill_vid(struct net_device *dev,
>  	__virtio16 *_vid __free(kfree) = NULL;
>  	struct scatterlist sg;
>  
> +	clear_bit(vid, vi->active_vlans);
> +
>  	_vid = kzalloc_obj(*_vid);
>  	if (!_vid)
>  		return -ENOMEM;

[ ... ]

> @@ -5839,6 +5875,9 @@ static int virtnet_restore_up(struct virtio_device *vdev)
>  
>  	virtio_device_ready(vdev);
>  
> +	/* The device is detached, so active_vlans can't change */
> +	virtnet_restore_vlans(vi);
> +

[Severity: Medium]
Can this program a VLAN ID back into the device after the stack has already
deleted it?

The bitmap can't change while the device is detached, but the set of VLANs
the stack wants still can. Between netif_device_detach() in
virtnet_freeze_down() and netif_device_attach() in virtnet_restore_up(), the
VLAN core skips the driver callback:

net/8021q/vlan_core.c:vlan_kill_rx_filter_info() {
    ...
	if (netif_device_present(dev))
		return dev->netdev_ops->ndo_vlan_rx_kill_vid(dev, proto, vid);
	else
		return -ENODEV;
}

so the clear_bit() in virtnet_vlan_rx_kill_vid() never runs. The core entry
is dropped anyway:

net/8021q/vlan_core.c:__vlan_vid_del() {
    ...
	err = vlan_kill_rx_filter_info(dev, proto, vid);
	if (err && dev->reg_state != NETREG_UNREGISTERING)
		netdev_warn(dev, "failed to kill vid %04x/%d\n", proto, vid);

	list_del(&vid_info->list);
	kfree(vid_info);
    ...
}

Frozen user tasks don't seem to prevent such a deletion. If a VLAN device was
moved into a namespace whose last reference was dropped just before suspend,
the cleanup runs from netns_wq, which is not freezable:

default_device_exit_batch()
  unregister_vlan_dev()
    vlan_vid_del(real_dev, ...)

On resume, virtnet_restore_vlans() then sends VIRTIO_NET_CTRL_VLAN_ADD for the
stale ID, and no VIRTIO_NET_CTRL_VLAN_DEL follows. The device keeps accepting
that VLAN until the ID is added and removed again or the driver is re-probed,
and the stale ID is replayed on every later suspend cycle.

Would it work to drop the bits that are no longer in the core VLAN list before
replaying them, in the same RTNL section that re-attaches the device?

>  	rtnl_lock();
>  
>  	virtnet_send_mac_address(vi, vi->dev->dev_addr);

[Severity: High]
This isn't a bug introduced by this patch, but what happens on device removal
if virtnet_restore() in drivers/net/virtio_net.c fails?

virtnet_freeze() has already removed the CPU hotplug instances and deleted the
virtqueues. If virtnet_restore_up() or virtnet_cpu_notif_add() then returns an
error, for example on an allocation failure, virtio_device_restore_priv() in
drivers/virtio/virtio.c only sets VIRTIO_CONFIG_S_FAILED and leaves the driver
bound.

A later unbind, hot-unplug or module unload still calls virtnet_remove(),
which repeats the teardown:

virtio_dev_remove()
  virtnet_remove()
    virtnet_cpu_notif_remove()
      __cpuhp_state_remove_instance()
        hlist_del(node)

Doesn't this hlist_del() run on a node that the first removal already
poisoned, and oops with cpus_read_lock() and cpuhp_state_mutex held?

If execution got past that, remove_vq_common()->free_unused_bufs() would use
the freed virtqueues. As of this commit, vi->rq, vi->sq and vi->ctrl were also
freed by virtnet_free_queues() during freeze and could be freed again.

The later patch in this series, "virtio_net: keep the XDP program across
suspend", keeps the queue arrays allocated, which removes the double free of
the arrays. The second hlist_del() and the stale virtqueue pointers remain.

[Severity: Medium]
This is a pre-existing issue, but should virtnet_restore_up() in
drivers/net/virtio_net.c also reapply the guest offload setting here?

The reset and feature negotiation turn all negotiated guest offloads back on.
If rx-gro-hw was turned off before suspend with:

    ethtool -K <dev> rx-gro-hw off

then virtnet_set_features() sent the reduced mask and saved it in
vi->guest_offloads, but neither virtnet_restore_up() nor virtnet_restore()
sends it again. After resume, can the device coalesce packets while the
feature still reads as off?

The XDP case has the same cause and is fixed by the later patch in this
series, "virtio_net: keep the XDP program across suspend". That patch only
calls virtnet_set_guest_offloads() when vi->xdp_enabled is set, so the
rx-gro-hw case remains at the end of the series.

[Severity: Medium]
This is also a pre-existing issue, but are the global interrupt coalescing
values lost across the same reset?

Values set with ethtool -C are sent by virtnet_send_notf_coal_cmds() in
drivers/net/virtio_net.c and cached in vi->intr_coal_tx and vi->intr_coal_rx.
Those commands are only sent from the ethtool path, so neither
virtnet_restore_up() nor virtnet_restore() programs them again.

After resume, ethtool -c still returns the cached values:

	ec->rx_coalesce_usecs = vi->intr_coal_rx.max_usecs;
	ec->tx_coalesce_usecs = vi->intr_coal_tx.max_usecs;

while the device runs with its reset defaults. The global values are still not
restored at the end of the series.

[ ... ]

> @@ -5824,6 +5830,36 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
>  
>  static int init_vqs(struct virtnet_info *vi);
>  
> +static void virtnet_restore_vlans(struct virtnet_info *vi)
> +{
> +	unsigned int vid, failed = 0;
> +	struct scatterlist sg;
> +	__virtio16 *_vid;
> +
> +	if (!vi->active_vlans || bitmap_empty(vi->active_vlans, VLAN_N_VID))
> +		return;
> +
> +	_vid = kzalloc_obj(*_vid);
> +	if (!_vid) {
> +		netdev_warn(vi->dev, "Failed to restore the VLAN filter table\n");
> +		return;
> +	}
> +	sg_init_one(&sg, _vid, sizeof(*_vid));
> +
> +	for_each_set_bit(vid, vi->active_vlans, VLAN_N_VID) {
> +		*_vid = cpu_to_virtio16(vi->vdev, vid);
> +		if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
> +					  VIRTIO_NET_CTRL_VLAN_ADD, &sg))
> +			failed++;
> +		if (virtqueue_is_broken(vi->cvq))
> +			break;
> +	}
> +	kfree(_vid);
> +
> +	if (failed)
> +		netdev_warn(vi->dev, "Failed to restore %u VLAN IDs\n", failed);
> +}
> +
>  static int virtnet_restore_up(struct virtio_device *vdev)
>  {
>  	struct virtnet_info *vi = vdev->priv;

[Severity: Low]
This is a minor point, but can this early exit make the warning below
misleading when the control virtqueue breaks partway through the loop?

The break leaves the loop without counting the VLAN IDs that were never
sent. If several IDs are set in vi->active_vlans and vi->cvq breaks on
the first command, virtnet_send_command() returns false, failed becomes
1, and virtnet_restore_vlans() logs "Failed to restore 1 VLAN IDs" even
though none of them were restored.

The warning can also be missing altogether. The return value of
virtnet_send_command_reply() depends only on the status written by the
device:

	ok = vi->ctrl->status == VIRTIO_NET_OK;

If a command completes with VIRTIO_NET_OK and vi->cvq is then marked
broken before the virtqueue_is_broken() check here, for example on a
surprise removal, the loop stops with failed still at 0. The remaining
IDs are skipped and nothing is logged.

The control virtqueue is already unusable at that point, so only the
diagnostics are affected, but the message would point whoever is
debugging dropped tagged packets after resume in the wrong direction.

Would it make sense to include the skipped IDs in the count, or to print
a separate message saying that the restore was aborted because the
control virtqueue is broken?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227022852.12286-1-yanhaishuang%40cmss.chinamobile.com
