Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938247;
	b=CR12XnOK5wlFVnjL9vKjq+GSRefFo4XL6KJEJ3HtbUMg8F6dPN5LeKK8x1ONdWmqKqI5
	 1tAZaROoLlsxnkvbPLls6TMp2pUebI1YqKQxZohKdVsTcZmdpkVm+Pj2IDlgjsx0prYbQ
	 XCItCf6Fjcw8O+4EyRhWQb3SWWEjSj+iCeMSiuCHkpyWKTaX83iQSkayoNazpjO0gdbrJ
	 PsGu7Z00pAzBMO4kXGG07qtll0MVtow6j1ItMflGoyX5EshfNUls2TfM8kSJxb3QntDL2
	 PSyIRxLXpte8ugeH3Gfa9WbT31VDdkHHM/Jd8KC+nlCdbdoctIrfHykrWLgv28EPprg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ag0CRMqifGILAm21OjEPRaTXte6CMjYqUwDg1QwwU04=;
	b=dNX/dLNt0zwZ60o56Uep1dI0UAut+4ziohcs+eXCvFjF7xy3V7NuxLonO0tZgLjRlPMQ
	 GO3kZ4HWinthcLTJ/V8ywHfnaIchRo6GtpSzYxt0aC2QYE8Y+rSCn1eSSZsyt4ZK6+D6p
	 7bl3dFwq6aevVhwigSRHgkzPH1YFaic68Oq8uDq+LewgVjhne/TW0DJZDT2hIyZWK8KC4
	 h1p9w2N+xXgLAHVYANzdBS9PWPcEa2IxJOpVnfSc6Rvp3eq0lD6aTtQ2PWxSJf/IBkcGE
	 PF3HISLmIwasNn96mpLzWwCu8mfzqbhrEEx8TksJqT3b2EyYJ2mb2j+CVrGeSudABhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5pzgbDd;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD299606A327
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 21:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD299606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5pzgbDd
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so145263a91.1
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 13:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938246; x=1797543046; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ag0CRMqifGILAm21OjEPRaTXte6CMjYqUwDg1QwwU04=;
        b=Y5pzgbDdGonbYP0NdvCEKVOS/pO9wkqnlr9oSNiwn/Nxtuz1vFNtzOLkq9jXC6q5/n
         pSvp0sxIJQ7QX7uRtDWNkcI21pljxzQTeZ3bT+RMppY0+5OR6m1gu0xhTOO0lsiEA4Tv
         tVKKCyDletsLDjh2Pv2e55zn9/5Gt1LA+cxaOVkfUdDYOx8PJfl0FSCzSialisjuVwfW
         Q8Ja8eCyout1Eu6zaS89GWgLGzvvII7eNAAlCqTDSVBpXNwbAUGjWg6Aud/qXfUJAVn5
         5nEYyM7Hon0dfjGwu5fOIaTj9IS0olwgKeLVh/KewfOAQL5ZzgffdJ9sfe2daScXdeqQ
         fP3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938246; x=1797543046;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ag0CRMqifGILAm21OjEPRaTXte6CMjYqUwDg1QwwU04=;
        b=R0EiqHG2Kc4NhWxVjKyEQHGUWnIm+i/vrSJULvOthQ1izwFcI/0zizFOW7mKsnfihv
         Kgsep8S16IvhRwI4Ro5TZqoE9mAKfdbVr0wkdxVzAVWRAr4awR2zrYMAN4pnb2Gk6ZAZ
         aQXNr3GdfYnJ+dNCwVuWjx/t1V0ZmedcyanbZGlGoybi0ENna6MysPbCL6SQ8z5REwya
         pssM2DH/+uCoi5ltjNyE4eFHa05l4HRYm7+hVHd1e45CLle1sXMJ21zE3uJpBx8TuE2R
         Qz5hYSDFldUrAlvoxiF9sXbzGofA6Rx/qwgAATiQleXKbg3tIogwmWcxN9rRCeLr8BKI
         5R0w==
