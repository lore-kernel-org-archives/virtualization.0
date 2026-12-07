Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663218;
	b=oIiiEA6WtBlCX8m3S+F0WssA6sm4rbMYYYOekNkH6kfrH/NyNT43OA9QI5IOsnEz3dB4
	 xqk0kNOfH3N+459LUqez0+Bs4HTuBHOz8XBYWynQSY1KXSY5QnHo60tAE08F+LLYTirRO
	 SUcIjOybeUeKqYM9OfjV41qGlXptWUHHKYc4P8JTPSpzw4T7fy3qKQOGCP1133MYQs9kh
	 J8Q6Bt7MXMl4i1s8pyhhTJ5llBbp681P7+lSZPj4HUPsCFa0VIvwAEqKEKwHpMDynkADz
	 cAAL7K/vZNhMLayxVxfIXEhS1EzqiTyM6WvaO04wjOkh4cjlbHddV9WYmuIBfV2CHiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=y2aKPemrH47IwxSFRpjbfH9Dn6HJ9zgnvwspSkG8s3w=;
	b=NefWzd5yRIRba8v/A2i13PFgbs9DO8TmatyctoxnNUVOFo+raV6ljjybR3zdlL1yukmA
	 vhsUlds+gGgX7B+gqC1/eBnOl86JpwoDM2yC2JUwv795ZDomtqtWECzS6TXM2nvVK8yrS
	 44ncWMqCRkuUGgJKQRxyVDB6w4EMtSLneUw7cslO0e25JMqLcuaag6vu18ctSOYovxdms
	 UiE7o4UXY8yZ1iK4NoA3buNZDGKxzSDxpoAdKaDI77WD9pho6kJvStSr4JjGI91qOAea2
	 mreL4ObI17pxrXqZvA8hO3tspMrzJpwiBnZQbyQZYxcNTQzqN+CDVkIktO3Z5CtLJiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMV2QR5a;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20915606A321
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 17:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20915606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMV2QR5a
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso1375505a12.3
        for <virtualization@lists.linux.dev>; Mon, 07 Dec 2026 09:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663217; x=1797268017; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y2aKPemrH47IwxSFRpjbfH9Dn6HJ9zgnvwspSkG8s3w=;
        b=rMV2QR5a/F4JvFoeIUB5E3sroOrhHzME7X7MdzQ5k/UisW6Ch5i0T4EF0B6O/Y3oTN
         6yidAZoHRR59LoESqShMEBSdSkXrx2M7YiLYQrHF/aI6BzEHRLSPwiW20duvFjNXxaNH
         DWsOcZC7EWqOLTE1VHF7SJB2kzzLiIpK2cazWgCyiRYiMYrJlPkp4xV0Z+jcAnf7Hvli
         FA6KEyJrqtojQgfmNtJUOVsED60nZ2pHORM/Qj4Slrpq8DBOsxzS2filuRtgOCIUSSIF
         BwYCfs82LaK+0AtPW15bSd/ih6qdZeMikq8jcktp2Q94d2TokdHqtyR53kn9OmubIMz2
         OKKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663217; x=1797268017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2aKPemrH47IwxSFRpjbfH9Dn6HJ9zgnvwspSkG8s3w=;
        b=m3I3lAjz+IrfJP0xM+PR4uD7ZGVpsWTcX1FZ206slGVQpXnUWoO/qu+zJ5NqPsI7Wk
         ZbIWaUz+pOsG+DfgIdPbxEMu18YiXerHcyXu6kB2SoOa9z4CdZACVI9+2gEZdk6WAla8
         n9xsHGf9zH7vF2n8gaHFIlRYNuCooztTYBrUgMLZHsJT+dVARGdnYKKcaEmw7cV9xyLK
         EoW5nFbCeztqJ6S7qHOB0fpOWAoUKuvbn51eXAxaejDzyp+9njI7QJc6A7XYprS1kBDu
         I0lFc15MCOWAE3Jz9nmHScqv4c4Q80MEkcHzgoqsIyn1PllEpOXo0JL2kXE4gi7BJez3
         ZwuA==
X-Forwarded-Encrypted: i=1; AL+hErFJKkEqlK32UTGnZHzK3l3zSPvn/o1UN/2EZ2uW8pmov7uM7rE9cQ+J0n2I8wBm1nJVcOw8KGLCIlczYbpzmQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/jQJqifbtfHhJhbJEkJLCTwE62i/qxWGMqzM5kAaK4/uyIZ7S2
	rjV22cgwwzkyZ9ILnm76+5dlh3L2yEPm1Lx8Wasp0U3oXJ7uWezzXEF1
