Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391441;
	b=DGZKIEPrmc1yyuGBzi/7WrJ/LNEdpYT86bGIFXBOQTso5NrUpdKNM4QR4GLEoToz2x8o
	 4Hok6ouB65QJ67hqaSSnrmVWL7A4mzr5chGjstKzfcnHT9btaXjrnaj98k8+rguSDsxeA
	 3ha58zI29XQxGaqe9MGMTlxWuZS6bXv2hu2iBGdJ1IPeBDe2A4ypUBjB2JWMHV107oSi5
	 EKF5GtukIooRdQJ6KTcga6mPAt07NwRlTEHjFrgqAkvJfcmva4f9f7C0OiBo3Q4ObxmIZ
	 7TyJoeFT999E1gJTYHvDejf/iR/QMHKeDyFfi7T7nP6zrA/+fP4cDIOCMMcHqD64kFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WbcBoqGaK7X799vHtRvyVVGOR6NZa4SEd0cUVoRKM1Q=;
	b=HJKRtIONaJMYryjgnhgtUwYr2Y1L4Ls/k+KL4nhasMflCuxebrhNTyeFMWTMwsRc5LN4
	 7s54XChLbXWeTSzUBz/eAge7KqXvMVzCefMDIkzBuCpbw+nsJOqpa/20if+MNuhgXu0ae
	 /yYHAGyn//Pm1XJ70eb8pqpsOr7lOCzPbxvhJakKW+UFDcq1m0bDuTvzK9F3qeET4V31y
	 vbamwm+M92ZWuWoXqcx4NOnn7w+ZsydWsJZSqXq92FccyPUcAFJd8kKX+kjmTkDaqZkf5
	 Dey9s3RwWrDAvW2oIW1qL1T1x4fNkWXLYEn6h0Y/5aCum4VWzGxfgQMHA+3WxOguv+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRPhU5Y7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31334606A326;
	Wed, 16 Dec 2026 03:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRPhU5Y7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 911D51F00936;
	Wed, 16 Dec 2026 03:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391440;
	bh=WbcBoqGaK7X799vHtRvyVVGOR6NZa4SEd0cUVoRKM1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bRPhU5Y7zG9l8Gy/mBNbIZbfd5Y0RjrdVDhAvlLvCRLa90Rw7k6B4u5DC1EvL11mG
	 /a33g0SQjGyn8MSI+rTjZYHls8a3GK0ylfvibMpJQajVPFTPSz5kWUNJbwEtDZixMP
	 Abn+7igB8lLuyKbtoSHER1NmhvQGKKXebpNNjkdA87WK2gQd+txHy1dC7h4X2OJpAi
	 oQKt7cqLyokOydq9RH6R/Ar14n4GkgWrpdUODWraqMaP7/P1gBcLI1N0IKF+uplgAJ
	 ChebIhuv+IM3BTvHorqUIoxdeaO1Eqsmg8D+cgFYzdSiCwf98MJ1QF2uqa1W7TTyxR
	 +vccSo6MWzy6A==
Message-ID: <sashiko-outbox-271962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v9 4/7] vsock: add a netlink command to assign
 the g2h device to a netns
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bobby Eshleman" <bobbyeshleman@meta.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214-vsock-guest-ns-v9-4-6b4dce2b822a@meta.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <20261214-vsock-guest-ns-v9-4-6b4dce2b822a@meta.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] vsock: vsock_g2h_reset_unreachable_sk() TCP_CLOSE races with
  vsock_connect()
- [Low] vsock: vsock_g2h_net_assign() sends reply before swapping netns
  and resetting
--

commit 571112706689a3e91e24553eef7209503c99df81
Author: Bobby Eshleman <bobbyeshleman@meta.com>

vsock: add a netlink command to assign the g2h device to a netns

This commit adds the vsock generic netlink family with
VSOCK_CMD_DEV_NETNS_SET and VSOCK_CMD_DEV_NETNS_GET to assign the
guest-to-host vsock device to a specific network namespace and reset
connected sockets that can no longer reach it.

Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/

> diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> index 649bdf48d03bd..ed6df54643660 100644
> --- a/net/vmw_vsock/af_vsock.c
> +++ b/net/vmw_vsock/af_vsock.c

[ ... ]

