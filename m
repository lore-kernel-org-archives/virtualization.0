Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105125;
	b=p42089D2X7tLHzsrQhN4bUc0kjtA1XnCfO95joe1S95laag+RSFnDBUJu25Gn4S8F6LA
	 /mHXK+O5jRL+1Qa7902LYIwdZsGDtV2uM4xzCcsqClXl1fnOh7MISUYHf6zyfLSjX8OD7
	 wmnS4s7aW5WAOaLm6H81d6PJ1z8d3Dyn/UwQqI3IGM/7Pd49rIP2qDah16sU8+WJdSMmg
	 RNxpjbPJIz6BpYNwG/DWK27lj1fP3qY3X8q9fdLXz9M+KQtNCkDd9Rx9gg5Mf6qZjMTGS
	 LREvLpkNnDmfw7io3kMrMyn2LbJe7RtiwHLGs6e4uFh6QPbMd5BVJM4QpXEWYebkfsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2b3hgIAkOdwTM8YPIz5shjz7z+53RMzJRZkyntfiy6k=;
	b=y9LRjtjqDbmiRFpcrlZI1/q4lnmGX02lViUBulu1jAwpd5y3ymSFuuqVWYxo+Lt0pVWL
	 FheLcR0Ix+xLD+rwXlaa9a6zN4znP7HxWFMFI5IYrK6XomsZuuJx1+xhq4oAEefoQL3Ut
	 zMvr3+118tC4GS3sObhCRiiJs9DEc7bHu4NY8Ky5hWnNK0WKYf8h4dmFZh/SmBWM2GsNv
	 iOCXwozB7vnWJSC7Ks6E0EUe2TpmOoE0MymnibzQ97VcLiUJuDc1+niy+pH+kGwPQlfXx
	 k8sYcCL4Bt9XA1uA8TRI+EdLld3j4Myx7LwzwPFA7ABF4y0kS7w6EcFFt83HWo6K/hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWpybr1D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00686606A31A;
	Thu, 24 Dec 2026 09:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWpybr1D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FBF41F000D9;
	Thu, 24 Dec 2026 09:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105124;
	bh=2b3hgIAkOdwTM8YPIz5shjz7z+53RMzJRZkyntfiy6k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hWpybr1DT0r7osRIPEm3EHZAGgT9tuOgsjS2pl7FtCx6iwdDQRCHMssBCcDA1CXvv
	 wr/7e3s+fZOqMzV9i6DykSj35/q3mcO2TkMjew6W+S54eHtF15KPoRKFCP2bya91Nr
	 X44XkxbucjiQ1bb/0E2upzamzbDIM0bgYnboFVRxyy7Vt19pQbhbIU7G4hLTJy2s2l
	 QJKvYxEoBlRHqepZIyzuD24xJ3npeCV/NNHhXjTP48eMssztwxkdKD6UFSLYOmpvIa
	 ueX3eZOiouCWJ1eQ58ryr6mmxvH4jO2BI0zD4Ffv66vbO8FYWNIe8erAdhCCKIYJ5n
	 j6ao94EBznm9Q==
Message-ID: <sashiko-outbox-287142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v5 3/3] virtio_net: keep the XDP program across
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261223093744.5708-4-yanhaishuang@cmss.chinamobile.com>
References: <20261223093744.5708-1-yanhaishuang@cmss.chinamobile.com>
 <20261223093744.5708-4-yanhaishuang@cmss.chinamobile.com>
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
Date: Thu, 24 Dec 2026 09:38:43 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] virtio_net: missing synchronize_net() after
  netif_device_detach() races XDP TX
- [Medium] virtio_net: missing read barrier after netif_device_present()
  in ndo_xdp_xmit
- [Low] virtio_net: data race on curr_queue_pairs in init_vqs() and
  virtnet_xdp_set()
--

commit 4eb6808826801c8ad51d76c22e9619ceb166bd53
Author: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

virtio_net: keep the XDP program across suspend

This commit saves a reference to the attached XDP program during
virtnet_freeze() and reinstalls it across receive queues in
virtnet_restore_up(), while rejecting XDP transmit and attach operations
when the device is detached.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 3885eb95dc661..5a0a4ce3eb6b0 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -1688,6 +1691,16 @@ static int virtnet_xdp_xmit(struct net_device *dev,
>  	return ret;
>  }
> =20
> +static int virtnet_ndo_xdp_xmit(struct net_device *dev, int n,
> +				struct xdp_frame **frames, u32 flags)
> +{
> +	/* The queues are freed while the device is suspended */
> +	if (unlikely(!netif_device_present(dev)))
> +		return -ENXIO;
> +
> +	return virtnet_xdp_xmit(dev, n, frames, flags);
> +}

