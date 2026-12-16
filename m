Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391441;
	b=uXkHIxXrCrPbt5dcejNWBQGeZnpr9/pSSR6F7W5lo+zCvGqhb3HwPEnwqiXg2RdpXuoA
	 TfxT9nM3spPGSMPJWPjCSAotWBqnRmTIgcC8iWOppRoP+mxtz2sP3BtguzvcRdv2Zc52v
	 fTi4MPbJ/XUQEUvodUM5xy0IXajG+pgKmJxVOKMMf3UVe9TgDL8bmZKziAOcnQ+LQ9nTn
	 IFehCcMwwRRK8/ucpeANPZMsvwHddwEHzQsQHEN+vFsllJqdoPHnPP8TsDWVoH7rGcaAC
	 Vdqgd1DmM+797Y+e9FjvzGc+ATRiaFUUvKoWtTRMRkLBLYQw1TiL5kfLakg7On3BSyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I5B/a/U2ePCLADzqz/AGOXN7VYTKYwaP9a77PPoTKHQ=;
	b=tNvygcDr/y8C//YCW5t07h5ZdT5RnaaAbLPtXP4AaFuwedyrr8yUnay8red52ZwqWn10
	 0YBYlhHM/FYlKgO9qJ1OBw0cHI/dk6o6pY/axk+eAdKbZFRbjhghK51MAkYYRVMGuioh0
	 oXi5x/aXwNmDtXLxOWxqInYZKU5XKE0dIZZ2dv+2QmY1XrCCWGhsd5nA4naFyG2UoNehK
	 DSrBmUzpQLbMVCQvmUomrvckdWTpC8lDhjuxUZzZKfd8x61gcc+y5GGk9GGEmsBljU6EP
	 8k3qoR/gyI7ga8criZWDhqoB8ZbhWve3ACINa1Oh1rCAYeHeOfT/kdr6+Oz05h1GOjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCkHN1yC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6868606A33A;
	Wed, 16 Dec 2026 03:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCkHN1yC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FEEF1F01562;
	Wed, 16 Dec 2026 03:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391441;
	bh=I5B/a/U2ePCLADzqz/AGOXN7VYTKYwaP9a77PPoTKHQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kCkHN1yCO7lgHY/DUJXa5y4s8TCEOWBvtrYzhtQpLOEwnbHFSykOhBFBMrdRBVSGG
	 RnYfQQibs8MASDIXOEB3ed49avK1aZNnU+xbrpPMMVRutA0Rg4oeAGWDUcsdpGLUwE
	 SnU8v+FZdHi5FVdGxW9xzeM+fOzY+ZAaD3/gt6fF4O7ZMFL325w1mkTHMtb7kxdliD
	 xRiCIZmiQbnQuMI5FZeOftIgCy3D6qnBrAL4rjQd+c4CC/SkipqL+NC8w8U2NhwFLp
	 vWPE4oLUH0BZn8THDEhnW8TYQ7U1hm3OLMIcUeO12VlcWu6EySICcQ9IeHqKuS6yiq
	 Z57zK3+3w6KaQ==
Message-ID: <sashiko-outbox-271963@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v9 5/7] vsock/virtio: support guest device
 network namespace
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bobby Eshleman" <bobbyeshleman@meta.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214-vsock-guest-ns-v9-5-6b4dce2b822a@meta.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <20261214-vsock-guest-ns-v9-5-6b4dce2b822a@meta.com>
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
Date: Wed, 16 Dec 2026 03:24:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] vsock/virtio: recv_listen() ignores send_response()
  -ENETUNREACH race
- [Medium] vsock/virtio: swept TCP_CLOSE sockets resume sending after
  g2h reassign
- [Medium] vsock/virtio: virtio_transport_send_skb() taps queued TX into
  new netns
--

commit 7685a963d8bc235d7bcdda52dd30a2795faa2cb8
Author: Bobby Eshleman <bobbyeshleman@meta.com>

vsock/virtio: support guest device network namespace

This commit enables network namespace assignment for the virtio-vsock
guest-to-host device, routes RX and tap traffic using the assigned
namespace, and gates TX and handshake completion on device reachability.

> diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_tran=
sport.c
> index 1ddb6839a8fbe..ba90815362120 100644
> --- a/net/vmw_vsock/virtio_transport.c
> +++ b/net/vmw_vsock/virtio_transport.c
> @@ -150,7 +150,9 @@ static int virtio_transport_send_skb(struct sk_buff *=
skb, struct virtqueue *vq,
>  	if (ret < 0)
>  		return ret;
> =20
> -	virtio_transport_deliver_tap_pkt(skb, NULL);
> +	rcu_read_lock();
> +	virtio_transport_deliver_tap_pkt(skb, vsock_g2h_net_rcu());
> +	rcu_read_unlock();
>  	return 0;
>  }

[Severity: Medium]
Can virtio_transport_send_skb() leak queued TX payloads from an isolated
local-mode namespace into the newly assigned namespace's vsockmon taps?

