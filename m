Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858104;
	b=jZ3Yt3shcc0q4ID805QrxmAMaDeLlDB7Gl2e2DTzjzU9pElYW+nto3Ak9s45OjWs9Lad
	 pf4tGY/xT/Vj7ycupm5ElupRkbMM3XWIje//hHTpUovAyywIPPcFk6Q4WEW8cU1r765oK
	 VK2Ujfx5/NXMUG8Of2n1rfLelDX8rCU+DyTX8ZonGwCNMmPm21fu1n+gLOrcxZScipkbR
	 +M0bQxEvmOUouEw7js7Qg2JDt1jxAqODjnk390buEtKvcZq2zshyTHd7UzI9FoXO61hHz
	 pai3C92YBF1imjTXs2vFhf31QdHP9dzZ7UTqC7dmxwWTR/dxyyUejGA4JIHO0DerXvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858104;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2dzlTHIVDwUESUAfYRUr61i77D0d5T1z7+EnrBhW5H4=;
	b=GLXY4+piZkve+EA6l7Yl/04Ko0mcL48lm5+ZPRq8Kea7WgPkjKdT9ly5HR0Ls5DTS3GK
	 WF1yAzNqhzWqJbZJfl9xb6v34NaYA6WZGWFCBtJLPb1vBC+/VNRt/uJqM1XPuS2jHLJtO
	 TiWIhFUR5OrYterMK+Xi8JqfRgKou6DL53eGlI3eBJVKnY0vRKi2eUz7QLAulmJD68NOU
	 PvvALhZ52t+sGECJmN5VbIo4Ri8sCk6KTBI+an/qKxTqr6QVBFBrP+1gKbYaxgyW6Vz8L
	 vVuv2RfqxA5sPAKtY/KTO1WGM3S+fJThC1ZuAe7QSkThxqt9DBMCqGxlqx1ULkh/Ssg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFMAHUE5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEE1606A683;
	Mon, 21 Dec 2026 13:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFMAHUE5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FD821F000D9;
	Mon, 21 Dec 2026 13:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858104;
	bh=2dzlTHIVDwUESUAfYRUr61i77D0d5T1z7+EnrBhW5H4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RFMAHUE5aBzvosqZ1XuzpqeWOJ/C9OpIl8a6UE8iOI2pQq8ezWTVv4lHGC58Jg6t0
	 Wami4tmDhexg0By8II99Lvtzwy6IFMVzvMQCE0lRL3XdnH2Wd0o4Iuk0kgdmGITKCl
	 PnOehnglN3KRIUfF6RMGiw7dh2HLwmwMw0RePmHycG2ktGra/9bZ3CFnr6kLSLfo0s
	 LMrcdd6xiv+qfmIHdDboPI+9Vn5fJepUkAHQtO0syzHu7B1kW3ydADn6NVxvWw2wwy
	 yxl1KM2vmz0+PfGCt21nNsA32OLIfiIi8kIs7lbIkx5UfNKYgOmpGUoQUu11r3N4Jt
	 uuUfOYUHbrsqg==
Message-ID: <sashiko-outbox-281651@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 3/3] virtio_net: keep the XDP program across
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261220130103.12506-4-yanhaishuang@cmss.chinamobile.com>
References: <20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com>
 <20261220130103.12506-4-yanhaishuang@cmss.chinamobile.com>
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
Date: Mon, 21 Dec 2026 13:01:44 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] virtio_net: virtnet_xdp_set() frozen_xdp_prog guard allows
  UAF on freed queues
- [Medium] virtio_net: restore error paths drop XDP without resetting
  driver XDP state
- [Medium] virtio_net: virtnet_restore_up() enables XDP before
  virtnet_set_queues()
- [Medium] virtio_net: virtnet_freeze() RTNL gap races XDP detach with
  virtnet_xdp_xmit()
- [Medium] virtio_net: RTNL gap in virtnet_restore_up() deadlocks
  napi_disable()
- [Low] virtio_net: virtnet_restore_xdp() skips clearing offloads when
  cached value 0
--

commit f0b6d0f3e8c44123cc8c24112c5f768031b22d88
Author: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

virtio_net: keep the XDP program across suspend

This commit saves a reference to the attached XDP program during
virtnet_freeze() and reinstalls it across all receive queues in
virtnet_restore_up(), while handling XDP detach while suspended and
restore failure cleanup.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 99d74e66d3eeb..4aea1d87f9c77 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -5812,6 +5815,34 @@ static void virtnet_freeze_down(struct virtio_devi=
ce *vdev)

[ ... ]

