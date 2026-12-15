Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356189;
	b=DWja2xL8P9Fsk1Tk/uZtsv+67dXYzOmdFmbZE42R3vy7CXZtWWeZd38qGP4V6gBGpSuc
	 12e8fYnj2vMTE4wFT3KKEvk8v8zI9GoKyiK+5x+hzv1OTDYKDyiYK9E5p/WM934SvFesH
	 6oGD8ZGO0UlZAxO0VC1fdKvN4k+ucgbQKDH77P4ZuDXdNgTRfplofolp8z+dQCv4wIVIp
	 /5Ndlv2zHfPg5cPzP32t3C+4wY1377Mv2ow56uzAi9RBIJJYJT0xCK9lnrhiWVRTF0N3Z
	 lvEamejLWjFrgn57sof+j/RC9j6Rwst2YJZthIafkUUwYiDrHF0FA7m8kc+IRtNeQ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WiNxCYzXF7xcGEYDG73xCnCJXEP6GYyYhDiEQoI9sbY=;
	b=LCjtXAxava+6JLavECS/sDud9BcsAINChYdjmYy8+MGWWPRD0aNBbbWeqUlZUuy0E58J
	 51fQ0v2dXQal3I8MXmpTntLPBFHS4XHL6ODuClxTVyXNKrHoj5gzpFmmlfrYz3iQdWmOO
	 EWgXOfRyyeSM3DD74fGQNuQpgzzv1tisPnF9Yz7jUAmGw/fwLIm5aizFuyn0xMb2USfH+
	 AdP4/JAqf4N3PFNAf9dsOiEOC86VliHpRnMb27MX/1OPwKLwCvDSJ5+6OFCENCJIIh7qQ
	 dvzJjE7OfxJdgAUz1VyS4FFo+RKc/66veFE7SMYXy+H4yJxzDAFGqK7A45mpWo9WIxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cd2PLmaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B27606A31F;
	Tue, 15 Dec 2026 17:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cd2PLmaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE631F00936;
	Tue, 15 Dec 2026 17:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356189;
	bh=WiNxCYzXF7xcGEYDG73xCnCJXEP6GYyYhDiEQoI9sbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cd2PLmaTQGM4aye9Ts0ugpnqcT/XyJI8BIN1LYnQlrgL0AgxJN2G6UeUDZO76y/NC
	 A3+YSLu89Yip6QtwUgpliwiI38YcjamMYnlN5bZwUwO/0VClbRgVngr6QNMl0Pi1na
	 e98fox32hO0UIv2yDKi+Ot5Hbs3E4xQ2MXOWRF+X45nIymQbXjyiInksj85Ps/GD2a
	 WujdBOJfQkeo87vwO2mnxzsjzhq2fPgC4GjwqH9tJvYlJNx/Bzt74WV6CqB3nHjgE9
	 tw6HRcpCkFJYByEIEfCYVS4ZdI5IxRie9c3ToIF9q600PoaH3MHdVZURv8vTJy9Cax
	 MLI2Isb7tMgVw==
Message-ID: <sashiko-outbox-271169@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 4/4] vhost/vsock: account guest TX skbs to the
 device owner's memcg
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonathan Bastari Thamrin" <thamrinjonathan@gmail.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261215-vsock-l2-v3-4-5baf349c006b@gmail.com>
References: <20261215-vsock-l2-v3-0-5baf349c006b@gmail.com>
 <20261215-vsock-l2-v3-4-5baf349c006b@gmail.com>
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
Date: Tue, 15 Dec 2026 17:36:28 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] vhost/vsock: synthesized OP_RST omits vsock_remove_sock() and
  forges tap/RST
- [Medium] vhost/vsock: wrong size bounds on frag fallback in
  vhost_vsock_alloc_skb()
- [Medium] vhost/vsock: vhost_vsock_reset_nomem() sends guest RST before
  host skb alloc
- [Medium] vhost/vsock: guest_cid race in vhost_vsock_reset_nomem()
  sends cross-VM RST
- [Medium] vhost/vsock: blocking memcg charge under TX vq->mutex stalls
  on memory.high
--

commit d8edadaa3a65d080ae2d0d1ef8eecd4792bde130
Author: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

vhost/vsock: account guest TX skbs to the device owner's memcg

This commit charges guest-to-host OP_RW skbs allocated in
vhost_vsock_alloc_skb() to the device owner's memcg using
GFP_KERNEL_ACCOUNT with __GFP_NORETRY and __GFP_NOWARN, falling back to
order-0 fragmented skbs on failure and resetting the connection if
allocation still fails.

> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
> index 9948cd2314c7a..d9ee9e1c7adfb 100644
> --- a/drivers/vhost/vsock.c
> +++ b/drivers/vhost/vsock.c
> @@ -358,8 +358,49 @@ vhost_transport_cancel_pkt(struct vsock_sock *vsk)
>  	return ret;
>  }
> =20
> +/* The payload of a guest data packet could not be charged to the device
> + * owner's memcg. Like virtio_transport_recv_connected() does when a pac=
ket
> + * cannot be queued, reset the connection instead of losing data silentl=
y:
> + * send an RST to the guest and hand the host socket an RST in place of =
the
> + * data. Only reply to correctly addressed packets, so a guest cannot ma=
ke
> + * us send resets on behalf of another CID.
> + */
>  static struct sk_buff *
> -vhost_vsock_alloc_skb(struct vhost_virtqueue *vq,
> +vhost_vsock_reset_nomem(struct vhost_vsock *vsock, struct virtio_vsock_h=
dr *hdr)
> +{
> +	struct virtio_vsock_hdr *rhdr;
> +	struct sk_buff *skb, *reply;
> +
> +	if (le64_to_cpu(hdr->src_cid) =3D=3D vsock->guest_cid &&
> +	    le64_to_cpu(hdr->dst_cid) =3D=3D vhost_transport_get_local_cid()) {
> +		reply =3D virtio_vsock_alloc_skb(sizeof(*rhdr), GFP_KERNEL);
> +		if (reply) {
> +			rhdr =3D virtio_vsock_hdr(reply);
> +			memset(rhdr, 0, sizeof(*rhdr));
> +			rhdr->src_cid =3D hdr->dst_cid;
> +			rhdr->src_port =3D hdr->dst_port;
> +			rhdr->dst_cid =3D hdr->src_cid;
> +			rhdr->dst_port =3D hdr->src_port;
> +			rhdr->type =3D hdr->type;
> +			rhdr->op =3D cpu_to_le16(VIRTIO_VSOCK_OP_RST);
> +			virtio_vsock_skb_set_reply(reply);
> +			vhost_transport_send_pkt(reply, vsock->net);
> +		}
> +	}

[Severity: Medium]
Can this race with CID unhashing or reassignment and send an unsolicited
VIRTIO_VSOCK_OP_RST to a different VM?

vhost_vsock_handle_tx_kick() holds only the TX vq->mutex, while
vhost_vsock_dev_release() unhashes vsock via hash_del_rcu(&vsock->hash)
before calling vhost_vsock_stop() and vhost_vsock_flush().  Because
vhost_transport_send_pkt() looks up the target device by CID in
vhost_vsock_hash instead of queuing directly on vsock, a concurrent CID
reuse can redirect the reply:

CPU0 (vsock1 TX worker)           CPU1
vhost_vsock_reset_nomem()
  src_cid =3D=3D vsock1->guest_cid
  reply =3D virtio_vsock_alloc_skb()
                                  vhost_vsock_dev_release(vsock1)
                                    hash_del_rcu(&vsock1->hash)
                                  vhost_vsock_set_cid(vsock2, X)
                                    hash_add_rcu(...)
  vhost_transport_send_pkt(reply)
    vhost_vsock_get(X, net)  <-- finds vsock2, sends cross-VM RST

Concurrent vhost_vsock_set_cid() also updates vsock->guest_cid with a
plain store under vhost_vsock_mutex only, creating a data race with this
unlocked read and allowing an asymmetric reset if guest_cid changes
before the second check in vhost_vsock_handle_tx_kick().

> +
> +	skb =3D virtio_vsock_alloc_skb(sizeof(*hdr), GFP_KERNEL);
> +	if (!skb)
> +		return NULL;

[Severity: Medium]
If this allocation of skb fails, has vhost_vsock_reset_nomem() already
committed an irreversible VIRTIO_VSOCK_OP_RST to the guest?

When this returns NULL, vhost_vsock_handle_tx_kick() logs "Faulted on
pkt" and continues without calling virtio_transport_recv_pkt() or
vhost_add_used().  The guest closes its connection upon receiving the
queued reply, while the host socket stays open, vsock->queued_replies
remains incremented, and the TX descriptor is leaked.

Allocating skb before calling vhost_transport_send_pkt() avoids
committing the guest reset before the local allocation succeeds.

> +
> +	hdr->op =3D cpu_to_le16(VIRTIO_VSOCK_OP_RST);
> +	hdr->len =3D 0;
> +	hdr->flags =3D 0;
> +	memcpy(virtio_vsock_hdr(skb), hdr, sizeof(*hdr));
> +	return skb;
> +}

[Severity: Medium]
Does rewriting the packet into a synthesized VIRTIO_VSOCK_OP_RST leave
the host socket stuck in vsock_connected_table?

In virtio_transport_recv_connected(), case VIRTIO_VSOCK_OP_RST calls
only virtio_transport_do_close(vsk, true) and omits
vsock_remove_sock(vsk), unlike the OP_RW enqueue-failure path.  While
the host application still holds the socket open, the SOCK_DONE socket
stays in vsock_connected_table and rejects guest reconnection on the
same 4-tuple with OP_RST.

There are three related divergences from the normal enqueue-failure
path:

- vhost_vsock_handle_tx_kick() calls virtio_transport_deliver_tap_pkt()
  before checking the CIDs, so vsockmon sees a fabricated guest-to-host
  OP_RST (even for spoofed CIDs), and total_len undercounts the dropped
  payload because skb->len is 0.
- The host-to-guest OP_RST reply is sent before
  virtio_transport_recv_pkt() validates hdr->type or socket state (for
  instance TCP_CLOSING, where OP_RW is normally ignored), and because
  reply->sk is NULL it cannot be purged by vhost_transport_cancel_pkt().
- Leaving sk->sk_err at 0 makes host recvmsg() return 0 (clean EOF) on
  mid-stream data loss instead of ENOBUFS.

Marking a header-only OP_RW skb with a flag in struct
virtio_vsock_skb_cb would let virtio_transport_recv_connected() run its
existing enqueue-failure reset path and avoid all of these issues.

[ ... ]

> @@ -395,10 +436,31 @@ vhost_vsock_alloc_skb(struct vhost_virtqueue *vq,
>  	if (payload_len > len - sizeof(hdr))
>  		return NULL;
> =20
> -	/* Allocate only for the payload declared in the header. */
> -	skb =3D virtio_vsock_alloc_skb(payload_len + sizeof(hdr), GFP_KERNEL);
> -	if (!skb)
> -		return NULL;
> +	/* Allocate only for the payload declared in the header. Charge data
> +	 * packets, including empty ones, since they can be queued on the
> +	 * receiving socket. Control packets are not charged, as on the TX
> +	 * side. The charge must not reclaim hard or OOM-kill in the owner's
> +	 * memcg while we hold the vq mutex: if it fails, reset the connection.
> +	 */
> +	if (le16_to_cpu(hdr.op) =3D=3D VIRTIO_VSOCK_OP_RW) {
> +		gfp_t gfp =3D GFP_KERNEL_ACCOUNT | __GFP_NORETRY | __GFP_NOWARN;

[Severity: Medium]
Can this GFP_KERNEL_ACCOUNT | __GFP_NORETRY allocation still reclaim
hard and sleep up to 2 seconds under TX vq->mutex when the owner's memcg
is over memory.high?

Because GFP_KERNEL_ACCOUNT still sets __GFP_DIRECT_RECLAIM,
try_charge_memcg() ignores __GFP_NORETRY and synchronously calls
__mem_cgroup_handle_over_high() whenever
current->memcg_nr_pages_over_high exceeds MEMCG_CHARGE_BATCH (64 pages,
which is half of VHOST_VSOCK_WEIGHT).  __mem_cgroup_handle_over_high()
loops reclaim_high() up to 16+ times and can sleep for up to 2 seconds
(MEMCG_MAX_HIGH_DELAY_JIFFIES) while TX vq->mutex is held on the single
vhost worker shared by VSOCK_VQ_RX and VSOCK_VQ_TX.  That head-of-line
blocks host-to-guest RX and control packets and stalls VMM ioctls
waiting on TX vq->mutex such as vhost_vsock_stop().

At memory.max, try_charge_memcg() also runs two direct reclaim passes
and a cross-CPU drain_all_stock() before checking __GFP_NORETRY.
Because synthesized OP_RST skbs have skb->len =3D=3D 0, total_len advances
by only sizeof(*hdr), allowing up to VHOST_VSOCK_PKT_WEIGHT (256)
failing packets in one TX vq->mutex hold.

> +
> +		skb =3D virtio_vsock_alloc_skb(payload_len + sizeof(hdr), gfp);
> +		/* A linear skb can need a high-order page, which
> +		 * __GFP_NORETRY gives up on early. Retry with order-0
> +		 * frags so fragmentation alone doesn't reset the connection.
> +		 */
> +		if (!skb && payload_len > SKB_WITH_OVERHEAD(PAGE_SIZE))
> +			skb =3D __virtio_vsock_alloc_skb_with_frags(VIRTIO_VSOCK_SKB_HEADROOM,
> +								  payload_len, gfp);

[Severity: Medium]
Are both bounds on this fragmented skb fallback wrong?

First, there is no upper bound: for sizes above
SKB_WITH_OVERHEAD(PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER) (32,404 bytes on
4 KiB pages, including 64 KiB bulk packets), virtio_vsock_alloc_skb()
already calls __virtio_vsock_alloc_skb_with_frags(), where
alloc_skb_with_frags() already falls back to order-0 pages.  Retrying
with the same arguments doubles the failed memcg direct-reclaim passes
and drain_all_stock() sweeps per packet under TX vq->mutex.

Second, the lower bound omits sizeof(hdr) and SKB_DATA_ALIGN rounding.
Because kmalloc_reserve() rounds up SKB_HEAD_ALIGN(payload_len +
sizeof(hdr)), payloads of 3,733 to 3,776 bytes on 4 KiB pages spill into
kmalloc-8k (order-1) yet fail payload_len > SKB_WITH_OVERHEAD(PAGE_SIZE),
skipping the order-0 frag retry and needlessly resetting the connection
under fragmentation.

Checking SKB_DATA_ALIGN(size) > SKB_WITH_OVERHEAD(PAGE_SIZE) and
size <=3D SKB_WITH_OVERHEAD(PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER) (with
size =3D payload_len + sizeof(hdr)) fixes both bounds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-vsock-l2-v=
3-0-5baf349c006b@gmail.com?part=3D4
