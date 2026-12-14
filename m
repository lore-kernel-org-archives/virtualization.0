Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217607;
	b=Jmyt+V8S/NxSg4U3JlnyTlrUsXr1NpxOH6Bn/1fXVOQVspoReNOPvyzmJ2gd4R3kZsev
	 8dcIPMs11IcZbUNNe8h+vn1Uko8SamocQCW6NaYBuIy0yjZWFRzQ/pWO0d8+lkD9OUBcv
	 08Zeuq85k1ozqF9Kmr6+A7DwanvPZpNvtncxUE9lFuZQYCeosFMEvNNpvBxAeR9sWYULl
	 V+pt2EeDedfMsapCJtDiHSjANxrkrMa58xKN6S7ml1AJHO0IG7MWF411kLpA4MhQLpXHW
	 tUgUvzYBIR73t9vnsp4wb8uOPGqGfFE+6jwAUbTuTvZNa4bp5WMwzWVQPQzbjO0o1mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217607;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=osdoIySy+a1qFZgYy61LhSSr0sRHaxIVx9K66NTPPPg=;
	b=KZGwBMtpf1FFVyPHUsjXC1c1DA9qq7aSBdSzR2DM18p9X/WkBMF8JknNhmLbkLwiWQXN
	 LwlQHz8Y333azc/jZhsiR0SADLsBBAph8j/zQ9hnuTPvJMhzwUd+zCAEKMtzfjstNcqtJ
	 Jy5SIoLDN305iClYQ08B3QigZX+LtYKKwWshFf9BPpOPj7GI/RXzzJ1hSYlCy+BdVNeGo
	 ur5+zdDvzi3Ddk0NFVWA5DfEorwRy9nB5UolD3k/e+Zs0L3y4Rb2d5BEm5zbMzv7e9+9u
	 jzFc7fSEAw4jbTJ3xrbJzvtXEBmaaB85Q6hu2RSFSeUTCQMW+/QDxldoOkLqewYDO5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+6se4GJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF17606A339;
	Mon, 14 Dec 2026 03:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+6se4GJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60E31F00936;
	Mon, 14 Dec 2026 03:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797217607;
	bh=osdoIySy+a1qFZgYy61LhSSr0sRHaxIVx9K66NTPPPg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H+6se4GJkoQzIxHaA7clpII8/4uhS2StthQkzzAGmS+XgL7oXWHGpB4Or9V/XhnSX
	 FlsW1PouFS7c0ztg4D7MZWfGPuz3O/mRwzBq075w132Cyf3mbaE7g/qzY6IOzBqKx6
	 /iG9ne3FH0vHVe8zJbUaMcM3niy7N+bSxJ91O87f0Mjh3pnrvrb4Sm8CQm5E8FfR3P
	 h4Y2z67wZUNibJqBRMG4BheKU0CZarsNwKf2kaTsUza0Sfe9+ve5oYWpsddtnDBXV7
	 7dASrO1qjLH4ZHOFTsJGATo3aDIKisiZ7mwEIHOlSy//Ftz+PY3N2O0/Hbr501BIIj
	 LpUBvHGTJiD/w==
Message-ID: <sashiko-outbox-267723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 2/2] vhost/vsock: account guest TX skbs to the
 device owner's memcg
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonathan Bastari Thamrin" <thamrinjonathan@gmail.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261213-vsock-l2-v2-2-90822a0ee463@gmail.com>
References: <20261213-vsock-l2-v2-0-90822a0ee463@gmail.com>
 <20261213-vsock-l2-v2-2-90822a0ee463@gmail.com>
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
Date: Mon, 14 Dec 2026 03:06:46 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] vhost/vsock: TX vq descriptor leak, stream drop, and VMM OOM on
  memcg limit
- [Medium] vhost/vsock: zero-payload OP_RW packets bypass
  GFP_KERNEL_ACCOUNT charging
- [Medium] vsock/virtio: virtio_transport_collapse_rx_queue() uncharges
  guest TX skbs
- [Medium] vhost/vsock: GFP_KERNEL_ACCOUNT stalls shared worker and
  tx_vq->mutex
- [Medium] vhost/vsock: kthread worker mode bypasses GFP_KERNEL_ACCOUNT
  memcg charging
--

commit 61dac3ba46808529ed0d6f008a503d3e326b8a57
Author: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

vhost/vsock: account guest TX skbs to the device owner's memcg

This commit changes vhost_vsock_alloc_skb() to allocate guest TX skbs that
carry payload with GFP_KERNEL_ACCOUNT so they are charged to the device
owner's memcg, while keeping zero-payload packets on GFP_KERNEL.

> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
> index 88a310390eb0a..9e6a960fb1924 100644
> --- a/drivers/vhost/vsock.c
> +++ b/drivers/vhost/vsock.c
> @@ -393,8 +393,11 @@ vhost_vsock_alloc_skb(struct vhost_virtqueue *vq,
>  	if (payload_len > len - sizeof(hdr))
>  		return NULL;
> =20
> -	/* Allocate only for the payload declared in the header. */
> -	skb =3D virtio_vsock_alloc_skb(payload_len + sizeof(hdr), GFP_KERNEL);
> +	/* Allocate only for the payload declared in the header, and only
> +	 * charge packets that carry payload, as on the TX side.
> +	 */
> +	skb =3D virtio_vsock_alloc_skb(payload_len + sizeof(hdr),
> +				     payload_len ? GFP_KERNEL_ACCOUNT : GFP_KERNEL);
>  	if (!skb)
>  		return NULL;

[Severity: High]
When the owner's memcg hits memory.max, can GFP_KERNEL_ACCOUNT trigger the
memcg OOM killer on the VMM and leak guest TX virtqueue descriptors?

Without __GFP_NORETRY or __GFP_RETRY_MAYFAIL, try_charge_memcg() invokes
mem_cgroup_oom() against the VMM's cgroup before returning -ENOMEM, which
can kill the VMM even when rx_queue buildup is driven by an unread host
socket with a large SO_VM_SOCKETS_BUFFER_SIZE.

When vhost_vsock_alloc_skb() does return NULL, vhost_vsock_handle_tx_kick()
skips vhost_add_used() without calling vhost_discard_vq_desc():

drivers/vhost/vsock.c:vhost_vsock_handle_tx_kick() {
	...
		skb =3D vhost_vsock_alloc_skb(vq, out, in);
		if (!skb) {
			vq_err(vq, "Faulted on pkt\n");
			continue;
		}
	...
		vhost_add_used(vq, head, 0);
}

Each failure permanently leaks a guest TX descriptor (leaving the guest's
TX skb and bytes_unsent unreleased) and silently drops payload from
SOCK_STREAM/SOCK_SEQPACKET connections, desynchronizing flow-control
credits.  Once the TX vring fills with leaked descriptors, all
guest-to-host traffic wedges, including uncharged control packets.

[Severity: Medium]
Can a guest bypass GFP_KERNEL_ACCOUNT charging by sending zero-length
VIRTIO_VSOCK_OP_RW packets?

virtio_transport_recv_connected() passes zero-length OP_RW packets to
virtio_transport_recv_enqueue(), and setting VIRTIO_VSOCK_SEQ_EOM in
hdr.flags prevents both tailroom coalescing and
virtio_transport_can_collapse() from merging them.  A guest can queue up to
buf_alloc / SKB_TRUESIZE(0) uncharged skbs per socket on vvs->rx_queue
while buf_used remains 0.

Checking payload_len || le16_to_cpu(hdr.op) =3D=3D VIRTIO_VSOCK_OP_RW would
charge all data packets that can stay on rx_queue while still exempting
control packets.

[Severity: Medium]
Doesn't virtio_transport_collapse_rx_queue() uncharge these guest TX skbs
when rx_queue is compacted?

When a guest sends small OP_RW packets (larger than GOOD_COPY_LEN and
smaller than MAX_COLLAPSE_LEN without VIRTIO_VSOCK_SEQ_EOM),
virtio_transport_recv_enqueue() queues them until queue_len reaches
buf_alloc / SKB_TRUESIZE(0) and calls virtio_transport_collapse_rx_queue().

That helper allocates replacement skbs with uncharged GFP_KERNEL via
virtio_vsock_alloc_linear_skb(), copies the payloads over, and frees the
original charged skbs with consume_skb().  The memcg charge then drops back
near zero while the collapsed payloads remain pinned on rx_queue, defeating
memory.max up to buf_alloc per socket.

[Severity: Medium]
Could blocking GFP_KERNEL_ACCOUNT allocations in vhost_vsock_alloc_skb()
stall the shared vhost worker and hold tx_vq->mutex across multi-second
memcg sleeps?

vhost_vsock shares one vhost worker between VSOCK_VQ_RX and VSOCK_VQ_TX,
and vhost_vsock_handle_tx_kick() holds vq->mutex across its entire packet
loop.  Exceeding memory.high lets try_charge_memcg() call
__mem_cgroup_handle_over_high() and sleep for up to 2 seconds while
tx_vq->mutex is held; at memory.max, failing packets hit continue without
advancing total_len, repeating direct-reclaim and OOM cycles up to
VHOST_VSOCK_PKT_WEIGHT (256) times per kick.

This head-of-line blocks host-to-guest traffic and control packets on the
shared worker and stalls VMM control-plane ioctls waiting on tx_vq->mutex.

[Severity: Medium]
Does GFP_KERNEL_ACCOUNT still skip memcg charging when vhost uses a kthread
worker instead of a vhost_task?

An opener of /dev/vhost-vsock can select kthread mode via
VHOST_SET_FORK_FROM_OWNER (enabled by default under
CONFIG_VHOST_ENABLE_FORK_OWNER_CONTROL), or the host can set
vhost.fork_from_owner_default=3D0.  Although vhost_kthread_worker_create()
attaches the kthread to the owner's cgroups and
vhost_run_work_kthread_list() calls kthread_use_mm(dev->mm), PF_KTHREAD
stays set and current->active_memcg is NULL.

Because current_obj_cgroup() -> current_objcg_update() returns NULL for
PF_KTHREAD tasks and falls back to root_mem_cgroup, slab and page charging
are skipped completely in kthread mode, letting any memcg-confined opener
opt out of accounting.  Calling set_active_memcg() in
vhost_run_work_kthread_list() would make GFP_KERNEL_ACCOUNT effective in
kthread mode as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-vsock-l2-v=
2-0-90822a0ee463@gmail.com?part=3D2
