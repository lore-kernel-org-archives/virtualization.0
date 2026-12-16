Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389283;
	b=T0das7Ia08KpJSmMXybYf20BrAEfr9ZUDhhhHO7EeabLKPrGQAx747GsVwqJ5JR7jG8D
	 UxKi6tRUcpP8X63SPw+ON+s3kWHCI6/Cv6c2FLCuDJnuqF37d1v587hU4u5jMYbEnUqBh
	 cfJ6OtpeFwvI4Dqc8pJdletOXjDyj6tn8hL4l5nk+fW4xXC9hKSBCyYmUtynoDVeC1ReN
	 YSz1djdjo2B/ouIjMITbDKDe3m5IKcou6Q9E0FQFClEW7PcjbnAagPq/jIuLa8hCHgcB4
	 p5pfJc7BAfxPmSPxUq6gfUEIAVXntgKfjvX2xQrEJ7LqvSsgc8KYllfMS+Utvz75jBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389283;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=185pvwuy2+fzYIQ7lTCqzHtDRIAs/0IEFDFxDuD83tI=;
	b=KAh3Qki+NxsveUUEbLbMJzU7G7JzcuXpwY4Srx28oMgPHKHnrKq4bO+TPCpkCFhm44Yj
	 qribn90XeEC1AHhEZ6TYjJ+N5SNauu+Fek5NlRRFyjZQoNwWGQZipqXgf5xhhxWQ7gFVS
	 QCPbZ9Ktac9PmvJAlrrgNbQt60VuF+7QUOozbv2s1l+f8A8kJZwYGaFCWpnkfzUhONFAm
	 MkSqjAaMLrCs+cwwZky3DYoOwCK2/5R0IiiV7HBRxJneG8pe0uNJPrKo9ar4o4sNG8mDz
	 klzwX2xr2tFcjfKnsilJUZOf5OeZO4zN/Efnf5c7B5Ez4ZRMjtWtq8R2VSgVbw2Y2Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JarXEwif;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEF2606A31D;
	Wed, 16 Dec 2026 02:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JarXEwif
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A291C1F01565;
	Wed, 16 Dec 2026 02:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389282;
	bh=185pvwuy2+fzYIQ7lTCqzHtDRIAs/0IEFDFxDuD83tI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JarXEwifD0zuL9kW1ItHODqw3BrkO7NQtoKYjG9zar7xkvODjk0/uGvyUw+3az+dP
	 Iim3blYSJ4CrY/dvWy4OLLckayZeWe3mu0F1cInvixLFLLJe/O6nR587FegfJP9nsU
	 3Jv6l2SiFU37wIyrhIAqWFe86LSVPlh6rJ3jCCyKjCw0gyttlxcnRO2x36dSrgzssb
	 mdYf6clIO/i5N41v/wnbv4emHBFe+tNKpLtAOUj6z6el/CgSCEG7MPhM/aPNA3uWCV
	 QO8pdaLQsVqLYcHzVaDYTypjO08tj7SNP2Qno4zhnCAsQ0/LYebxxK2n+yGqmfvPBf
	 N7Y45H6GFI78Q==
Message-ID: <sashiko-outbox-271911@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] vhost/vsock: do not use SS_UNCONNECTED for sk_state
 in reset_orphans
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bobby Eshleman" <bobbyeshleman@meta.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
References: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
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
Date: Wed, 16 Dec 2026 02:48:02 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] vhost/vsock: TCP_CLOSE in reset_orphans bypasses
  vsock_connect() guard
- [High] vhost/vsock: missing Signed-off-by trailer placed below
  tear-off separator
- [High] vhost/vsock: TCP_CLOSE in vhost_vsock_reset_orphans() strands
  rx_queue data
- [Medium] vhost/vsock: sk_err ECONNRESET with TCP_CLOSE causes
  inconsistent recv/poll
- [Medium] vhost/vsock: lockless sk_state write races with recvmsg() and
  sendmsg()
--

commit 00e46cb89929cfb3e748db26cce5bf552e669d92
Author: Bobby Eshleman <bobbyeshleman@meta.com>

> vhost/vsock: do not use SS_UNCONNECTED for sk_state in reset_orphans
>
> Commit 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
> intended to change SS_UNCONNECTED to TCP_CLOSE, but missed
> vhost_vsock_reset_orphans(), which still sets sk_state to
> SS_UNCONNECTED. That value is 1, i.e. TCP_ESTABLISHED.
>
> Set sk_state to TCP_CLOSE. Like other cases of the peer going away
> (e.g., RST), recv() now returns EOF instead of -ECONNRESET.
>
> Fixes: 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")

[Severity: High]
The Signed-off-by trailer was placed below the "---" separator, so it
was stripped from the commit message when applied.  Move it above "---"
alongside the Fixes tag.

> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
> index 88a310390eb0a..fd224f7681d92 100644
> --- a/drivers/vhost/vsock.c
> +++ b/drivers/vhost/vsock.c
> @@ -789,7 +789,7 @@ static void vhost_vsock_reset_orphans(struct sock *sk)
> =20
>  	sock_set_flag(sk, SOCK_DONE);
>  	vsk->peer_shutdown =3D SHUTDOWN_MASK;
> -	sk->sk_state =3D SS_UNCONNECTED;
> +	sk->sk_state =3D TCP_CLOSE;
>  	sk->sk_err =3D ECONNRESET;
>  	sk_error_report(sk);
>  }

[Severity: Critical]
Can setting sk->sk_state to TCP_CLOSE here bypass the once-established
guard in vsock_connect() and corrupt vsock_connected_table?

After VIRTIO_VSOCK_OP_RESPONSE, virtio_transport_recv_connecting() sets
TCP_ESTABLISHED and inserts vsk into vsock_connected_table.  If
vhost_vsock_dev_release() runs before vsock_connect() rechecks sk_state,
TCP_CLOSE misses the guard and resets sock->state to SS_UNCONNECTED:

CPU0                              CPU1
vsock_connect()
  schedule_timeout()
  (OP_RESPONSE sets TCP_ESTABLISHED,
   adds vsk to vsock_connected_table)
                                  vhost_vsock_dev_release()
                                    vhost_vsock_reset_orphans()
                                      sk->sk_state =3D TCP_CLOSE
  if (sk_state =3D=3D TCP_ESTABLISHED ||
      sk_state =3D=3D TCP_CLOSING)    <-- missed
  sock->state =3D SS_UNCONNECTED    <-- still in vsock_connected_table

Retrying a non-blocking connect() on vhost_transport followed by
shutdown() clears SOCK_DONE while vsk is still linked, so a second
VIRTIO_VSOCK_OP_RESPONSE calls list_add() again on vsk->connected_table,
corrupting the list and leaking a socket refcount.

Retrying connect() on a different transport frees vsk->trans before
vhost_vsock_stop() and vhost_vsock_flush() drain in-flight TX skbs,
causing a use-after-free or NULL pointer dereference in
virtio_transport_consume_skb_sent().

Because sock->state is back to SS_UNCONNECTED, listen() also succeeds
while vsk remains in vsock_connected_table with a transport assigned.

[Severity: High]
Does unconditionally setting sk->sk_state to TCP_CLOSE here strand unread
data in vvs->rx_queue?

In __vsock_connectible_recvmsg(), sk->sk_state !=3D TCP_ESTABLISHED with
SOCK_DONE set returns 0 (EOF) immediately without draining vvs->rx_queue.
If a guest writes data and exits before host userspace calls recv(), the
buffered bytes are lost while SIOCINQ and poll() still report them.

By contrast, virtio_transport_do_close() only transitions sk_state when
vsock_stream_has_data(vsk) <=3D 0 so queued data can still be read first.

[Severity: Medium]
Does leaving sk->sk_err =3D ECONNRESET here contradict the commit message
and leave EPOLLERR permanently latched?

A SOCK_STREAM thread already blocked in vsock_connectible_wait_data() has
passed the sk_state check, so sk_error_report(sk) wakes it and
__vsock_stream_recvmsg() still returns -ECONNRESET rather than EOF,
unlike VIRTIO_VSOCK_OP_RST which does not set sk->sk_err.

Meanwhile, a post-reset recv() takes the TCP_CLOSE early exit in
__vsock_connectible_recvmsg() and returns 0 without consuming sk->sk_err,
leaving vsock_poll() reporting EPOLLERR indefinitely.

[Severity: Medium]
Can the lockless write to sk->sk_state race with vsock_connectible_sendmsg()
and __vsock_connectible_recvmsg() and return spurious -ENOTCONN errors?

vhost_vsock_reset_orphans() runs under vsock_table_lock without
lock_sock(sk).  Previously SS_UNCONNECTED matched TCP_ESTABLISHED, so the
store did not change an established socket's state, but writing TCP_CLOSE
now races with lock_sock(sk) holders:

CPU0                              CPU1
                                  vsock_connectible_sendmsg()
                                    lock_sock(sk)
                                    peer_shutdown & RCV_SHUTDOWN =3D=3D 0
vhost_vsock_reset_orphans()
  vsk->peer_shutdown =3D
    SHUTDOWN_MASK
  sk->sk_state =3D TCP_CLOSE
                                    sk->sk_state !=3D TCP_ESTABLISHED
                                    return -ENOTCONN  <-- instead of -EPIPE

In __vsock_connectible_recvmsg(), the lack of barriers between
sock_set_flag(sk, SOCK_DONE) and sk->sk_state =3D TCP_CLOSE also allows a
weakly ordered CPU to see TCP_CLOSE before SOCK_DONE and return -ENOTCONN
instead of EOF.

Because vhost_vsock_dev_release() calls vhost_vsock_reset_orphans() before
vhost_vsock_stop() and vhost_vsock_flush(), virtio_transport_recv_pkt() can
also read and write sk->sk_state concurrently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-vhost-rese=
t-orphans-state-v1-1-97ceb06b193b@meta.com?part=3D1
