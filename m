Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844603;
	b=KQ1mkaLzfit55BY48DNxMS+wiLzxHBEyBIYmfnD8WRdbvTW1ubftSbm9DYzTEpBQ1KLa
	 nqNq+D5+u6LmLQc0l/62/Nujqn0tFWWwZlnRjjzU5kF+JvzgzFIRF7GqPq4f4qrtwEQXp
	 9HGuE14BVbszrAuHTh2YsSDGO4E7BjGVUekZ3GZh8XyiNLWKfobUyaELTuj92Krm5sKaW
	 HvREggDWtPt793U9xdycEf0IMytnCqMnxesfnlAZxUc1sEZugLVhcuJ9CdtMOK53rfpyA
	 K9PiIlRtyW/tkAltaWRlqEN+/gbcoJ3Cnbk7nbFscC23Uzbmot3M7JW8Org6UO96AfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844603;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IEwL0CskeyNb19ur/DBGghn2H86JnhIKrG5Bik+tJJ0=;
	b=zOY3L4YbbQmUi2Y2XTB4EwPTrcspf5ZsRbuI597YzQNAu3SBDY5AroaOXWW7JMPiD+i2
	 etMShndnd3XvnzDkQUmF+ur7L5HJbZKXpw96jLfYpTMiBhMdXPF9k614UTrAmmS6HF/oF
	 JnbgMN4iZ/81DDc9+uVEPdFaFGf0ACw9CDETvxyi+l72tMGaNAZLld+Wp2bcFBRIizoC2
	 svqKXiIYAmL13DyLukqzY2UgjaX3lDuoV7Z76M9kowPBa7/qlaxhq3oxwb5A/CjueyJla
	 lUhKvG+EsdlfFCO3qOccYhgOv8AxuRnFhPXKRrXMbtVxyiTZq8ttIMocOH3Jn0b0gIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfALMlpb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF589606A31D;
	Wed,  9 Dec 2026 19:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfALMlpb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67E951F0092B;
	Wed,  9 Dec 2026 19:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844603;
	bh=IEwL0CskeyNb19ur/DBGghn2H86JnhIKrG5Bik+tJJ0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RfALMlpbhaFaGNSF5yQPrHLKYHarAO/fN3lyNK/2nlw2NidOg90I1fsBt5L4M0h7/
	 LzeOKsAMc0hW3fs8QUvldlC9De49ynlwl2+THAfpSvD2WOY6wSbG/zrVYiS1p4tXs5
	 0H92mocgiNTsS3JxvgqoEHR4Imx+HR5wmcs1QenroGvRdKQiLrEiypLG3lr+zdg0pO
	 OmlXAUUEhFE+9yhELt8CpIvFFODcdEngEoVpW8eeEJz2336rm8VrCy9y6MNu0UlEwz
	 BLNJ7P788MBr8qJJ3oDG9/bJVj0avckDDMeq8QCm8RpXApy6Mi5bzu0gXwSImKJZDh
	 uQ6X5O9O2FnCQ==
Subject:
 Re: [PATCH net v3] vsock: wait for EOM before reporting SEQPACKET readable
From: netdev-bot+sashiko@kernel.org
To: bugs@stellman-greene.com
Cc: sgarzare@redhat.com, stefanha@redhat.com, bobbyeshleman@meta.com,
 mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
 xuanzhuo@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 19:30:01 +0000
Message-ID: <179684460190.3148.14333579759933713591@kernel.org>
In-Reply-To: <20261205191532.24016-1-bugs@stellman-greene.com>
References: <20261205191532.24016-1-bugs@stellman-greene.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On SOCK_SEQPACKET, the patch makes poll readiness and the
  data-ready wakeup check different things.

--

vsock: wait for EOM before reporting SEQPACKET readable

This commit changes virtio_transport_notify_poll_in() so that a
SOCK_SEQPACKET socket is reported readable only after a complete message
(EOM) has been queued. It also changes vsock_data_ready() to apply
SO_RCVLOWAT only to SOCK_STREAM. Other socket types get a fixed
threshold of 1 byte.

> diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> index 1d7d53542724f..8f3daee52d45a 100644
> --- a/net/vmw_vsock/af_vsock.c
> +++ b/net/vmw_vsock/af_vsock.c
> @@ -1118,8 +1118,12 @@ EXPORT_SYMBOL_GPL(vsock_stream_has_space);
>  void vsock_data_ready(struct sock *sk)
>  {
>  	struct vsock_sock *vsk = vsock_sk(sk);
> +	int target = 1;
>  
> -	if (vsock_stream_has_data(vsk) >= sk->sk_rcvlowat ||
> +	if (sk->sk_type == SOCK_STREAM)
> +		target = sk->sk_rcvlowat;
> +
> +	if (vsock_stream_has_data(vsk) >= target ||
>  	    sock_flag(sk, SOCK_DONE))
>  		sk->sk_data_ready(sk);
>  }

[Severity: Medium]

For SOCK_SEQPACKET, can the wakeup check here disagree with the new
readiness check in virtio_transport_notify_poll_in()?

After this patch, poll decides readiness from msg_count:

    if (sk_vsock(vsk)->sk_type == SOCK_SEQPACKET)
        *data_ready_now = virtio_transport_seqpacket_has_data(vsk) != 0;

vsock_data_ready() still calls sk->sk_data_ready() only when
rx_bytes >= 1.

Suppose a peer sends a zero-length VIRTIO_VSOCK_OP_RW packet with
VIRTIO_VSOCK_SEQ_EOM while rx_queue is empty.
virtio_transport_recv_enqueue() then does:

    can_enqueue = virtio_transport_inc_rx_pkt(vvs, len);
    ...
    if (le32_to_cpu(hdr->flags) & VIRTIO_VSOCK_SEQ_EOM)
        vvs->msg_count++;

msg_count becomes 1 and rx_bytes stays 0. Next,
virtio_transport_recv_connected() calls vsock_data_ready(sk). The check
there evaluates 0 >= 1 as false, and SOCK_DONE is not set, so no wakeup
is sent.

A new poll() or epoll_wait() call would report EPOLLIN, and recv() would
return the empty message. Would a waiter already asleep in poll or epoll
stay asleep until some unrelated event arrives? The sk_write_space() call
in virtio_transport_recv_pkt() wakes with EPOLLOUT, which an EPOLLIN-only
waiter filters out.

Before this patch, both checks compared rx_bytes against sk_rcvlowat, so
they always agreed. The mismatch appears to be new.

A Linux sender never emits zero-length OP_RW packets, because
virtio_transport_send_pkt_info() returns early when pkt_len == 0. But
both vhost_vsock_alloc_skb() and the guest RX path accept them, so a
non-Linux or malicious peer could trigger this.

Should vsock_data_ready() also wake SEQPACKET waiters when a complete
message is queued (msg_count != 0, or the packet carries EOM), not only
when rx_bytes >= 1?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205191532.24016-1-bugs%40stellman-greene.com