When the TX virtqueue is full or tx_lock is contended, TX packets from a
local-mode namespace net_A sit on vsock->send_pkt_queue.  Because
vsock_g2h_net_assign() swaps vsock_g2h_net without purging queued SKBs,
virtio_transport_send_pkt_work() drains them after the device moves to
net_B and tags the tap with vsock_g2h_net_rcu() (net_B) instead of
sock_net(skb->sk):

CPU0 (kworker)                    CPU1 (VSOCK_CMD_DEV_NETNS_SET)
                                  vsock_g2h_net_assign(net_B)
                                    vsock_g2h_net_swap(net_B)
                                    vsock_g2h_reset_unreachable_sk()
virtio_transport_send_pkt_work()
  skb =3D dequeue(send_pkt_queue)   /* skb->sk belongs to local net_A */
  virtio_transport_send_skb(skb)
    virtio_transport_deliver_tap_pkt(skb, vsock_g2h_net_rcu())
      <-- taps net_A payload into net_B's vsockmon devices

If net_B is init_net, an unprivileged user with a global-mode userns and
vsockmon device can capture private TX data from net_A, and the stale
packets are also still transmitted to the host after the move.  Passing
skb->sk ? sock_net(skb->sk) : vsock_g2h_net_rcu() to
virtio_transport_deliver_tap_pkt() avoids cross-namespace tap delivery,
and dropping unreachable queued SKBs on reassignment stops stale TX
transmission.

[ ... ]

> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virt=
io_transport_common.c
> index 027fe41c676aa..c8049dd80cbcd 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c

[ ... ]

> @@ -317,6 +320,9 @@ static int virtio_transport_send_pkt_info(struct vsoc=
k_sock *vsk,
>  	if (unlikely(!t_ops))
>  		return -EFAULT;
> =20
> +	if (!vsock_g2h_reachable_sk(vsk))
> +		return -ENETUNREACH;
> +
>  	src_cid =3D t_ops->transport.get_local_cid();
>  	src_port =3D vsk->local_addr.svm_port;
>  	if (!info->remote_cid) {

[Severity: Medium]
Can a socket reset to TCP_CLOSE by a namespace move resume sending
control packets if the g2h device is later moved back to a reachable
namespace?

vsock_g2h_reset_unreachable_sk() sets sk->sk_state =3D TCP_CLOSE while
leaving sock->state as SS_CONNECTED.  Once the device is reassigned back
to init_net (or another namespace reachable by vsk),
vsock_g2h_reachable_sk() returns true again, so callers that do not check
sk->sk_state, such as vsock_shutdown() or
virtio_transport_notify_set_rcvlowat(), pass this guard and transmit
VIRTIO_VSOCK_OP_SHUTDOWN or VIRTIO_VSOCK_OP_CREDIT_UPDATE to the host
from the dead socket.

[ ... ]

> @@ -1758,7 +1772,14 @@ virtio_transport_recv_listen(struct sock *sk, stru=
ct sk_buff *skb,
>  	if (virtio_transport_space_update(child, skb))
>  		child->sk_write_space(child);
> =20
> -	vsock_insert_connected(vchild);
> +	if (!vsock_maybe_set_connected(vchild)) {
> +		release_sock(child);
> +		/* Only reached for g2h, whose send_pkt() ignores the netns. */
> +		virtio_transport_reset_no_sock(t, skb, sock_net(sk));
> +		sock_put(child);
> +		return -ENETUNREACH;
> +	}
> +
>  	vsock_enqueue_accept(sk, child);
>  	virtio_transport_send_response(vchild, skb);

[Severity: Medium]
Should virtio_transport_recv_listen() check the return value of
virtio_transport_send_response()?

If a g2h namespace assignment lands after vsock_maybe_set_connected()
releases vsock_table_lock, the sweep resets child to TCP_CLOSE and the
new reachability check in virtio_transport_send_pkt_info() makes
virtio_transport_send_response() fail with -ENETUNREACH:

CPU0 (rx_work)                    CPU1 (VSOCK_CMD_DEV_NETNS_SET)
virtio_transport_recv_listen()
  vsock_maybe_set_connected(vchild)
    /* TCP_ESTABLISHED, linked,
       vsock_table_lock released */
                                  vsock_g2h_net_assign()
                                    vsock_g2h_net_swap()
                                    vsock_g2h_reset_unreachable_sk()
                                      child->sk_state =3D TCP_CLOSE
  vsock_enqueue_accept(sk, child)
  virtio_transport_send_response()
    -> -ENETUNREACH (ignored)     <-- no OP_RESPONSE or OP_RST sent

Because the error is ignored, the host gets neither OP_RESPONSE nor
OP_RST and hangs until connect_timeout expires, while accept() wakes up
to return the dead child socket as SS_CONNECTED.  Sending
virtio_transport_reset_no_sock() when virtio_transport_send_response()
fails and avoiding enqueuing a reset child would prevent the peer from
hanging.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-vsock-gues=
t-ns-v9-0-6b4dce2b822a@meta.com?part=3D5
