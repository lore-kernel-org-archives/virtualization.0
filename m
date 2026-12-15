Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356187;
	b=i3GtZy+t/dlZETVho1pqPFqOrya89xv3D4BPb1yofFf8BBLwA2Vx8NQzl8qd6OCgwQ3O
	 uRkpCwyWkqQH8uvWXmpEapUr6CiFsX0xvYR7TU0fU3uqVRpIqgy6Rq0UQWP49Tn/FL62H
	 rV7F82CiKgQlD08wAdcSePwzQX5NE0T+5u8jyzBb0G9i4IHrwwqSSyaiBRRa9tbalnYu9
	 a4dBB3eZotWJ5TRiiU353uNQCiO4XYdH8ey6HUjpfmDzT7cqeZnAXGarxZJOAUVl6K1KR
	 T8aJptfS9gasneIgWSseAZofRZVbwar5O0m+/RRMlR12DvnpNRev64vwSjH3yWu30OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356187;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ekr8hN0I+IDFxGi/qUKEr055tk3qknYOGLhRk8c+a/k=;
	b=dBCKzE4XF5bgrbjlayaI4kmCYyThWDsdrolLgdxPiZaMCtDOaNg4Rww4eCXa2D2eCZAZ
	 Wdz6skxd4ofcHLrIVq3yBXYYH6D2Zoy1OH1gqHS580fVYspj8kRm+CKFXapv0DlnI5CZ4
	 JmC/M7AI4dgUUAfeV6Ow7rdTusW/T305/vKOwH5nL2a1EijiKCWuII9N8vsZbeR+IWiJC
	 Hnu/e+EAul5u/MFdwRv0CO24bULL70Hy7Ur0twV/eDMZJwDPDziEtop/IrVmtOgagALTH
	 4s0+Ru9D5RbmLsxL0etb1Sa9lHIuLM3v3oscO6FQ1OaRc6nUAvWv4endmdBro13ZjAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4ejA5LH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB399606A334;
	Tue, 15 Dec 2026 17:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4ejA5LH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8709C1F01564;
	Tue, 15 Dec 2026 17:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356187;
	bh=ekr8hN0I+IDFxGi/qUKEr055tk3qknYOGLhRk8c+a/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W4ejA5LHNSRFxDGZPZ7pq1BSJruosYEmk03yyTgZ2UM/9j94nVa05OPmma56fIZZp
	 zd0dlp+tN5d3Qgoa0bWWfdZHiGSTa68AB7ixj8R/YH3gXRBplZEvW0iqgievqf+3ZJ
	 fpANncnGuK8NrytQsmkATrdyBJFyBu1dYKpM+DIWBcDehC6vuoOyII4mWzkCPGMLeq
	 ZITTBjui1y/biWJ6LLlaqAPa1kNCRgfYpM21NKtUoGam1zqgQicFSkb6t/TKZl7pzB
	 YnvwV5B+Z5UCG1j/1o1FkCHEdAHFkGTQpqxTfATF2UWcd78fXeRzmRDfvmu0ib/Wnk
	 vQrV8R7wUVl2g==
Message-ID: <sashiko-outbox-271167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 2/4] vsock/virtio: charge the skb built by
 receive queue collapse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonathan Bastari Thamrin" <thamrinjonathan@gmail.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261215-vsock-l2-v3-2-5baf349c006b@gmail.com>
References: <20261215-vsock-l2-v3-0-5baf349c006b@gmail.com>
 <20261215-vsock-l2-v3-2-5baf349c006b@gmail.com>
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
Date: Tue, 15 Dec 2026 17:36:27 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] vsock/virtio: loopback collapse uncharges skbs and bypasses
  memcg memory.max
- [High] vsock/virtio: __GFP_NORETRY collapse failure resets sockets
  with ENOBUFS
- [Medium] vsock/virtio: collapse GFP_KERNEL_ACCOUNT stalls vq->mutex on
  memory.high
--

commit a1df437c54d19b2aacbbd868282d492107972032
Author: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

