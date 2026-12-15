Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323190;
	b=yTazp/v/TG0OrjebiwSt3/ALfUUZe8D4guVDfNuxXv/LX2bQsJvW+KpjMYAL02QlHt9/
	 x6so0Xh+N8lW1z1K3numqzldG9Tc5SpBwt0GYhdC5cDgosGigwfvOK1gm55ZU5NP6z986
	 AJUo6BwJCyM/XW5RvSiv3gIwZWvRNEBgSH9+ngE5AiP70mj1MQSr0RSqemJx68qPVCHH/
	 fNL3Q6zaoZjSPdw5M/luED8gzMnbNcHvhwfApySTQfcLE/hZqELa6EPc2sECsucBqLDe0
	 DY9p2/58enRZZxs7BEbyTacjNPINACcq7tGGVLLJQkM8ULYaM1d4f21bllfNmUtGFHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323190;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Hs7kmyRj62za2eBM8gcBZnZqfjm0btnqQ9mjnSGlTVw=;
	b=wFtbE8SgBLI0KnKiEDM/p/31eTVTK+9LSRQh6Ql9Lcbrrz042BAQnDZfaTtoeeyJYn18
	 fZshMDIw95sYO+uXN+37RcQYXBpifcIYIqc8lhC8ZlRpBRnqezUNIr0rnwvd6CqOVmzHC
	 PDeFQAcDszHCND5eGOU//DPYQbV1uYeRCfzCJkWmrQX1DVUo8VW/8sPcDjXy5x+hbo2/X
	 fNrP0szPYiSDQ+FfDj/xTzVHlvO2hybLMX3kce0TNsmEFhEULn1AGFOjsW1PA8UKIGlf3
	 xMA+bWJrvHahcTKywloSVP/yJGahUre4EBl0yK2z2OP3e3piaiLhSgnCtjSvz+5iv/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bO8U6KbC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3734E606A31D;
	Tue, 15 Dec 2026 08:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bO8U6KbC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CAF91F01565;
	Tue, 15 Dec 2026 08:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323189;
	bh=Hs7kmyRj62za2eBM8gcBZnZqfjm0btnqQ9mjnSGlTVw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bO8U6KbCtFsRC+KzkDBw9NAnouEJ7TdA1cb0yvHBfphlcSBfs/PVAOKcxIlmsTGU0
	 HU30Zc5F+Fe09X7H1puJe68KA7MY+4GQ+3CgrRyFVdM3Y5IRIcZZVI5+l7i3WoaMOI
	 ZA/BGDbpPIxg3Wy+mGHsChp2C+CNoPvovrMF1+aTz3Sgym8tTJ0xWWBnywHjz31Bwe
	 huiu08wN+cXb8ftcQRpzHWTUOz3rsD1UqTSY+2z0n3lA/CmEYUM/WkDrQYql5tFIlo
	 KB34cJs80p0IBY0bgGpuugDlnlswrjm6O4sPLu3s8OXE5k70TF95Rf2H8XwX59ivux
	 51ocpInQf/rNA==
Message-ID: <sashiko-outbox-270202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 3/3] virtio_net: keep the XDP program across
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214082314.15115-4-yanhaishuang@cmss.chinamobile.com>
References: <20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com>
 <20261214082314.15115-4-yanhaishuang@cmss.chinamobile.com>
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
Date: Tue, 15 Dec 2026 08:26:29 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] virtio_net: restore error paths drop XDP without resetting
  driver XDP state
- [Medium] virtio_net: virtnet_xdp_set() frozen_xdp_prog guard allows
  UAF on freed queues
- [Medium] virtio_net: virtnet_restore_up() enables XDP before
  virtnet_set_queues()
- [Medium] virtio_net: virtnet_freeze() rtnl gap races xdp detach with
  virtnet_xdp_xmit()
- [Medium] virtio_net: RTNL gap in virtnet_restore_up() deadlocks
  napi_disable()
- [Low] virtio_net: virtnet_restore_xdp() skips clearing guest offloads
  after reset
--