> +static void virtnet_restore_xdp(struct virtnet_info *vi)
> +{
> +	struct bpf_prog *prog =3D vi->frozen_xdp_prog;
> +	int i;
> +
> +	if (!prog)
> +		return;
> +
> +	vi->frozen_xdp_prog =3D NULL;
> +	bpf_prog_add(prog, vi->max_queue_pairs - 1);
> +	for (i =3D 0; i < vi->max_queue_pairs; i++)
> +		rcu_assign_pointer(vi->rq[i].xdp_prog, prog);
> +
> +	/* The reset turned the guest offloads back on */
> +	if (virtnet_clear_guest_offloads(vi))
> +		netdev_warn(vi->dev, "Failed to disable guest offloads for XDP\n");
> +}

[Severity: Low]
Can virtnet_clear_guest_offloads() skip clearing offloads that the reset
re-enabled?

virtnet_clear_guest_offloads() returns early when cached
vi->guest_offloads is 0.  On a device advertising GRO_HW offloads without
VIRTIO_NET_F_GUEST_CSUM or VIRTIO_NET_F_GUEST_HDRLEN, disabling rx-gro-hw
before attaching XDP leaves vi->guest_offloads at 0 while
vi->guest_offloads_capable is non-zero.

After resume, the device re-enables its capable offloads, so skipping
VIRTIO_NET_CTRL_GUEST_OFFLOADS_SET(0) leaves GSO active and
mergeable_xdp_get_buf() drops incoming GSO packets.  Checking
vi->guest_offloads_capable instead of vi->guest_offloads avoids this.

[ ... ]

> @@ -5841,12 +5872,13 @@ static int virtnet_restore_up(struct virtio_devic=
e *vdev)
> =20
>  	virtnet_send_mac_address(vi, vi->dev->dev_addr);
>  	virtnet_restore_vlans(vi);
> +	virtnet_restore_xdp(vi);

[Severity: Medium]
Does calling virtnet_restore_xdp() here enable XDP transmit before
multiqueue pairs are activated on the reset device?

virtnet_restore() only calls virtnet_set_queues(vi, vi->curr_queue_pairs)
after virtnet_restore_up() returns.  Once virtnet_restore_xdp() assigns
vi->rq[i].xdp_prog, another NIC redirecting via devmap can enter
virtnet_xdp_xmit() immediately because IFF_UP and NETDEV_XDP_ACT_NDO_XMIT
stay set across suspend, and virtnet_open() also starts XDP_TX before
multiqueue is configured.

virtnet_xdp_get_sq() then submits and kicks TX virtqueues with index >=3D 1
before VIRTIO_NET_CTRL_MQ_VQ_PAIRS_SET or RSS activates them, which can
drop or stall XDP frames.  Publishing rq[i].xdp_prog also opens
virtnet_xdp_xmit() before guest offloads are cleared and before
virtnet_open() and netif_device_attach() finish.

> =20
>  	if (netif_running(vi->dev))
>  		err =3D virtnet_open(vi->dev);
>  	rtnl_unlock();
>  	if (err)
> -		goto err_destroy_pools;
> +		goto err_free_bufs;

[Severity: Medium]
Can releasing rtnl_lock() before handling a virtnet_open() error deadlock
in napi_disable()?

When virtnet_open() fails, all RX NAPIs remain disabled while
netif_running() is still true and vi->rq[i].xdp_prog is already set.
Because bpf_link_put() schedules bpf_xdp_link_release() on the
non-freezable system_wq, an XDP detach can run in the RTNL gap:

CPU0                              CPU1 (system_wq)
virtnet_restore_up()
  rtnl_lock()
  virtnet_restore_xdp()
  virtnet_open() -> error
  rtnl_unlock()
                                  bpf_xdp_link_release()
                                    rtnl_lock()
                                    virtnet_xdp_set(dev, NULL, ...)
                                      virtnet_rx_pause_all()
                                        napi_disable()  <-- spins forever
  err_free_bufs:
    free_receive_bufs()
      rtnl_lock()  <-- blocks forever

Calling _free_receive_bufs(vi) before rtnl_unlock() on virtnet_open()
failure closes this window.

[ ... ]

> @@ -5855,7 +5887,10 @@ static int virtnet_restore_up(struct virtio_device=
 *vdev)
>  	enable_rx_mode_work(vi);
>  	return 0;
> =20
> -err_destroy_pools:
> +err_free_bufs:
> +	/* Drop the XDP program first, so ndo_xdp_xmit() stops using the queues=
 */
> +	free_receive_bufs(vi);
> +	synchronize_net();
>  	virtio_reset_device(vdev);
>  	free_unused_bufs(vi);
>  	virtnet_destroy_page_pools(vi);
> @@ -5865,6 +5900,10 @@ static int virtnet_restore_up(struct virtio_device=
 *vdev)
>  err_del_vqs:
>  	virtio_reset_device(vdev);
>  	virtnet_del_vqs(vi);
> +err_put_xdp:
> +	rtnl_lock();
> +	virtnet_put_frozen_xdp(vi);
> +	rtnl_unlock();
>  	return err;

