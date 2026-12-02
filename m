Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173687;
	b=xwRzblXEG2m/Ga7wLIWP5dzmiaGoDDn3mtMKOSeL22+ur3jT86BIlIg+DmdO5eNaTwHP
	 uxvY+qAFfTEFTgstwPL2MPZpsfYDBwHqK0+T3SBOz2TioSPDO9mrihX/F4D8RQpdQob+k
	 PDV6VUHxYWkKHDNQ6Uf2R+oJ4YjNVCZAamdMIPPaWQELU6PKXP1VA65Rv3SgjZE5ZAoab
	 5U0JyMsi1ALnOEJNT3pcRUpkudWLxuszZw625oqc5Q2ZkWaPCrawYwtZEdvvvzrftPY/H
	 IVQFjNYEIvW59QmOi9EjZinZvKy8hH72npauUsPnEDRsG6Yk4Uy94Wm4Q99XLqGp54g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173687;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=d0lMMq0BxGcTKCsLBpIf135EFwPkg7/GwBl4ZsmCGdw=;
	b=IMHcJGNzNDAvQiu4I5pTRrDRnyWhuJHF9pXtyecOri6gSnd4ZHSijXBblPN5nK5wXrBW
	 EygeC4/RBo65e6MQH3Suy5OmsR1mVR1m9bI/JMXgh/FGfX5GMNGl/ZRW/rZTqDsR9hGIJ
	 Lpt6HBQladZF16cJEJ3jcY756Ccl6yMfLJYWu0C8D4b+gZGMp4SnvcxqKu8PuFkkADRhD
	 ytan7VtO/NeAAdmu6aOzW6MkjLlulOFD0lM6ONiAPdrYry37hM/nc6PGIwuWJzVR39Pmr
	 ratTAV38bSg7Je9MKsildjsjLtxlVPEGfqC73+WVBvDHpz6+RyfdduWHrcnTungpvcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xkg+HbTk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA046606A336;
	Wed,  2 Dec 2026 01:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xkg+HbTk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FEDC1F0089B;
	Wed,  2 Dec 2026 01:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796173687;
	bh=d0lMMq0BxGcTKCsLBpIf135EFwPkg7/GwBl4ZsmCGdw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xkg+HbTkq0ZDpNjqzKJlbse+VeiWNhDG5XEYjWwj/khlfysEeM6OmkuBeIcY6vVMT
	 GY9SZZ7giyyrd4WT/e+o4BWbA5oqiZLBhCcbaCdiawx0FwhTu/OwaR5vrOqN7/iG1u
	 W9pdWhAtZ6QtUSMvQdRa7CWkB8k5g8U2eAL6YDCcjWNW1t92q9VWlvsHC+qfQVi+l3
	 sGWOn3tzxviBANRFRmjnCRHcw6oI2rekHcascHhWQJq6JpgWGCzpQauNYnTQmR4u7U
	 NV5d4dtwNWkf5pMrhdcKMGUark4l1jq3X9QyJ6kI8UPJoHjsPUdCEiyz8xohxYn3ax
	 afpw99GdgtxJg==
Message-ID: <sashiko-outbox-244568@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v8 4/7] vsock: add a netlink command to assign
 the g2h device to a netns
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bobby Eshleman" <bobbyeshleman@meta.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261130-vsock-guest-ns-v8-4-5fff852d325b@meta.com>
References: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>
 <20261130-vsock-guest-ns-v8-4-5fff852d325b@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 01:08:06 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] vsock: vsock_g2h_reset_unreachable_sk() TCP_CLOSE races with
  vsock_connect()
- [Medium] vsock: unsafe lockless TCP_CLOSE reset in
  vsock_g2h_reset_unreachable_sk()
--

commit 55c9fdf72367a24599ee9923aeab58ae5022b47c
Author: Bobby Eshleman <bobbyeshleman@meta.com>

vsock: add a netlink command to assign the g2h device to a netns

This commit adds a vsock generic netlink family with
VSOCK_CMD_DEV_NETNS_SET and VSOCK_CMD_DEV_NETNS_GET to assign the
guest-to-host vsock device to a network namespace and reset connected
sockets that can no longer reach it.

Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/

> diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> index 649bdf48d03bd..a20446f2c6fbb 100644
> --- a/net/vmw_vsock/af_vsock.c
> +++ b/net/vmw_vsock/af_vsock.c
[ ... ]
> @@ -742,8 +837,236 @@ bool vsock_find_cid(unsigned int cid)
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
TCP_CLOSE here cause a waking vsock_connect() to reset an already
connected socket back to SS_UNCONNECTED while vsk remains in
vsock_connected_table?

