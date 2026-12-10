Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938391;
	b=Y8xNH7TrR0X0xVkiIwgkqPLcacvjww6wOrC0vEQcD4lRGlejMiSNsXWNwKg+PkfC5zXi
	 658GJsSwOwdYnm5Qo7y9E5pM5k5hBqTkXGN+yWYAL+E9GfHZQtvswC/zqWGqBjRZPIQyw
	 lspkpl4ev/Ha2Q9lR0O75mslt/9GfqCGyF6Qz5s728X+ipPVu5HEE1f+7VgiS6nRLEFGe
	 /boUeUeOQsu+b4G4XiIzQ8dxF1KYTVlZPnvTYDi5bzkK39ZScA4PP3sHAk5TDi6ftdctJ
	 Bhhzsn8+hv/QQyVupJ8trfiDZYxALjfpAl879sAn1AEXRHjNQS/W7Bv2ZqRO9KhzZCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FuvvgENELxyxvUtYTs2ATrK7X+ujpj/7pSJlKY4le3k=;
	b=UZRrCEfM9SwSEKZ9+/YL9rSOHL1Sc7P4Rrfp1juurpw0SqTR6ZiC6qYC6ajI/hKXM2g5
	 WsaZfRZ5OMziDR/4mXb/nHVqQxwDqHEO1s2StWyQc1Atv7e0EgMZKajvRwkybxKaMpnIB
	 JiPl60K3BuYPdUhBr5aFQ8hzHIXExQ29yNetMlKPldMSN+f2AFk0ctkAsdiOXssnvZaJL
	 k39vdfhpEXm7L62Sb39sV+VNJKQWPritJdnMiHNWit/Mt1VmfZpan6d8cavuN0P5UlvPD
	 vyGzSw1LLywhsN/uGW3uk4IzkMenK62pMc/xlDDfPp1QAZ3iTYV4imHVBXpxQD4JScg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmzV5ieM;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FB6606A325
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 21:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5FB6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmzV5ieM
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so162058a91.3
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 13:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938390; x=1797543190; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FuvvgENELxyxvUtYTs2ATrK7X+ujpj/7pSJlKY4le3k=;
        b=gmzV5ieMtEI7oepnwjeSIKctHisdEEMj2Vz0vIJW36VasQ94SCpu+x6fcXw0yReFgM
         vIemcCfLf7F4Qeg6Q9MvF8OVbr3QV+0K83wCxG2zu8LaEeG4efbzEeuLPvBWVj1Jvgek
         f4uuNAA7sWrKjvazZ75ErJJgg4QhkuEZCy7bS/yE1EYSPUc3ELkC/MGkr7DIp2tlJKP4
         fAYvj/LeBFSQOvGPqrGd8NPpknmVLp56r3OFTGQJk7ovXyTOpTkfBAnxEDg/Jx5GlfHL
         23FhfuFP0iYDVBB9IKAjyivDVJjnBo0swbbz14eLPUPY7X5lxbzYyVVRVrkSO/5Sansa
         Ktww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938390; x=1797543190;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FuvvgENELxyxvUtYTs2ATrK7X+ujpj/7pSJlKY4le3k=;
        b=1GtVmqrC7Q26H/Ad2UoiC+l/sy82l9BaPvKjvrI7Vii3rxaZE+l/fGbgkQZKNzr1g7
         H0rwZGXGZxmcS2H9TxBshz/a7zqFNragZm4zeXcY4R6nQY0rm2wkuct3YnPt2vB9rNJR
         14mDRTFnIpNfM7wvvWTy7UVJSeuwtyT2Kk0Y+k+XFu+SvMhbagsofrlI0EvK6tPPyIsO
         S1Ctfi3EibgHMQN/wJZJxO8tQkuW0wiZTWrAFk3EwRCYnStk8rR4vjmI9o0L8IBYfVMJ
         u3kkCXYfIQapbblO3h6vcchrM0ABnbWc3bCNb0qRhfuyVYWa+b6p3nV3s1QdlXEN/jSs
         zW6g==
X-Forwarded-Encrypted: i=1; AL+hErHdUWA/zXWF7V6kupWepBb9KHs8SVFVOvmnIl8NZodoqc1wqA5xUXXXQYPAU/CLIwm55fwW3PqlUa2NNsgtIg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE3HQmvLsKLX8zFgHRkkDDkbhVm//ZXTOVyEKW53hbGLi4QVvJJ
	87sMw+U3AN+WYsl2JnNDPB5Jte2fXdfDRrblDvg7OxPHgf49+I7wW0Fq