[Severity: Medium]
Do these restore error paths leave driver XDP state out of sync after
dropping the program and freeing the queues?

err_free_bufs, err_del_vqs, and err_put_xdp (as well as
virtnet_cpu_notif_add() failure in virtnet_restore()) all drop the XDP
program and free vi->rq/vi->sq while leaving vi->xdp_enabled,
vi->xdp_queue_pairs, vi->curr_queue_pairs, dev->real_num_rx_queues, and
NETDEV_XDP_ACT_NDO_XMIT set.

Because dev->xdp_state still has the program attached, virtnet_set_features=
()
keeps rejecting rx-gro-hw changes with -EBUSY, and devmap XDP_REDIRECT can
still call virtnet_xdp_xmit() against the freed vi->rq.

[ ... ]

> @@ -6108,6 +6147,21 @@ static int virtnet_xdp_set(struct net_device *dev,=
 struct bpf_prog *prog,
>  	u16 xdp_qp =3D 0, curr_qp;
>  	int i, err;
> =20
> +	/* Suspended: the queues are gone, only forget the program */
> +	if (vi->frozen_xdp_prog) {
> +		if (prog) {
> +			NL_SET_ERR_MSG_MOD(extack, "Device is suspended");
> +			return -EBUSY;
> +		}
> +		virtnet_put_frozen_xdp(vi);
> +		vi->curr_queue_pairs -=3D vi->xdp_queue_pairs;
> +		vi->xdp_queue_pairs =3D 0;
> +		netif_set_real_num_rx_queues(dev, vi->curr_queue_pairs);
> +		xdp_features_clear_redirect_target(dev);
> +		vi->xdp_enabled =3D false;
> +		return 0;
> +	}

[Severity: Medium]
Can virtnet_xdp_set() still dereference freed queues when
vi->frozen_xdp_prog is NULL?

virtnet_free_queues() frees vi->rq, vi->sq, and vi->ctrl without clearing
the pointers to NULL, and core XDP callers such as dev_xdp_uninstall() do
not check netif_device_present().  After a failed restore (which clears
vi->frozen_xdp_prog while keeping the netdev registered), or on an attach
while suspended with no program loaded, this guard is skipped.

Execution then falls through to rtnl_dereference(vi->rq[0].xdp_prog) and
queue teardown/CVQ calls on freed slab memory, and attach while suspended
is not refused as the commit message describes.  Gating on device presence
(or clearing and checking vi->rq) instead of vi->frozen_xdp_prog would
cover all no-queue states.

[ ... ]

> @@ -7284,6 +7339,14 @@ static __maybe_unused int virtnet_freeze(struct vi=
rtio_device *vdev)
> =20
>  	virtnet_cpu_notif_remove(vi);
>  	virtnet_freeze_down(vdev);
> +
> +	/* remove_vq_common() drops the XDP program, keep it for restore */
> +	rtnl_lock();
> +	vi->frozen_xdp_prog =3D rtnl_dereference(vi->rq[0].xdp_prog);
> +	if (vi->frozen_xdp_prog)
> +		bpf_prog_inc(vi->frozen_xdp_prog);
> +	rtnl_unlock();
> +
>  	remove_vq_common(vi);

[Severity: Medium]
Can releasing rtnl_lock() before remove_vq_common() race an XDP detach
with virtnet_xdp_xmit()?

Between rtnl_unlock() and remove_vq_common() -> free_receive_bufs(), both
vi->frozen_xdp_prog and vi->rq[i].xdp_prog are non-NULL.  An asynchronous
bpf_xdp_link_release() on system_wq can take the frozen_xdp_prog shortcut
in virtnet_xdp_set() and update vi->curr_queue_pairs and
vi->xdp_queue_pairs without clearing vi->rq[i].xdp_prog or waiting for
synchronize_net():

CPU0                   CPU1 (system_wq)            CPU2 (XDP_REDIRECT)
virtnet_freeze()
  rtnl_lock()
  vi->frozen_xdp_prog =3D ...
  rtnl_unlock()
                       bpf_xdp_link_release()
                         rtnl_lock()
                         virtnet_xdp_set(NULL)
                           curr_queue_pairs -=3D ...
                                                   virtnet_xdp_xmit()
                                                     virtnet_xdp_get_sq()
                                                     <-- bad qp / lock
                           xdp_queue_pairs =3D 0
  remove_vq_common()

When vi->xdp_queue_pairs > 0, virtnet_xdp_get_sq() can compute an
out-of-bounds queue index into vi->sq[] and dev->_tx[], or take the
lockless branch while virtnet_xdp_put_sq() unlocks an unacquired
txq->_xmit_lock.  Clearing vi->rq[i].xdp_prog and calling
synchronize_net() under the same rtnl_lock() section closes this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220130103.1250=
6-1-yanhaishuang@cmss.chinamobile.com?part=3D3