vsock/virtio: charge the skb built by receive queue collapse

This commit changes virtio_transport_collapse_rx_queue() to allocate
collapsed skbs with GFP_KERNEL_ACCOUNT | __GFP_NORETRY | __GFP_NOWARN so
the replacement skb is charged to the delivering context's memcg.

> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virt=
io_transport_common.c
> index 198ddf6765dd1..cbd69fb8bf4fa 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -541,8 +541,15 @@ virtio_transport_collapse_rx_queue(struct virtio_vso=
ck_sock *vvs,
>  				goto next;
>  			}
> =20
> +			/* The merged skb replaces charged ones, so charge it
> +			 * too, to the context delivering the packet (for vhost,
> +			 * the device owner). Failing is fine: the queue is
> +			 * just left as it is.
> +			 */
>  			new_skb =3D virtio_vsock_alloc_linear_skb(alloc_size +
> -					VIRTIO_VSOCK_SKB_HEADROOM, GFP_KERNEL);
> +					VIRTIO_VSOCK_SKB_HEADROOM,
> +					GFP_KERNEL_ACCOUNT | __GFP_NORETRY |
> +					__GFP_NOWARN);
>  			if (!new_skb)
>  				break;
> =20

[Severity: High]
Can an unprivileged user bypass memcg memory.max over vsock_loopback here?

On loopback, vsock_loopback_work() runs in a kworker with no user memcg, so
new_skb is left uncharged while consume_skb() uncharges the merged skbs.
The saved >=3D min_to_free check only runs before starting a second new_skb,
so the first one greedily merges up to MAX_COLLAPSE_LEN (~32 KiB).

With SO_VM_SOCKETS_BUFFER_SIZE set to 128 KiB, sending queue_max 129-byte
packets collapses the whole queue into one uncharged ~32 KiB skb.  Repeating
across loopback socket pairs bypasses memory.max by two orders of magnitude
(more with MSG_ZEROCOPY) and pins unbounded uncharged kernel memory.

Charging new_skb to the socket's memcg (for example via set_active_memcg())
instead of current would close this bypass.

[Severity: High]
Does adding __GFP_NORETRY cause live connections to be reset with ENOBUFS
under memory fragmentation or near memory.max?

virtio_transport_recv_enqueue() calls collapse only when queue_len >=3D
buf_alloc / SKB_TRUESIZE(0).  If the first allocation fails,
virtio_transport_inc_rx_pkt() unconditionally fails the skb_overhead check
and virtio_transport_recv_connected() resets and closes the socket.

MAX_COLLAPSE_LEN asks for up to an order-3 linear skb with no fallback, and
__GFP_NORETRY prevents __alloc_pages_slowpath() from escalating compaction
or retrying under fragmentation.  On vhost near memory.max,
try_charge_memcg() also fails immediately before the old skbs are uncharged.

Falling back to a smaller allocation order (down to order-0) would let
collapse still make progress instead of tearing down connections.

[Severity: Medium]
Can GFP_KERNEL_ACCOUNT | __GFP_NORETRY still stall in memcg reclaim and
memory.high throttling while holding vq->mutex and lock_sock(sk)?

Because __GFP_DIRECT_RECLAIM remains set, try_charge_memcg() still runs
synchronous reclaim and drain_all_stock() at memory.max before checking
__GFP_NORETRY.

Over memory.high, once memcg_nr_pages_over_high exceeds MEMCG_CHARGE_BATCH
inside vhost_vsock_handle_tx_kick(), try_charge_memcg() calls
__mem_cgroup_handle_over_high().  That ignores __GFP_NORETRY, retries
reclaim, and can sleep up to 2 seconds in schedule_timeout_killable().

Holding vq->mutex across that stall blocks all guest-to-host vsock traffic
for the VM, and holding lock_sock(sk) prevents the host receiver's recvmsg()
from draining and uncharging the receive queue causing the pressure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-vsock-l2-v=
3-0-5baf349c006b@gmail.com?part=3D2