X-Gm-Gg: AZFdTZc3CfJLTh3ma89rBr8AVmdpskoAWMTNE2OYCYyIb9n6/tXn8ofC5yq9lyguHAr
	CdurIIFOEM7FTHvvELdeHoYqKRc0rOJ/rYstoP9TgM7Due2+72jV3M6l9I+vKIvE6mg3n2OaYgM
	y3kJY0lgvItXXK+5MzkGTNz2DVMGPS/3IVfBb4+aD0GvV71vZRbmGlrZtNs6TTOHk+X6G5COF/x
	HB4ot0RBuRssmc5uQEKqathBgnwuTRgvmAONw5qyvEqm3lV8r8xFDzUxLjkx7/grA5XR26+LM1C
	YRmA4rxIV0+1R6IAvrqIr4g+HcvarDJ4YGQLt7px7fLr47Avd2xDoqvL/RU0cwNz1LHM6R/7RO1
	2wZ7r/6gI05Vyj13ocxlzl+S5gyCrdtMLBuUVqmHDiwwcFDIXO7CUiTAcQL8ypSbjfn+A+o8wAQ
	AukT3bKSFt+5Z7l96+xpK/B9rKgEqjCq1ereodw2Yapr5lVlkK2nu5kUhsGwsUY5s7GgS7unORV
	xuzNGoMcINM+03ZaA0X4vP7EpebdpC/8OKj6/NUSKc1b4D3WcLCaojaAWvmUx2RYduElu6gee7x
	RHhTUIrD/XE08AQ0T6A/+Sc5LBs=
X-Received: by 2002:a17:90a:d88c:b0:3b4:aed:d423 with SMTP id 98e67ed59e1d1-3b8ba834872mr333174a91.57.1796938389992;
        Thu, 10 Dec 2026 13:33:09 -0800 (PST)