X-Forwarded-Encrypted: i=1; AL+hErGlwKUl/REJs89q9KZhK41cYSa1o4DY4RvoJkKzU3zWwp3/EBCXQdkBIQZv2otnSv/ftGQdmMvImVqRul0Z2w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEXnCL1ke7LJYOjpgWog9nI0O4bvVukC6eRvOV3jaPhHWH7ZB56
	/Q4GVoRz34u6qRuTScmZcr2j6j/w1rdunfNTr0/w/aYCV5oq7534G6KS
X-Gm-Gg: AZFdTZdHyctBGY/htSVeO1PyrtPgZoTjZBFs8qM+r4DDO0pWqVBen7arxFGPPNOAdaP
	oqYmqxgrVkz8wvgXbjWhSMh6kGEbgXCvhRVIxEBPgkwd1dbSdpmOtvClA4fSa6plAZ5rc6k88sp
	poCHvfQn5QXtkjc1qV7OIs7gdrHf40KzB+Uty564dF6iZahH2iBu4iZfm9wBJY+MTwTefLdi+UX
	ch8qLVcm0iivJnoc99JctfSH3kKMm8M+a8X8hTkCLszLTcPQVsoUBbNEDqQiVCiqtksPw7CHjXT
	KQDmE3lKdE5G0JZE+K3KMuq563QGBVuN3DzWjktDqanxNfJ/h5/6grf04KOuDHk/mjLs45rbaLx
	ty5McBlybZPzE2G0cxYkWwv5R4oUAg0C9D8w5vOBmNptdaq/lGjY4AWTN0l8i7lXkwHN54nCTbi
	r8yB2St3ZOKGF6LOnvVS0ydCQsj5S2Hj2dzUswkcGbd8pRGoExbmT97a4nhdzI0TsCtCdcSRaqM
	u9tyvWejdUSY8vJkUXuBzS1H4PZrcvs2UIYOdYcG035JmpX3CsANAmwmhnLF0XeReLJ2o8QG2fr
	MKGmgCySzmEJSnIPPehBX31TNw==
X-Received: by 2002:a17:90b:58c7:b0:3a4:adea:50ad with SMTP id 98e67ed59e1d1-3b8ba7ff683mr333109a91.27.1796938245760;
        Thu, 10 Dec 2026 13:30:45 -0800 (PST)
