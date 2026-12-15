Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356187;
	b=5ebSBkyMv3bj8gwS287TxBVBzlm/cCB2xuLdP22+BHBZpQ5DW/scAQk1/oYBR75yzu5/
	 yWoxPO2xLGn3ZAQwC3VX06WCmZQGKhfg3eWl7t8d1me8qsQm2lzoqbFQ+Ag34/eoWAVmx
	 a+XVPZ69a1pJ3eQn8EU7Cp1i0tbA04nYrMQi/91FHjbr6M0FZoodo92NyVjllksJEosB4
	 SDcipkFqyBUffRoWEMhp9iPQy83T8keHiFmPKVD1xMvIs8MrixSQ8A+L1RkJ8ti5WCENC
	 iXGBUsM0NUv77+DBWAaFKPqqy9GKKTs4i7tKSJUFpn0eR8bq71NzaBQ6+mY46Ej5KEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356187;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JLSyAqd3vUm+CyTu+BRavtgN+PuWsoFvDNoshsevtqA=;
	b=CXyqMh+iRdIPJLWoa9f2CV4O6Sfw/2lqJhNx/3AGwZJfA5JtDPpVWfP+9uBkKJ6f0F5S
	 0AnbbGhtbFxj/NwvxfpoYwhp9C6kLnxINjopLwZ2Yq9VhRFIFkrIigUJH9J436TYpKy/b
	 h1VB4lvKQdoY4udXgi8lTaupsR8uynxoLP6L8daREE5j6Exo45w/j5DIjK/JeQ1PYRh3j
	 C5DeR8yI4A+K/BdcwZwdL0JsFr/3Lh/aZZu4Hnw+I08kkSUOMWFIhWLN8Pdw6NHrTyss+
	 8ou8EzouQ1ILCVDdXUX+olVgUmY87LoPEHE1DxHJBgUL5ct/dFzOpF40ZLaR9FI3+6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzhNAd6R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716EE606A33D;
	Tue, 15 Dec 2026 17:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzhNAd6R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8C3F1F00936;
	Tue, 15 Dec 2026 17:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356187;
	bh=JLSyAqd3vUm+CyTu+BRavtgN+PuWsoFvDNoshsevtqA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WzhNAd6RSjjEqAWDhkxTpJNVX61ZSA1Vy2UuU3YPzPrQuoePaJlxRKBroxiH6+kVP
	 G7kenKKfeyv85CjxHePUidtmgLRaFcJRwfA6+2Bgbpbrjtk3Dpa4ZKVbozJxnYTA8m
	 Xuht6THpTfCe9ut7PVKKaIK5rmWzx6kOklV/HzpPJidVLgl10oDO4rM8dxITw3m81M
	 POUyG8M9DqYEOc2IZA3VpG5EwhYm91dvHZMCc+HU+viLJQoFxbeYtzq9fItxMugWuj
	 c0JUstxKkATj1hkYBWCwTh5mDf8Auv0vJ2CTyG/xFPfnTidZWULzzRFFDZdJbneRUB
	 +4Sr40xY78y6A==
Message-ID: <sashiko-outbox-271166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 1/4] vsock/virtio: account TX skbs to the
 =?utf-8?b?c2VuZGVy4oCZcw==?= memcg
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonathan Bastari Thamrin" <thamrinjonathan@gmail.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261215-vsock-l2-v3-1-5baf349c006b@gmail.com>
References: <20261215-vsock-l2-v3-0-5baf349c006b@gmail.com>
 <20261215-vsock-l2-v3-1-5baf349c006b@gmail.com>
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
Date: Tue, 15 Dec 2026 17:36:26 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] vsock/virtio: virtio_transport_collapse_rx_queue() drops
  loopback memcg charge
- [High] vsock/virtio: memcg reclaim under lock_sock() stalls shared RX
  workers
- [Medium] vsock/virtio: uncharged control skbs allow unbounded TX queue
  growth
- [Medium] vsock/virtio: GFP_KERNEL_ACCOUNT degrades large TX skbs to
  order-0 frags
- [Low] vsock/virtio: commit message falsely claims empty OP_RW packets
  are charged
--

commit 98c976275208c46c5b533ec2e011de1f61f60c0b
Author: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

vsock/virtio: account TX skbs to the sender's memcg

This commit changes virtio_transport_alloc_skb() to allocate
VIRTIO_VSOCK_OP_RW packets with GFP_KERNEL_ACCOUNT instead of GFP_KERNEL,
while leaving control packets allocated with GFP_KERNEL.

> All data packets (VIRTIO_VSOCK_OP_RW) are charged, including empty ones,
> since any of them can be queued on the receiver.

[Severity: Low]
Is the commit message accurate about empty VIRTIO_VSOCK_OP_RW packets?

