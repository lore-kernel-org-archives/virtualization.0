Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410375;
	b=iJf23pbe4D6Dd4kMlLVPu+LRp3eRqDV40pRiSHMr4mMZn6AhE2dBS7qioYwPixH4kJqc
	 /VcKd2qbW2DnDOklZMyfMvbysS0g0WR3riNNxLUC98bjt310bICc1GDwW0zaomrV3cXmE
	 NaNG6jij7KV1ToGlnXEDGCYur8WVjmfkNaQ6jVX5OpawVk60pubBxuCjtjda2W8JNvWVf
	 mw9MuAJ76lKxGF/iGgf7A8cODujrBnjn/l08STCFzEmjnT1cI80f6YC+mQL2gBC7BegZL
	 hDlpsWKXhOl+tazkvz80mx6bjRUZiMIPUScv7t4pSXWkSjzDKjM0keUcEdr7Qwp5g+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FtLgoR0Rmbn2Yk/gVbuyplCqt53g6kNTHRdPsZkeyk8=;
	b=x3NWSaoEaUi+BcI21lYUiB9PqVmN7Hz0E2GbrwUJOh7e3seIGYXOYdU6dxBtiZTbtOid
	 cCu/CnahWShSTLcAzcSJmaEacMKcSrYTd1c+o9Un2EAeO1FyaHfMNiakY2nIrJd9Zo2gS
	 lDKyX3jGhsVgef9Ptdl4wePMCyQWrejVbYp3MclXKg+Xrh793oiv4YlN6IUStl6XLgXkr
	 FpGY/hialq7Kns1+AgEkVDJooL3xH2zzsTvyw/kJLjQ4NmjyaHX54ywnJsHTwJlw1/5dY
	 4Yq0pvaPDlg1V74MgcjWy/S88FTBWIejBt9zJrHyqXlpRhAc58XHR+frgLPyHTLLIyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnU2UEWu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B956606A680;
	Fri,  4 Dec 2026 18:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnU2UEWu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8E2F1F00A11;
	Fri,  4 Dec 2026 18:52:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796410375;
	bh=FtLgoR0Rmbn2Yk/gVbuyplCqt53g6kNTHRdPsZkeyk8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QnU2UEWun7an+JWku6xicKr8QlNYjodcdSq4hCAvBC1pgila40YrsNVaTQiUjTpEZ
	 e/S9e4FbRguy/k0Fb/Vp8y+v7/s+S/8lIhzVeY4iUvdi/bVqoDLeGlqQZQ+XQdmLvN
	 8bhC5TPRsoBqWUJSdsSscApnhthwJAt1HJya+QjdYwn1hJ7x1gSuIbHqQwPg46R1x8
	 kkHUIKyrylMYflj400lnTbhk66AYtyLFyqO+bvGymy0O206PkxvHJDOEdahtAgcpwT
	 BG2nDg/dah8k/C/j9aFlJdqNn7UaMnHmF2uh8+pOpZHaHWjo/tQ46X0UO5LNuxDpqM
	 AimN2muoVNG3g==
Message-ID: <sashiko-outbox-250465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] vsock: wait for EOM before reporting SEQPACKET
 readable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261203184926.10262-1-bugs@stellman-greene.com>
References: <20261203184926.10262-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 18:52:54 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] vsock: deferring vsock_data_ready() until EOM breaks BPF
  sockmap SEQPACKET
--

commit f7a0289cd402e3133a79450eba0ffb3fc3a8bb87
Author: Andrew Stellman <astellman@stellman-greene.com>

vsock: wait for EOM before reporting SEQPACKET readable

This commit updates vsock_data_ready() and virtio_transport_notify_poll_in()
to check for a complete message rather than queued bytes on SOCK_SEQPACKET
sockets.

> diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> index 1d7d53542724f..d403d3226ef8b 100644
> --- a/net/vmw_vsock/af_vsock.c
> +++ b/net/vmw_vsock/af_vsock.c
> @@ -1117,9 +1117,10 @@ EXPORT_SYMBOL_GPL(vsock_stream_has_space);
> =20
>  void vsock_data_ready(struct sock *sk)
>  {
> +	int target =3D sk->sk_type =3D=3D SOCK_SEQPACKET ? 1 : sk->sk_rcvlowat;
>  	struct vsock_sock *vsk =3D vsock_sk(sk);
> =20
> -	if (vsock_stream_has_data(vsk) >=3D sk->sk_rcvlowat ||
> +	if (vsock_connectible_has_data(vsk) >=3D target ||
>  	    sock_flag(sk, SOCK_DONE))
>  		sk->sk_data_ready(sk);
>  }

[Severity: High]
Does deferring sk->sk_data_ready() until EOM break BPF sockmap verdict
programs on SOCK_SEQPACKET sockets?

When a multi-fragment SOCK_SEQPACKET message arrives (for example, split
across guest RX buffers by vhost_transport_do_send_pkt()), vvs->msg_count
stays zero on the non-EOM fragments.  vsock_data_ready() then invokes
sk_psock_verdict_data_ready() only once when the EOM fragment arrives.

sk_psock_verdict_data_ready() calls virtio_transport_read_skb() once, and
virtio_transport_read_skb() only dequeues a single skb from vvs->rx_queue.
Fragments 2..N, including the EOM packet, are left stranded in vvs->rx_queue
with vvs->msg_count still 1 and no further sk_data_ready() call.

Under an SK_DROP verdict on fragment 1, vsock_bpf_recvmsg() sees
vsock_has_data() true with an empty psock queue and falls back to
__vsock_recvmsg(), delivering fragments 2..N directly to userspace and
bypassing the BPF policy.

If vsock_data_ready() is deferred until EOM, should
virtio_transport_read_skb() loop to drain vvs->rx_queue like tcp_read_skb()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203184926.1026=
2-1-bugs@stellman-greene.com?part=3D1