> +/* Reset @sk if it can no longer reach the g2h device, as an unplug of t=
he
> + * device does (see virtio_vsock_reset_sock()).
> + */
> +static void vsock_g2h_reset_unreachable_sk(struct sock *sk)
> +{
> +	if (sk->sk_state =3D=3D TCP_CLOSE || vsock_g2h_reachable_sk(vsock_sk(sk=
)))
> +		return;
> +
> +	sk->sk_state =3D TCP_CLOSE;
> +	sk->sk_err =3D ECONNRESET;
> +	sk_error_report(sk);
> +}

[Severity: Medium]
As reported by Michal Luczaj on v4 [1], can setting sk->sk_state to
TCP_CLOSE here race with a waking vsock_connect() and reset sock->state back
to SS_UNCONNECTED while vsk is still linked in vsock_connected_table?

CPU0                              CPU1
vsock_connect()
  release_sock(sk)
  schedule_timeout()
                                  virtio_transport_recv_connecting()
                                    vsock_maybe_set_connected(vsk)
                                      sk_state =3D TCP_ESTABLISHED
                                      __vsock_insert_connected(vsk)
                                    sock->state =3D SS_CONNECTED
                                  vsock_g2h_net_assign()
                                    vsock_g2h_reset_unreachable_sk(sk)
                                      sk->sk_state =3D TCP_CLOSE
                                      sk->sk_err =3D ECONNRESET
  lock_sock(sk)
  sk_state !=3D ESTABLISHED/CLOSING
  sock_error(sk) -> -ECONNRESET
  sock->state =3D SS_UNCONNECTED  <-- still in vsock_connected_table

Because vsock_g2h_reset_unreachable_sk() writes TCP_CLOSE without
lock_sock(sk), this can happen either before or after vsock_connect()
reacquires lock_sock(sk).  vsock_connect() only treats TCP_ESTABLISHED and
TCP_CLOSING as already connected, so it falls into the error path and sets
sock->state back to SS_UNCONNECTED (or on signal or timeout, also calls
vsock_transport_cancel_pkt() on queued OP_RW skbs without updating
vvs->bytes_unsent).

A second connect() on the socket then either reuses transport_g2h and
double-adds vsk->connected_table in __vsock_insert_connected(), corrupting
vsock_connected_table and leaking a sock_hold() reference, or switches
transports and frees vsk->trans via virtio_transport_destruct() while TX
skbs are still in flight for virtio_transport_consume_skb_sent(), causing a
NULL pointer dereference or use-after-free.

[ ... ]

> +	/* The caller picked @net, so tell it where the device went even if it
> +	 * cannot reach it there.
> +	 */
> +	ret =3D vsock_nl_dev_netns_fill(msg, info, net, false);
> +	if (ret)
> +		goto unlock;
> +
> +	ret =3D genlmsg_reply(msg, info);
> +	msg =3D NULL;
> +	if (ret)
> +		goto unlock;
> +
> +	old =3D vsock_g2h_net_swap(net, &old_tracker);
> +
> +	/* See vsock_maybe_set_connected() comment about synchronizing with
> +	 * connecting sockets.
> +	 */
> +	vsock_for_each_connected_socket(transport_g2h,
> +					vsock_g2h_reset_unreachable_sk);

[Severity: Low]
As reported by Stefano Garzarella on v4 [2], should genlmsg_reply() be
called after vsock_g2h_net_swap() and vsock_for_each_connected_socket()
complete?

genlmsg_reply() immediately queues the reply and wakes userspace readers via
__netlink_sendskb(), so a concurrent reader can observe
VSOCK_CMD_DEV_NETNS_SET as complete while RCU readers still see the old
namespace and unreachable sockets are still established.  Sending the reply
before the swap also lets a full receive buffer (-EAGAIN) abort the move
after peernet2id_alloc() already allocated an nsid.

Since vsock_g2h_net_swap() and the reset sweep cannot fail, moving
genlmsg_reply() after releasing vsock_register_mutex avoids both.

[1] https://lore.kernel.org/r/d946003a-8bec-4e8b-89a3-05eeb96780cc@rbox.co
[2] https://lore.kernel.org/r/atjZZP2ebhXKzMxL@sgarzare-redhat

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-vsock-gues=
t-ns-v9-0-6b4dce2b822a@meta.com?part=3D4