Received: from localhost ([2a03:2880:ff:73::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc207f8asm312753a91.11.2026.12.10.13.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:30:45 -0800 (PST)
Date: Thu, 10 Dec 2026 13:30:44 -0800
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
Subject: Re: [PATCH net-next v8 3/3] vsock/virtio: amortize RX socket locking
 for stream packets
Message-ID: <axsaBFVFrgXN/PQr@devvm29614.prn0.facebook.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
 <20261209145249.143330-4-physicalmtea@gmail.com>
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
In-Reply-To: <20261209145249.143330-4-physicalmtea@gmail.com>

On Wed, Dec 09, 2026 at 02:52:49PM +0000, Jia Jia wrote:
> The virtio-vsock RX worker looks up a socket and takes its lock for every
> packet. Retain the connected lookup reference and socket lock across a
> bounded run of STREAM/RW packets for one established socket.
> 
> Reuse the locked socket while packets match the same flow. Finish the
> batch on a flow change, non-RW traffic, or a change to
> the socket state or transport. A connected lookup miss falls back to the

nit: I think this transport check is gone now?

> existing receive path, which can still find a bound socket.
> 
> Limit an uninterrupted socket-lock ownership interval to 64 packets. The
> limit uses VHOST_NET_BATCH as a reference; it is a policy choice rather
> than a protocol limit.
> 
> Beyond this limit, a larger batch would only further amortize socket
> lookup and lock/unlock operations, while virtqueue work, validation,
> tracing, skb ownership, credit update, and queueing remain per-packet. I
> therefore expect diminishing returns while the uninterrupted socket-lock
> interval continues to grow, but I have not measured larger limits yet.
> 
> Only the guest virtio RX worker is changed. The benchmark exercises the
> host-sender-to-guest-receiver direction, where this worker is on the
> receive path. I have not measured the corresponding worker and socket-lock
> overhead in vhost-vsock or vsock_loopback, and they use different worker
> and locking models. Leave those paths unchanged pending separate policy
> and validation. I plan to evaluate vhost-vsock separately as follow-up
> work.
> 
> Performance:
> 
> Tested on a single-stream vsock connection (one Guest receiver thread on
> CPU0, virtio-vsock IRQ on Guest CPU1, fresh QEMU Guest per state, with 16
> accepted, balanced AB/BA pairs per payload). The host uses vhost-vsock.
> 
> For throughput, vsock_perf runs on the host as the
> sender, with a custom single-threaded Guest receiver pinned to Guest CPU0
> using blocking recv(). The table uses a 64K buffer. The virtio-vsock
> IRQ/RX worker is pinned to Guest CPU1. To normalize run times across
> payloads into a bounded, deterministic window and avoid long runs being
> skewed by host background noise or virtualization scheduling jitter,
> transfer sizes scale proportionally with the request size (64B/64M,
> 256B/256M, etc.), capped at 2G for 4K-64K. The custom receiver keeps the
> recv() size and count explicit; vsock_perf's receiver uses poll()+read().
> 
> End-to-end RX throughput
> (64K Guest recv() size, SO_RCVLOWAT=1; Gbit/s):
> 
>   payload  baseline RX  series RX  throughput change (95% CI)
>            (Gbit/s)     (Gbit/s)
>   64B          0.1212      0.2555  +110.81% [+106.99%, +114.70%]
>   256B         0.5551      1.0212  +83.95% [+79.94%, +88.06%]
>   512B         1.0568      1.8761  +77.53% [+73.02%, +82.15%]
>   1K           1.9260      3.1453  +63.31% [+58.58%, +68.17%]
>   4K           3.9497      7.5715  +91.70% [+86.36%, +97.19%]
>   8K           4.8355      8.0738  +66.97% [+62.71%, +71.33%]
>   16K          5.4708      8.0804  +47.70% [+44.61%, +50.86%]
>   64K          5.8880      8.2147  +39.52% [+35.87%, +43.26%]
> 
> Fixed-syscall stress test
> (receiver recv() size = sender write size; Gbit/s):
> 
>   payload  baseline RX  series RX  throughput change (95% CI)
>            (Gbit/s)     (Gbit/s)
>   64B          0.1435      0.2750  +91.60% [+82.19%, +101.50%]
>        recv() calls (baseline/series): 1048577/1048577
>   256B         0.4218      0.9659  +129.00% [+110.65%, +148.95%]
>        recv() calls (baseline/series): 1048577/1048577
>   512B         0.8062      1.6979  +110.60% [+94.49%, +128.04%]
>        recv() calls (baseline/series): 1048577/1048577
>   1K           1.5116      2.9585  +95.72% [+85.22%, +106.82%]
>        recv() calls (baseline/series): 1048577/1048577
>   4K           3.0190      6.3147  +109.16% [+99.17%, +119.66%]
>        recv() calls (baseline/series): 537756/525298
>   8K           4.0434      7.3899  +82.76% [+75.28%, +90.56%]
>        recv() calls (baseline/series): 276505/263947
>   16K          4.9556      8.2543  +66.56% [+61.89%, +71.38%]
>        recv() calls (baseline/series): 147233/132504
>   64K          5.8581      8.2548  +40.91% [+36.91%, +45.03%]
>        recv() calls (baseline/series): 50990/33103
> 
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>
> ---
>  include/linux/virtio_vsock.h            |  8 +++
>  net/vmw_vsock/virtio_transport.c        | 40 ++++++++++-
>  net/vmw_vsock/virtio_transport_common.c | 89 +++++++++++++++++++++++--
>  3 files changed, 130 insertions(+), 7 deletions(-)
> 
> diff --git a/include/linux/virtio_vsock.h b/include/linux/virtio_vsock.h
> index f91704731057e..fff7580fc543e 100644
> --- a/include/linux/virtio_vsock.h
> +++ b/include/linux/virtio_vsock.h
> @@ -282,6 +282,14 @@ void virtio_transport_destruct(struct vsock_sock *vsk);
>  
>  void virtio_transport_recv_pkt(struct virtio_transport *t,
>  			       struct sk_buff *skb, struct net *net);
> +
> +/*
> + * For length-validated STREAM/RW packets. A non-NULL *batch_sk owns a socket
> + * lock and a connected lookup reference that the caller must release.
> + */
> +bool virtio_transport_recv_pkt_batch(struct virtio_transport *t,
> +				     struct sk_buff *skb, struct net *net,
> +				     struct sock **batch_sk);
>  void virtio_transport_inc_tx_pkt(struct virtio_vsock_sock *vvs, struct sk_buff *skb);
>  u32 virtio_transport_get_credit(struct virtio_vsock_sock *vvs, u32 wanted);
>  void virtio_transport_put_credit(struct virtio_vsock_sock *vvs, u32 credit);
> diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_transport.c
> index 4f9aa9c4c3aa5..1e6215b95ab78 100644
> --- a/net/vmw_vsock/virtio_transport.c
> +++ b/net/vmw_vsock/virtio_transport.c
> @@ -22,6 +22,12 @@
>  #include <linux/mutex.h>
>  #include <net/af_vsock.h>
>  
> +/*
> + * Bound the number of packets processed while an RX worker owns a socket
> + * lock. The 64-packet policy uses VHOST_NET_BATCH as a reference.
> + */
> +#define VIRTIO_VSOCK_RX_BATCH_MAX	64
> +
>  static struct workqueue_struct *virtio_vsock_workqueue;
>  static struct virtio_vsock __rcu *the_virtio_vsock;
>  static DEFINE_MUTEX(the_virtio_vsock_mutex); /* protects the_virtio_vsock */
> @@ -633,6 +639,8 @@ static void virtio_transport_rx_work(struct work_struct *work)
>  {
>  	struct virtio_vsock *vsock =
>  		container_of(work, struct virtio_vsock, rx_work);
> +	struct sock *batch_sk = NULL;
> +	unsigned int batch_pkts = 0;
>  	struct virtqueue *vq;
>  
>  	mutex_lock(&vsock->rx_lock);
> @@ -685,11 +693,41 @@ static void virtio_transport_rx_work(struct work_struct *work)
>  			/* Force virtio-transport into global mode since it
>  			 * does not yet support local-mode namespacing.
>  			 */
> -			virtio_transport_recv_pkt(&virtio_transport, skb, NULL);
> +			if (hdr->op != cpu_to_le16(VIRTIO_VSOCK_OP_RW) ||
> +			    hdr->type != cpu_to_le16(VIRTIO_VSOCK_TYPE_STREAM)) {
> +				if (batch_sk) {
> +					release_sock(batch_sk);
> +					sock_put(batch_sk);
> +					batch_sk = NULL;
> +					batch_pkts = 0;
> +				}
> +
> +				virtio_transport_recv_pkt(&virtio_transport,
> +							  skb, NULL);
> +				continue;
> +			}
> +
> +			if (!virtio_transport_recv_pkt_batch(&virtio_transport,
> +							     skb, NULL,
> +							     &batch_sk)) {
> +				batch_pkts = 0;
> +				continue;
> +			}
> +
> +			if (++batch_pkts >= VIRTIO_VSOCK_RX_BATCH_MAX) {
> +				release_sock(batch_sk);
> +				sock_put(batch_sk);
> +				batch_sk = NULL;
> +				batch_pkts = 0;
> +			}
>  		}
>  	} while (!virtqueue_enable_cb(vq));
>  
>  out:
> +	if (batch_sk) {
> +		release_sock(batch_sk);
> +		sock_put(batch_sk);
> +	}
>  	if (vsock->rx_buf_nr < vsock->rx_buf_max_nr / 2)
>  		virtio_vsock_rx_fill(vsock);
>  out_nofill:
> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> index bebf63115b263..8764405c07c4b 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -1787,10 +1787,21 @@ virtio_transport_find_socket(struct sockaddr_vm *src,
>  	return sk;
>  }
>  
> +static bool
> +virtio_transport_recv_pkt_set_owner(struct sk_buff *skb, struct sock *sk)
> +{
> +	if (skb_set_owner_sk_safe(skb, sk))
> +		return true;
> +
> +	WARN_ONCE(1, "receiving vsock socket has sk_refcnt == 0\n");
> +	return false;
> +}
> +
>  /*
> - * The caller holds sk's socket lock.
> + * The caller holds sk's socket lock. Return false if socket/source validation
> + * rejects the packet.
>   */
> -static void
> +static bool
>  virtio_transport_recv_pkt_locked(struct virtio_transport *t,
>  				 struct sk_buff *skb, struct sock *sk,
>  				 struct net *net)
> @@ -1813,7 +1824,7 @@ virtio_transport_recv_pkt_locked(struct virtio_transport *t,
>  	     !vsock_check_source(vsk, &t->transport, &src))) {
>  		(void)virtio_transport_reset_no_sock(t, skb, net);
>  		kfree_skb(skb);
> -		return;
> +		return false;
>  	}
>  
>  	space_available = virtio_transport_space_update(sk, skb);
> @@ -1846,6 +1857,8 @@ virtio_transport_recv_pkt_locked(struct virtio_transport *t,
>  		kfree_skb(skb);
>  		break;
>  	}
> +
> +	return true;
>  }
>  
>  /* We are under the virtio-vsock's vsock->rx_lock or vhost-vsock's vq->mutex
> @@ -1892,10 +1905,8 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
>  		goto free_pkt;
>  	}
>  
> -	if (!skb_set_owner_sk_safe(skb, sk)) {
> -		WARN_ONCE(1, "receiving vsock socket has sk_refcnt == 0\n");
> +	if (!virtio_transport_recv_pkt_set_owner(skb, sk))
>  		goto free_pkt;
> -	}
>  
>  	lock_sock(sk);
>  	virtio_transport_recv_pkt_locked(t, skb, sk, net);
> @@ -1912,6 +1923,72 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
>  }
>  EXPORT_SYMBOL_GPL(virtio_transport_recv_pkt);
>  
> +bool virtio_transport_recv_pkt_batch(struct virtio_transport *t,
> +				     struct sk_buff *skb, struct net *net,
> +				     struct sock **batch_sk)
> +{
> +	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
> +	struct sock *sk = *batch_sk;
> +	struct sockaddr_vm src, dst;
> +
> +	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
> +			le32_to_cpu(hdr->src_port));
> +	vsock_addr_init(&dst, le64_to_cpu(hdr->dst_cid),
> +			le32_to_cpu(hdr->dst_port));
> +
> +	if (sk && !vsock_connected_match(vsock_sk(sk), &src, &dst, net)) {
> +		release_sock(sk);
> +		sock_put(sk);
> +		*batch_sk = NULL;
> +		sk = NULL;
> +	}
> +
> +	if (!sk) {
> +		sk = vsock_find_connected_socket_net(&src, &dst, net);
> +		if (!sk)
> +			goto recv_pkt;
> +
> +		if (sk->sk_type != SOCK_STREAM) {
> +			sock_put(sk);
> +			goto recv_pkt;
> +		}
> +
> +		lock_sock(sk);
> +		*batch_sk = sk;
> +	}
> +
> +	trace_virtio_transport_recv_pkt(src.svm_cid, src.svm_port,
> +					dst.svm_cid, dst.svm_port,
> +					le32_to_cpu(hdr->len),
> +					le16_to_cpu(hdr->type),
> +					le16_to_cpu(hdr->op),
> +					le32_to_cpu(hdr->flags),
> +					le32_to_cpu(hdr->buf_alloc),
> +					le32_to_cpu(hdr->fwd_cnt));
> +
> +	if (!virtio_transport_recv_pkt_set_owner(skb, sk)) {
> +		kfree_skb(skb);
> +		goto release;
> +	}
> +
> +	if (!virtio_transport_recv_pkt_locked(t, skb, sk, net) ||
> +	    sk->sk_state != TCP_ESTABLISHED || sock_flag(sk, SOCK_DONE))
> +		goto release;
> +
> +	return true;
> +
> +release:
> +	release_sock(sk);
> +	sock_put(sk);
> +	*batch_sk = NULL;
> +	return false;
> +
> +recv_pkt:
> +	virtio_transport_recv_pkt(t, skb, net);
> +	return false;
> +}
> +EXPORT_SYMBOL_GPL(virtio_transport_recv_pkt_batch);
> +
>  /* Remove skbs found in a queue that have a vsk that matches.
>   *
>   * Each skb is freed.
> -- 
> 2.53.0

This all LGTM, though I do think Sashiko's item is worth resending.

Best,
Bobby