[Severity: Medium]
Can weakly ordered CPUs reorder the loads in virtnet_xdp_xmit() ahead of
the netif_device_present() check during resume?

virtnet_free_queues() frees vi->rq and vi->sq during suspend without
clearing the pointers.  During virtnet_restore_up(), init_vqs() allocates
new queue arrays and netif_device_attach() publishes them with
test_and_set_bit(__LINK_STATE_PRESENT, &dev->state).

Because netif_device_present() uses unordered test_bit() and a control
dependency does not order subsequent loads, virtnet_xdp_xmit() can
speculatively load the stale freed vi->rq or vi->sq pointers (or
uninitialized fields) before observing __LINK_STATE_PRESENT set.

That leads to a use-after-free during resume.  Pairing
netif_device_attach() with smp_rmb() (or test_bit_acquire()) here and
READ_ONCE()/WRITE_ONCE() on vi->rq and vi->sq would enforce the ordering.

[ ... ]

> @@ -6126,6 +6182,25 @@ static int virtnet_xdp_set(struct net_device *dev,=
 struct bpf_prog *prog,
>  	u16 xdp_qp =3D 0, curr_qp;
>  	int i, err;
> =20
> +	/* Suspended, or the restore failed: the queues are gone, only
> +	 * forget the program.
> +	 */
> +	if (!netif_device_present(dev)) {
> +		if (prog) {
> +			NL_SET_ERR_MSG_MOD(extack, "Device is suspended");
> +			return -EBUSY;
> +		}
> +		/* Let a running ndo_xdp_xmit() finish with the old counts */
> +		synchronize_net();
> +		virtnet_put_frozen_xdp(vi);
> +		vi->curr_queue_pairs -=3D vi->xdp_queue_pairs;

[Severity: Low]
Does this update to vi->curr_queue_pairs race with virtnet_set_affinity()
during resume?

In virtnet_restore_up(), init_vqs() runs before rtnl_lock() is acquired
while netif_device_present() is still false.  init_vqs() calls
virtnet_set_affinity() under cpus_read_lock() only, reading
vi->curr_queue_pairs four times to compute stride, stragglers, and the
loop bound.

If an XDP detach enters this branch under rtnl_lock() concurrently, the
unsynchronized write causes a data race and can leave
virtnet_set_affinity() mixing old and new queue counts, skewing IRQ
affinity and XPS mappings on the restored queues.

[ ... ]

> @@ -7311,6 +7387,18 @@ static __maybe_unused int virtnet_freeze(struct vi=
rtio_device *vdev)
> =20
>  	virtnet_cpu_notif_remove(vi);
>  	virtnet_freeze_down(vdev);
> +
> +	/* remove_vq_common() drops the XDP program, keep it for restore,
> +	 * unless it was detached after the device was detached above.
> +	 */
> +	rtnl_lock();
> +	if (vi->xdp_enabled) {
> +		vi->frozen_xdp_prog =3D rtnl_dereference(vi->rq[0].xdp_prog);
> +		if (vi->frozen_xdp_prog)
> +			bpf_prog_inc(vi->frozen_xdp_prog);
> +	}
> +	rtnl_unlock();
> +
>  	remove_vq_common(vi);
> =20
>  	return 0;

[Severity: High]
Is a synchronize_net() missing after netif_device_detach() before
remove_vq_common() tears down the virtqueues?

BPF devmap invokes virtnet_ndo_xdp_xmit() under BH/RCU without holding
netif_tx_lock, and dedicated XDP TX queues take no txq lock in
virtnet_xdp_get_sq() (shared queues also check netif_device_present()
before locking).

Without an RCU grace period after netif_device_detach(),
remove_vq_common() resets the device, detaches unused buffers, and frees
sq->vq via del_vqs() -> vring_del_virtqueue() before virtnet_free_queues()
runs synchronize_net():

CPU0                                CPU1
virtnet_ndo_xdp_xmit()
  netif_device_present() =3D=3D true
                                    virtnet_freeze_down()
                                      netif_device_detach()
                                    remove_vq_common()
                                      virtio_reset_device()
                                      free_unused_bufs()
                                      virtnet_del_vqs()
                                        vring_del_virtqueue() -> kfree(vq)
  virtnet_xdp_xmit()
    __virtnet_xdp_xmit_one(sq->vq)  <-- use-after-free

This causes a use-after-free of sq->vq and vring DMA memory (or a double
free of xdp_frame against free_unused_bufs()) when XDP_REDIRECT traffic
from another interface is active during suspend, or on the
virtnet_restore() failure path after virtnet_cpu_notif_add() fails.

Calling synchronize_net() after netif_device_detach() in
virtnet_freeze_down() would drain in-flight virtnet_ndo_xdp_xmit()
callers before queue teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223093744.5708=
-1-yanhaishuang@cmss.chinamobile.com?part=3D3