commit 5edc7ec2368d2688623142baa9931cd30bb8b6cd
Author: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

virtio_net: keep the XDP program across suspend

This commit saves a reference to the attached XDP program in
vi->frozen_xdp_prog during virtnet_freeze() and reinstalls it across all
receive queues in virtnet_restore_up(), clearing guest offloads on resume
and handling XDP detach while suspended.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 2e854fd7f8b74..769b2a3c3c81f 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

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
Will virtnet_clear_guest_offloads() still skip disabling guest offloads
after reset when vi->guest_offloads is 0?

virtnet_clear_guest_offloads() returns early when !vi->guest_offloads,
even though device reset re-enables all negotiated offloads in
vi->guest_offloads_capable.  If a device negotiates GRO_HW offloads
without VIRTIO_NET_F_GUEST_CSUM or VIRTIO_NET_F_GUEST_HDRLEN and
rx-gro-hw was disabled via ethtool before attaching XDP,
vi->guest_offloads is 0, so the CVQ command is skipped and
receive_mergeable_xdp() drops incoming GSO packets.

Checking vi->guest_offloads_capable or calling
virtnet_set_guest_offloads(vi, 0) directly when guest offloads are
supported would avoid this.

[ ... ]

> @@ -5844,12 +5875,13 @@ static int virtnet_restore_up(struct virtio_devic=
e *vdev)
> =20
>  	virtnet_send_mac_address(vi, vi->dev->dev_addr);
>  	virtnet_restore_vlans(vi);
> +	virtnet_restore_xdp(vi);

[Severity: Medium]
Can virtnet_restore_xdp() allow XDP TX on disabled virtqueues before
virtnet_set_queues() runs?

After reset, a multiqueue device starts in single-queue mode until
virtnet_restore() calls virtnet_set_queues(vi, vi->curr_queue_pairs).
As soon as virtnet_restore_xdp() sets vi->rq[0].xdp_prog, another NIC
redirecting via devmap can enter virtnet_xdp_xmit() and kick TX
virtqueues >=3D 1 from virtnet_xdp_get_sq() before those queue pairs are
enabled on the device, dropping or stalling XDP frames.

Calling virtnet_set_queues() before virtnet_restore_xdp() and
virtnet_open() (as virtnet_probe() does) would keep the bring-up order
consistent.

> =20
>  	if (netif_running(vi->dev))
>  		err =3D virtnet_open(vi->dev);
>  	rtnl_unlock();
>  	if (err)
> -		goto err_destroy_pools;
> +		goto err_free_bufs;

[Severity: Medium]
Can releasing rtnl_lock() before handling a virtnet_open() failure
deadlock in napi_disable()?

If virtnet_open() fails, all RX NAPIs remain disabled while
netif_running(vi->dev) is still true.  Because virtnet_restore_xdp()
already cleared vi->frozen_xdp_prog and installed rq[i].xdp_prog, an
unfrozen bpf_xdp_link_release() work item can grab rtnl_lock() in the
gap before err_free_bufs:

CPU0 (resume)                        CPU1 (kworker)
virtnet_restore_up()
  rtnl_lock()
  virtnet_restore_xdp()
    vi->frozen_xdp_prog =3D NULL
    rq[i].xdp_prog =3D prog
  virtnet_open() -> fails
    (all RX NAPIs stay disabled)
  rtnl_unlock()
                                     bpf_xdp_link_release()
                                       rtnl_lock()
                                       virtnet_xdp_set(dev, NULL)
                                         virtnet_rx_pause_all()
                                           napi_disable(&rq->napi)
                                             <-- spins forever
  err_free_bufs:
    free_receive_bufs()
      rtnl_lock()  <-- blocked forever

Calling _free_receive_bufs(vi) before rtnl_unlock() on the error path
would close this window.

[ ... ]

