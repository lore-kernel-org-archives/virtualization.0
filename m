Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170847;
	b=IHWbGyuGEzg7cfj+pqcfLEXyNmD3nRw42YCcVorQu0RLnmA3MMGTGAvhPuhI6vqApLza
	 wwo4rlGVJaZoCQt4S1Ct1ztboQMee/O6snxZVKV74PnAvsvH4TMfeY+DgntJmCoW7CLhV
	 5xPB4ovnarBahYkCIJw/RGWDTQmUfbB3LzG3B3lU8y7Tr9NwKNDPPvRntnDFeNG6e9IT7
	 GuxgfjmK3ohy9jdG6JqAMGnukai1DL4zjwgA1GQ/iK1jCDQ26BatBufVdb7WaV4+qwwbF
	 YJfOUDz/L5ko4yrxF3JJubKeZx1imXnAda5greu9E1Ut2Mfj//DVbz1N8MD1gNDhUbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170847;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BmH8kvB7/oHp0RCpPiQ8yiPBUQ3/GFzKZJzLjg5XINI=;
	b=f6T9LmGIqf+ywEHEMobexm1XWZ/Ph0CF4wAmbLbyvrXfJtovhmoAw+il4+E3mUTD/CEv
	 vSegSzskp62dSNrhGD3rsSJH1GWQL7ow20siCN1jf4dhqatLqUff4QqMzPB+pZQJD1UP/
	 Tnpvuq4WaMyvwUEyIvrKZz2esb5Zs458dHJM+RjghAgeSPwhDHjLTszwbFV6bnpF4R7HB
	 xq2I1E0C6Wr/yIaIoIRenm1MThjKoLLzYlA4BlqSg2hfig95QA/UoABwPNYZHeYnjBK2E
	 U9f7TtGMnKHrKCwgJ8BH3ln+ZHM4b0+oq0GhXbjHDC4/7m8iCZC1acgVyleMhRJ5oRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrsYuFhc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874A9606A32D;
	Sun, 13 Dec 2026 14:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrsYuFhc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EA911F00936;
	Sun, 13 Dec 2026 14:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797170847;
	bh=BmH8kvB7/oHp0RCpPiQ8yiPBUQ3/GFzKZJzLjg5XINI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TrsYuFhchBVeX+yS4MXnC4d9k6JDGI42D/ZrbS9pcyHurMEJYGqLMngOMaQ+As4ft
	 Gv12Zr2acBrywh8qlvId7D1qO/xqme2qnja7q5DOGH7bF5u6XR14y250l5mqjRmz92
	 Cf2FtQAg1P4965LSuL4D/m/cOEiOhxKavEw2uQwJKFhqKiYaotZGJmXXijX3iKN28Z
	 MiXCBMow9yjVl0+TniJdRaZpi0LCFxoVG2B3THALTHMfcEs8zAkKloleeL/7lj9Gie
	 5UK2SGNZ7KbU9yqwUHtDsaBpm5lX/cgmGvfkk8twWKOre2J3QZrFqVI0AR8UiRblS5
	 SUsaRoaVfYoYg==
Message-ID: <sashiko-outbox-266848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 3/3] virtio_net: keep the XDP program across
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212140643.47640-4-yanhaishuang@cmss.chinamobile.com>
References: <20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com>
 <20261212140643.47640-4-yanhaishuang@cmss.chinamobile.com>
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
Date: Sun, 13 Dec 2026 14:07:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] virtio_net: leak frozen_xdp_prog ref on init_vqs() or early
  restore failure
- [Medium] virtio_net: UAF and race in virtnet_xdp_xmit() during
  virtnet_restore_up()
- [Medium] virtio_net: race with bpf_xdp_link_release() resurrects
  detached XDP prog
- [Medium] virtio_net: unchecked virtnet_clear_guest_offloads() in
  virtnet_restore_xdp()
--

commit 1dc1dbfd4c7843dc73d87a2f6a0854b3bf2e95bf
Author: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

virtio_net: keep the XDP program across suspend

This commit saves a reference to the attached XDP program during
virtnet_freeze() and reinstalls it onto all receive queues during
virtnet_restore_up(), clearing guest offloads again and freeing the
queue references if virtnet_open() fails.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index fea8ce256eed0..158a6171b0720 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -5806,6 +5809,25 @@ static void virtnet_freeze_down(struct virtio_devi=
ce *vdev)
>  }
> =20
>  static int init_vqs(struct virtnet_info *vi);
> +static int virtnet_clear_guest_offloads(struct virtnet_info *vi);
> +static void free_receive_bufs(struct virtnet_info *vi);
> +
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
> +	virtnet_clear_guest_offloads(vi);
> +}

[Severity: Medium]
Should virtnet_restore_xdp() check the return value of
virtnet_clear_guest_offloads()?

virtnet_set_guest_offloads() can fail with -ENOMEM from kzalloc_obj()
(without logging a warning) or -EINVAL if the control virtqueue command
fails.  Ignoring the error leaves negotiated guest offloads enabled in
hardware while XDP is active, so incoming GSO and partially checksummed
packets are silently dropped in receive_small_xdp() and
mergeable_xdp_get_buf().

> @@ -5825,12 +5847,13 @@ static int virtnet_restore_up(struct virtio_devic=
e *vdev)
>  	rtnl_lock();
> =20
>  	virtnet_send_mac_address(vi, vi->dev->dev_addr);
> +	virtnet_restore_xdp(vi);
> =20
>  	if (netif_running(vi->dev)) {
>  		err =3D virtnet_open(vi->dev);
>  		if (err) {
>  			rtnl_unlock();
> -			goto err_destroy_pools;
> +			goto err_free_bufs;
>  		}
>  	}