Received: from localhost ([2a03:2880:ff:4d::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b9587b34sm626059a91.16.2026.12.10.13.33.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:33:09 -0800 (PST)
Date: Thu, 10 Dec 2026 13:33:08 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: Jia Jia <physicalmtea@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	virtualization@lists.linux.dev,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, kvm@vger.kernel.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v8 1/3] vsock/virtio: split socket lookup from
 locked RX processing
Message-ID: <axsalKPCagmKdB6c@devvm29614.prn0.facebook.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
 <20261209145249.143330-2-physicalmtea@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209145249.143330-2-physicalmtea@gmail.com>

On Wed, Dec 09, 2026 at 02:52:47PM +0000, Jia Jia wrote:
> Split virtio_transport_recv_pkt() so socket lookup is separate from
> processing that occurs while holding the socket lock. This prepares the
> receive path to retain a looked-up socket across multiple packets in a
> later change.
> 
> Keep virtio_transport_recv_pkt() on its existing per-packet locking path.
> Pass the caller-provided network namespace to the locked helper so reset
> handling retains its existing semantics. Preserve source validation and
> failure handling.
> 
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>
> Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
> ---
>  net/vmw_vsock/virtio_transport_common.c | 132 ++++++++++++++----------
>  1 file changed, 78 insertions(+), 54 deletions(-)
> 
> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> index f225f53ed4bab..bebf63115b263 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -1774,6 +1774,80 @@ static bool virtio_transport_valid_type(u16 type)
>  	       (type == VIRTIO_VSOCK_TYPE_SEQPACKET);
>  }
>  
> +static struct sock *
> +virtio_transport_find_socket(struct sockaddr_vm *src,
> +			     struct sockaddr_vm *dst, struct net *net)
> +{
> +	struct sock *sk;
> +
> +	sk = vsock_find_connected_socket_net(src, dst, net);
> +	if (!sk)
> +		sk = vsock_find_bound_socket_net(dst, net);
> +
> +	return sk;
> +}
> +
> +/*
> + * The caller holds sk's socket lock.
> + */
> +static void
> +virtio_transport_recv_pkt_locked(struct virtio_transport *t,
> +				 struct sk_buff *skb, struct sock *sk,
> +				 struct net *net)
> +{
> +	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
> +	struct vsock_sock *vsk = vsock_sk(sk);
> +	struct sockaddr_vm src;
> +	bool space_available;
> +
> +	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
> +			le32_to_cpu(hdr->src_port));
> +
> +	/*
> +	 * The socket may have been closed or reassigned after lookup but before
> +	 * its socket lock was acquired. Listener sockets have no assigned
> +	 * transport.
> +	 */
> +	if (sock_flag(sk, SOCK_DONE) ||
> +	    (sk->sk_state != TCP_LISTEN &&
> +	     !vsock_check_source(vsk, &t->transport, &src))) {
> +		(void)virtio_transport_reset_no_sock(t, skb, net);
> +		kfree_skb(skb);
> +		return;
> +	}
> +
> +	space_available = virtio_transport_space_update(sk, skb);
> +
> +	/* Update CID in case it has changed after a transport reset event */
> +	if (vsk->local_addr.svm_cid != VMADDR_CID_ANY)
> +		vsk->local_addr.svm_cid = le64_to_cpu(hdr->dst_cid);
> +
> +	if (space_available)
> +		sk->sk_write_space(sk);
> +
> +	switch (sk->sk_state) {
> +	case TCP_LISTEN:
> +		virtio_transport_recv_listen(sk, skb, t);
> +		kfree_skb(skb);
> +		break;
> +	case TCP_SYN_SENT:
> +		virtio_transport_recv_connecting(sk, skb);
> +		kfree_skb(skb);
> +		break;
> +	case TCP_ESTABLISHED:
> +		virtio_transport_recv_connected(sk, skb);
> +		break;
> +	case TCP_CLOSING:
> +		virtio_transport_recv_disconnecting(sk, skb);
> +		kfree_skb(skb);
> +		break;
> +	default:
> +		(void)virtio_transport_reset_no_sock(t, skb, net);
> +		kfree_skb(skb);
> +		break;
> +	}
> +}
> +
>  /* We are under the virtio-vsock's vsock->rx_lock or vhost-vsock's vq->mutex
>   * lock.
>   */
> @@ -1782,9 +1856,7 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
>  {
>  	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
>  	struct sockaddr_vm src, dst;
> -	struct vsock_sock *vsk;
>  	struct sock *sk;
> -	bool space_available;
>  
>  	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
>  			le32_to_cpu(hdr->src_port));
> @@ -1808,13 +1880,10 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
>  	/* The socket must be in connected or bound table
>  	 * otherwise send reset back
>  	 */
> -	sk = vsock_find_connected_socket_net(&src, &dst, net);
> +	sk = virtio_transport_find_socket(&src, &dst, net);
>  	if (!sk) {
> -		sk = vsock_find_bound_socket_net(&dst, net);
> -		if (!sk) {
> -			(void)virtio_transport_reset_no_sock(t, skb, net);
> -			goto free_pkt;
> -		}
> +		(void)virtio_transport_reset_no_sock(t, skb, net);
> +		goto free_pkt;
>  	}
>  
>  	if (virtio_transport_get_type(sk) != le16_to_cpu(hdr->type)) {
> @@ -1828,53 +1897,8 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
>  		goto free_pkt;
>  	}
>  
> -	vsk = vsock_sk(sk);
> -
>  	lock_sock(sk);
> -
> -	/* Check if sk has been closed or assigned to another transport before
> -	 * lock_sock (note: listener sockets are not assigned to any transport)
> -	 */
> -	if (sock_flag(sk, SOCK_DONE) ||
> -	    (sk->sk_state != TCP_LISTEN &&
> -	     !vsock_check_source(vsk, &t->transport, &src))) {
> -		(void)virtio_transport_reset_no_sock(t, skb, net);
> -		release_sock(sk);
> -		sock_put(sk);
> -		goto free_pkt;
> -	}
> -
> -	space_available = virtio_transport_space_update(sk, skb);
> -
> -	/* Update CID in case it has changed after a transport reset event */
> -	if (vsk->local_addr.svm_cid != VMADDR_CID_ANY)
> -		vsk->local_addr.svm_cid = dst.svm_cid;
> -
> -	if (space_available)
> -		sk->sk_write_space(sk);
> -
> -	switch (sk->sk_state) {
> -	case TCP_LISTEN:
> -		virtio_transport_recv_listen(sk, skb, t);
> -		kfree_skb(skb);
> -		break;
> -	case TCP_SYN_SENT:
> -		virtio_transport_recv_connecting(sk, skb);
> -		kfree_skb(skb);
> -		break;
> -	case TCP_ESTABLISHED:
> -		virtio_transport_recv_connected(sk, skb);
> -		break;
> -	case TCP_CLOSING:
> -		virtio_transport_recv_disconnecting(sk, skb);
> -		kfree_skb(skb);
> -		break;
> -	default:
> -		(void)virtio_transport_reset_no_sock(t, skb, net);
> -		kfree_skb(skb);
> -		break;
> -	}
> -
> +	virtio_transport_recv_pkt_locked(t, skb, sk, net);
>  	release_sock(sk);
>  
>  	/* Release refcnt obtained when we fetched this socket out of the
> -- 
> 2.53.0
> 

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