> @@ -5858,7 +5890,10 @@ static int virtnet_restore_up(struct virtio_device=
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
> @@ -5868,6 +5903,10 @@ static int virtnet_restore_up(struct virtio_device=
 *vdev)
>  err_del_vqs:
>  	virtio_reset_device(vdev);
>  	virtnet_del_vqs(vi);
> +err_put_xdp:
> +	rtnl_lock();
> +	virtnet_put_frozen_xdp(vi);
> +	rtnl_unlock();
>  	return err;
>  }

[Severity: Medium]
Should the restore error paths also reset the driver's XDP state instead
of only dropping the program?

err_free_bufs, err_del_vqs, err_put_xdp, and a virtnet_cpu_notif_add()
failure in virtnet_restore() all release the XDP program and leave
vi->frozen_xdp_prog NULL with vi->rq freed, while vi->xdp_enabled,
vi->xdp_queue_pairs, vi->curr_queue_pairs, dev->real_num_rx_queues, and
NETDEV_XDP_ACT_NDO_XMIT in dev->xdp_features remain set.

Because the net_device stays registered with dev->xdp_state intact, a
later XDP detach or unregister_netdev() -> dev_xdp_uninstall() calls
virtnet_xdp_set(dev, NULL, NULL), bypasses the vi->frozen_xdp_prog
check, and hits a use-after-free on freed vi->rq[0].xdp_prog.  Until
then, ethtool -K rx-gro-hw also stays stuck returning -EBUSY.

[ ... ]

> @@ -6111,6 +6150,21 @@ static int virtnet_xdp_set(struct net_device *dev,=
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

virtnet_free_queues() frees vi->rq, vi->sq, and vi->ctrl without NULLing
them, and dev_xdp_attach() does not check netif_device_present(dev).  If
an XDP attach arrives while the queues are gone and vi->frozen_xdp_prog
is NULL (for instance after a failed restore or after detaching while
suspended), execution skips this guard and hits a use-after-free on
vi->rq[0].xdp_prog and the subsequent NAPI/CVQ calls.

Checking !netif_device_present(dev) (or tracking suspended state
explicitly) would also match the commit message's statement that attach
is refused while suspended.

[ ... ]

> @@ -7287,6 +7342,14 @@ static __maybe_unused int virtnet_freeze(struct vi=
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
> =20
>  	return 0;

[Severity: Medium]
Can dropping rtnl_lock() here race an XDP detach with virtnet_xdp_xmit()?

Between rtnl_unlock() and remove_vq_common() -> free_receive_bufs(),
both vi->frozen_xdp_prog and vi->rq[i].xdp_prog are non-NULL.  An
unfrozen bpf_xdp_link_release() work item can acquire rtnl_lock() and
take the vi->frozen_xdp_prog detach path, updating vi->curr_queue_pairs
and vi->xdp_queue_pairs without clearing vi->rq[i].xdp_prog or waiting
for synchronize_net().

Because virtnet_freeze_down() leaves IFF_UP set, another NIC redirecting
via devmap can still enter virtnet_xdp_xmit() concurrently:

CPU0 (freeze)          CPU1 (kworker)          CPU2 (softirq)
virtnet_freeze()
  rtnl_lock()
  frozen_xdp_prog =3D p
  rtnl_unlock()
                       bpf_xdp_link_release()
                         rtnl_lock()
                         virtnet_xdp_set(NULL)
                           curr_queue_pairs -=3D
                             xdp_queue_pairs
                                               virtnet_xdp_xmit()
                                                 rq->xdp_prog !=3D NULL
                                                 virtnet_xdp_get_sq()
                                                   qp =3D curr - xdp
                                                   <-- out-of-bounds
                           xdp_queue_pairs =3D 0
  remove_vq_common()

If vi->curr_queue_pairs drops to <=3D nr_cpu_ids between
virtnet_xdp_get_sq() and virtnet_xdp_put_sq(), virtnet_xdp_put_sq() can
also call __netif_tx_unlock() on an unacquired lock.  Clearing
vi->rq[i].xdp_prog and calling synchronize_net() under the same
rtnl_lock() before releasing it would prevent this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082314.1511=
5-1-yanhaishuang@cmss.chinamobile.com?part=3D3