[ ... ]

> @@ -5846,9 +5869,10 @@ static int virtnet_restore_up(struct virtio_device=
 *vdev)
>  	enable_rx_mode_work(vi);
>  	return 0;
> =20
> -err_destroy_pools:
> +err_free_bufs:
>  	virtio_reset_device(vdev);
>  	free_unused_bufs(vi);
> +	free_receive_bufs(vi);
>  	virtnet_destroy_page_pools(vi);
>  	virtnet_del_vqs(vi);
>  	return err;

[Severity: Medium]
Can publishing rq[i].xdp_prog before virtnet_open() trigger a
use-after-free of sq->vq in virtnet_xdp_xmit() if virtnet_open() fails?

Across freeze/restore, IFF_UP and NETDEV_XDP_ACT_NDO_XMIT remain set,
and devmap's __xdp_enqueue() does not check netif_device_present().
Another active NIC redirecting frames via devmap can therefore call
virtnet_xdp_xmit(), which gates solely on rq[0].xdp_prog:

CPU0                              CPU1
virtnet_restore_up()
  virtnet_restore_xdp()
    rq[i].xdp_prog =3D prog
  virtnet_open() -> err
                                  bq_xmit_all()  (BH disabled)
                                    virtnet_xdp_xmit()
                                      rq[0].xdp_prog !=3D NULL
  err_free_bufs:
    virtio_reset_device()
    free_unused_bufs()
    free_receive_bufs()
      rq[i].xdp_prog =3D NULL
    virtnet_del_vqs()
      vdev->config->del_vqs()
                                      sq =3D virtnet_xdp_get_sq()
                                      __virtnet_xdp_xmit_one(sq)
                                        <-- use-after-free of sq->vq

virtnet_del_vqs() frees every struct virtqueue via del_vqs() before
virtnet_free_queues() runs synchronize_net(), so an in-flight
virtnet_xdp_xmit() can access a freed sq->vq.  Before free_receive_bufs()
runs, virtnet_xdp_xmit() can also race on sq->vq with
virtio_reset_device() and free_unused_bufs(), or transmit onto unopened
and unconfigured TX queues before virtnet_open() and
virtnet_set_queues().

> @@ -5856,6 +5880,10 @@ static int virtnet_restore_up(struct virtio_device=
 *vdev)
>  err_del_vqs:
>  	virtio_reset_device(vdev);
>  	virtnet_del_vqs(vi);
> +	if (vi->frozen_xdp_prog) {
> +		bpf_prog_put(vi->frozen_xdp_prog);
> +		vi->frozen_xdp_prog =3D NULL;
> +	}
>  	return err;
>  }

[Severity: Medium]
Does virtnet_restore_up() leak the vi->frozen_xdp_prog reference if
init_vqs() fails?

init_vqs() returns directly on error, bypassing the bpf_prog_put() under
err_del_vqs.  The same leak happens if resume fails before
virtnet_restore() is called (for example, virtio_features_ok() failing in
virtio_device_restore_priv()) or if the device is removed while frozen,
because virtnet_remove() never releases vi->frozen_xdp_prog.

Jumping to a shared cleanup label on init_vqs() failure and putting any
remaining vi->frozen_xdp_prog in virtnet_remove() would cover both paths.

[ ... ]

> @@ -7275,6 +7303,14 @@ static __maybe_unused int virtnet_freeze(struct vi=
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
Can a concurrent bpf_xdp_link_release() race with this snapshot and end
up resurrecting a detached XDP program on resume?

bpf_link_put() schedules bpf_link_put_deferred() on system_percpu_wq,
which is not WQ_FREEZABLE, and bpf_xdp_link_release() detaches the XDP
link under rtnl_lock() without checking netif_device_present():

CPU0                              kworker (system_percpu_wq)
virtnet_freeze()
  rtnl_lock()
  vi->frozen_xdp_prog =3D rq[0].xdp_prog
  bpf_prog_inc(vi->frozen_xdp_prog)
  rtnl_unlock()
                                  bpf_xdp_link_release()
                                    rtnl_lock()
                                    dev_xdp_detach_link()
                                      virtnet_xdp_set(dev, NULL, ...)
                                        rq[i].xdp_prog =3D NULL
                                        vi->xdp_enabled =3D false
                                    rtnl_unlock()
  remove_vq_common()
...
virtnet_restore_up()
  virtnet_restore_xdp()
    rq[i].xdp_prog =3D frozen_xdp_prog  <-- resurrects detached prog

When !netif_running(dev), virtnet_xdp_set() completes cleanly while
vi->frozen_xdp_prog still holds the detached program; if
netif_running(dev) is true in this window, virtnet_xdp_set() calls
napi_disable() on queues already disabled by virtnet_close() and hangs.
A similar window exists in virtnet_restore_up() between init_vqs()
(which allocates zeroed vi->rq) and rtnl_lock(), where virtnet_xdp_set()
sees old_prog =3D=3D NULL and returns 0 early without clearing
vi->frozen_xdp_prog or vi->xdp_enabled.

After resume, the detached program runs on all RX queues while netdev
core has no XDP program attached, so userspace can neither observe nor
detach it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212140643.4764=
0-1-yanhaishuang@cmss.chinamobile.com?part=3D3