X-Gm-Gg: AZFdTZcAPtJRb9YfhSab2BjsaleUOgaMJBYH8M0yviPXg7FLMWHRChwhsnKKxnQ8A7O
	xlZ+iJgvV2zpb0sbnyZRiqogiEtsuoX0KYTQ36DppJ5HZYBZuUISO5/shnPS7ka/CmvfsdmhWEQ
	CCv9NhANg1FhBOn18og2uAcd55pwP4KIJuRjPopVGehC6jJqP55O3FBdreKWaxy47ksBuZ6JUA6
	+GpzSLVsc81L2PgDsOvbSeZR31vsjiqzJWjSGk5yUgQY4VNaFKAKC6yhGafiBMquMLFaezu+HEH
	AWjT6qV23hxTXZK9eu6kIOJTAz3/Gw0w2jrAVAh63bRQMsAnM3ijdxj227jU7fC66IINQfbTBMI
	X+rHM4A6IXGG+NHJIoQKIUCO9XHA/OhoEReKRlgBhfc/INlXFxBkBWDILmK2zSolVt98g20g3Ie
	J1sHe7DSmr+h458ypXJKAlj987W1T3+YR5h6M2H6D9SV0z7vGIT9vC6tJDLLvIxFev5Ie1QqUTW
	nB5VSAttUT9nGnPj1ozBxeqaXwcOns+jkMWYsLM5vD+cQixfBvJpjgubKN55ymubj6KvbRo0abu
	GOPF5vIaq4cdWI9SKY/KWTGUUr8O7RzMslEqlKO4Ee16
X-Received: by 2002:a05:6a21:4801:b0:3eb:a628:10ae with SMTP id adf61e73a8af0-4156174183amr10578601637.28.1796663217238;
        Mon, 07 Dec 2026 09:06:57 -0800 (PST)
Received: from localhost ([2a03:2880:ff:8::])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce15ab37929sm1046856a12.25.2026.12.07.09.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:06:56 -0800 (PST)
Date: Mon, 7 Dec 2026 09:06:55 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Stellman <bugs@stellman-greene.com>,
	virtualization@lists.linux.dev, kvm@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH net v3] vsock: wait for EOM before reporting SEQPACKET
 readable
Message-ID: <axbnr+VfpaY1iolK@devvm29614.prn0.facebook.com>
References: <20261205191532.24016-1-bugs@stellman-greene.com>
 <sashiko-outbox-252763@kernel.org>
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
In-Reply-To: <sashiko-outbox-252763@kernel.org>

On Sun, Dec 06, 2026 at 07:15:44PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] vsock: vsock_data_ready() misses wakeups for 0-byte SEQPACKET
>   EOM messages
> --
> 
> commit 106a183aabbee899c69c3b97218d21d217c3c87e
> Author: Andrew Stellman <astellman@stellman-greene.com>
> 
> vsock: wait for EOM before reporting SEQPACKET readable
> 
> This commit changes virtio_transport_notify_poll_in() to check for a
> complete message via virtio_transport_seqpacket_has_data() for
> SOCK_SEQPACKET, and restricts the SO_RCVLOWAT check in vsock_data_ready()
> to SOCK_STREAM sockets.
> 
> > diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> > index 1d7d53542724f..8f3daee52d45a 100644
> > --- a/net/vmw_vsock/af_vsock.c
> > +++ b/net/vmw_vsock/af_vsock.c
> > @@ -1118,8 +1118,12 @@ EXPORT_SYMBOL_GPL(vsock_stream_has_space);
> >  void vsock_data_ready(struct sock *sk)
> >  {
> >  	struct vsock_sock *vsk = vsock_sk(sk);
> > +	int target = 1;
> >  
> > -	if (vsock_stream_has_data(vsk) >= sk->sk_rcvlowat ||
> > +	if (sk->sk_type == SOCK_STREAM)
> > +		target = sk->sk_rcvlowat;
> > +
> > +	if (vsock_stream_has_data(vsk) >= target ||
> >  	    sock_flag(sk, SOCK_DONE))
> >  		sk->sk_data_ready(sk);
> >  }
> 
> [Severity: Medium]
> Can vsock_data_ready() miss wakeups for a zero-length SOCK_SEQPACKET
> message?
> 
> A peer such as a guest over vhost-vsock can send a zero-length
> VIRTIO_VSOCK_OP_RW packet with VIRTIO_VSOCK_SEQ_EOM on an empty receive
> queue.  virtio_transport_recv_enqueue() queues the skb and increments
> vvs->msg_count while leaving vvs->rx_bytes at 0.
> 
> virtio_transport_notify_poll_in() now reports readable because
> vvs->msg_count is non-zero, while vsock_stream_has_data() returns 0.
> vsock_data_ready() then skips sk->sk_data_ready(sk), leaving blocked
> poll/epoll waiters asleep until another packet or disconnect arrives.
> 
> Also checking vsock_connectible_has_data(vsk) > 0 for SOCK_SEQPACKET in
> vsock_data_ready() would wake waiters on zero-length EOM messages while
> keeping per-fragment callbacks for packets that carry data.

Unfortunately, I think Sashiko is right here. I think a Linux guest
won't send a zero-length message, but technically the spec does allow it
AFAICT. Since it is a small change, I think its worth doing now.

Best,
Bobby