CPU0                                CPU1
vsock_connect()
  release_sock(sk)
  schedule_timeout(timeout)
                                    virtio_transport_recv_connecting()
                                      sk->sk_state =3D TCP_ESTABLISHED
                                      __vsock_insert_connected(..., vsk)
                                      sock->state =3D SS_CONNECTED
                                    vsock_g2h_net_assign()
                                      vsock_g2h_reset_unreachable_sk(sk)
                                        sk->sk_state =3D TCP_CLOSE
                                        sk->sk_err =3D ECONNRESET
  lock_sock(sk)
  /* sk_state is TCP_CLOSE, misses
   * TCP_ESTABLISHED / TCP_CLOSING
   */
  err =3D sock_error(sk)
  sock->state =3D SS_UNCONNECTED

net/vmw_vsock/af_vsock.c:vsock_connect() {
    ...
		if (sk->sk_state =3D=3D TCP_ESTABLISHED ||
		    sk->sk_state =3D=3D TCP_CLOSING) {
			err =3D 0;
			goto out_wait;
		}
    ...
	err =3D sock_error(sk);
	if (err) {
		sk->sk_state =3D TCP_CLOSE;
		sock->state =3D SS_UNCONNECTED;
	}
    ...
}

Because sock->state is reset to SS_UNCONNECTED while vsk->connected_table
is still linked in vsock_connected_table, a subsequent connect() on the
same socket either calls __vsock_insert_connected() a second time on the
same list_head (corrupting vsock_connected_table and leaking a sock_hold()
reference) or switches transports in vsock_assign_transport() and frees
vsk->trans via virtio_transport_destruct() while TX skbs queued before the
sweep are still in flight for virtio_transport_consume_skb_sent().

[ ... ]
> +static int vsock_g2h_net_assign(struct net *net, struct sk_buff *msg,
> +				struct genl_info *info)
> +{
[ ... ]
> +	old =3D vsock_g2h_net_swap(net, &old_tracker);
> +
> +	/* See vsock_maybe_set_connected() comment about synchronizing with
> +	 * connecting sockets.
> +	 */
> +	vsock_for_each_connected_socket(transport_g2h,
> +					vsock_g2h_reset_unreachable_sk);

[Severity: Medium]
As reported by Michal Luczaj on v4 [2], is it safe for
vsock_g2h_reset_unreachable_sk() to mutate sk->sk_state to TCP_CLOSE and
sk->sk_err without lock_sock(sk) while leaving vsk->peer_shutdown at 0?

In vsock_connectible_wait_data(), the recvmsg() wait loop only checks
sk->sk_err !=3D 0, RCV_SHUTDOWN, and vsk->peer_shutdown & SEND_SHUTDOWN
without checking sk->sk_state !=3D TCP_ESTABLISHED:

net/vmw_vsock/af_vsock.c:vsock_connectible_wait_data() {
    ...
		if (sk->sk_err !=3D 0 ||
		    (sk->sk_shutdown & RCV_SHUTDOWN) ||
		    (vsk->peer_shutdown & SEND_SHUTDOWN)) {
			break;
		}
    ...
}

If another thread consumes sk->sk_err via sock_error(sk) (for example via
getsockopt(SO_ERROR) or a waking vsock_connect()) before the sleeping
recvmsg() thread reacquires lock_sock(sk), vsock_connectible_wait_data()
sees sk->sk_err =3D=3D 0 and vsk->peer_shutdown =3D=3D 0 and goes back to s=
leep on
the TCP_CLOSE socket.  In addition, unlike device removal, the g2h device
stays running across vsock_g2h_net_assign(), so an in-flight
virtio_transport_recv_pkt() holding lock_sock(sk) can concurrently run
virtio_transport_do_close() and overwrite sk->sk_state to TCP_CLOSING
after vsock_g2h_reset_unreachable_sk() sets it to TCP_CLOSE.

[1] https://lore.kernel.org/r/d946003a-8bec-4e8b-89a3-05eeb96780cc@rbox.co
[2] https://lore.kernel.org/r/d946003a-8bec-4e8b-89a3-05eeb96780cc@rbox.co

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-vsock-gues=
t-ns-v8-0-5fff852d325b@meta.com?part=3D4