virtio_transport_send_pkt_info() returns early when pkt_len =3D=3D 0 for
VIRTIO_VSOCK_OP_RW, and vsock_connectible_sendmsg() skips the enqueue loop
when len =3D=3D 0, so empty data packets never reach
virtio_transport_alloc_skb().

> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virt=
io_transport_common.c
> index 1e762a480df49..198ddf6765dd1 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -227,7 +227,12 @@ static struct sk_buff *virtio_transport_alloc_skb(st=
ruct virtio_vsock_pkt_info *
>  	if (!zcopy)
>  		skb_len +=3D payload_len;
> =20
> -	skb =3D virtio_vsock_alloc_skb(skb_len, GFP_KERNEL);
> +	/* Only charge data packets. Control packets (credit update,
> +	 * shutdown, reset, response) must not fail because the memcg is full.
> +	 */
> +	skb =3D virtio_vsock_alloc_skb(skb_len,
> +				     info->op =3D=3D VIRTIO_VSOCK_OP_RW ?
> +				     GFP_KERNEL_ACCOUNT : GFP_KERNEL);

[Severity: High]
Can virtio_transport_collapse_rx_queue() strip the memcg charge from queued
loopback data skbs?

On vsock_loopback, vsock_loopback_work() delivers sender-accounted skbs from
a kworker into virtio_transport_recv_enqueue().  Once the queue reaches
buf_alloc / SKB_TRUESIZE(0), virtio_transport_collapse_rx_queue() copies th=
em
into a GFP_KERNEL linear skb and frees the originals with consume_skb().

Setting SO_VM_SOCKETS_BUFFER_SIZE to 64 KiB and sending 113 packets of 280
bytes (above GOOD_COPY_LEN) merges all of them into one uncharged ~31.8 KiB
skb and drops the sender's charge back to ~1 KiB.  Repeating this across
socket pairs lets an unprivileged task pin unbounded memory past memory.max.

Even with commit "vsock/virtio: charge the skb built by receive queue
collapse", the kworker has no active memcg so current_obj_cgroup() resolves
to the root memcg and skips charging.  Using set_active_memcg() for the
collapsed skb, or socket-level memcg accounting, would preserve the charge.

[Severity: High]
Will synchronous memcg reclaim under lock_sock() stall the shared RX worker
for unrelated vsock sockets?

vsock_connectible_sendmsg() holds lock_sock(sk) across
virtio_transport_alloc_skb().  With bare GFP_KERNEL_ACCOUNT, hitting
memory.max enters synchronous memcg direct reclaim and OOM retries in
try_charge_memcg() while lock_sock(sk) is held.

When any RX packet (such as a peer VIRTIO_VSOCK_OP_CREDIT_UPDATE) arrives f=
or
that socket, virtio_transport_recv_pkt() blocks on lock_sock(sk) from the
single shared RX worker (virtio_transport_rx_work(),
vhost_vsock_handle_tx_kick(), or the host-global vsock_loopback_work()).

That freezes RX delivery for all other vsock sockets on the VM or host until
reclaim finishes.

[Severity: Medium]
Could uncharged control packets still grow the transport TX queues without
bound?

The commit message states that control packets are never queued, but
vhost_transport_send_pkt(), virtio_transport_send_pkt(), and
vsock_loopback_send_pkt() all enqueue them onto unbounded TX queues
(send_pkt_queue or pkt_queue).

An unprivileged task can alternate setsockopt(SO_VM_SOCKETS_BUFFER_SIZE) in=
 a
loop to allocate uncharged VIRTIO_VSOCK_OP_CREDIT_UPDATE skbs via
virtio_transport_notify_buffer_size().  If the TX queue is not draining (for
instance, a paused vhost_vsock guest), these skbs accumulate past memory.ma=
x.

[Severity: Medium]
Does GFP_KERNEL_ACCOUNT fragment large (32 KiB to 64 KiB) TX skbs into
order-0 pages when a cgroup sits at memory.max with reclaimable page cache?

For payloads above SKB_WITH_OVERHEAD(PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER),
virtio_vsock_alloc_skb() calls alloc_skb_with_frags(), which strips
__GFP_DIRECT_RECLAIM on every order > 0 attempt.

At memory.max, __alloc_frozen_pages_noprof() allocates order-3, order-2, and
order-1 pages and frees each after try_charge_memcg() fails without
reclaiming.  alloc_skb_with_frags() then drops order to 0 for the rest of
the packet.

As a result, a 64 KiB packet degrades from 2 order-3 fragments to 16 order-0
fragments and consumes 17 virtio TX descriptors instead of 3 in
virtio_transport_send_skb().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-vsock-l2-v=
3-0-5baf349c006b@gmail.com?part=3D1
