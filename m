Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938335;
	b=bmB2rwDNKKHiMKdUEIskmQz8P83Q6T4r94fd12u89t7mo9Ij/MJwV/OInDmH9s4ep145
	 21FGKvYdVOTzQxY4QDP02JidGybTFcuq15k5fdEREk8FabWhGZsOIrb3VTQg2+8ixhFEI
	 Wr7NV9n5TZGMAJu1Qrn38qZsJrODMuLh0g3V5q1vodDG60vWGxFgXvGbkjX0FOONRX0Yd
	 SK2mQk7AdSXZD9Y/26uGXXzV8sfoDuPQ7S+g1ecVf5ZYse82U3tLO7z+EjGr/gNdviSrF
	 O3iT7irz85Mt34UWGqG5dIn+mXGBfFRL5SxF0rK0a5q5g2TnoSyXNnSWWkc+tMRQV4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LBb657agYG2+quZXejmEFISybHHB8lsaAxao+Ch90V8=;
	b=Wyx1z8ujArF51iWYLSKSMWh4LbnAXBI2dKRL+eqXOY99ju5DDc2Qou+xvE0PLjjJ79lG
	 k7iKPxPfzjHJQP4AMES1r5stqPaupz9RnCV03rPu2TSgMZ3k1QqKgozGhzrncxNQNX/3w
	 aZ9Qg7h7RKliCerQeld57UoDkXIGbAc6+0UNpVqRfPF9P6s0wqnuAIAGwoCyOyxweplPg
	 CjJLGnkDz/kh1DUT5ONj0JKGYdEGmwO+KeoQjbWejX76zgZjyUbzEpk6wwsmQuw39ZCVp
	 1ktlZZvK6z7loqZO9/BekfDMaDp768kIhIStYSD/yRRbFbPPKVpOEtW97NeDytIrG8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1H4bQvE;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD49606A327
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 21:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD49606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1H4bQvE
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0621eec70so1416335ad.2
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 13:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938334; x=1797543134; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LBb657agYG2+quZXejmEFISybHHB8lsaAxao+Ch90V8=;
        b=M1H4bQvEPNsD1fmi6xZtv8zgoPGRQj1qb5mTPH663BCikvmXYARdw2JXG+gGSuLSBI
         rEeem8sIQqPAkVkmV07CFcXgid9aQn7e8BrgvyGMBa/GUqmbXJ1zhzSsCQRRoukuH2/Y
         6kkOEfpao5Ev7ekoHNHWVMmHiIVg6mW6zVTa9Oj+MMSfztd5XLQZggMU0DiNfnH9OTdd
         X68MfizMMuLNsfRs6Y8bJAPS4mPWjp0VrC7SDOHeUnMJYEGRaD5b+bRUO5G1ryhE7exT
         UxkAiUdYFALm1EbxP8QTz++JuqysLl+9HJ3dU5QrbKbtqr2Oxb7ygs2225x5dS02mhwk
         vDhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938334; x=1797543134;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LBb657agYG2+quZXejmEFISybHHB8lsaAxao+Ch90V8=;
        b=itzkfr4KpyUr6NFynjwaqzG1nNgVJKTgUdLIWHI5xWkDDD8I8UTDSbtiY+i1ORkO59
         IuMjNca94RU8ZYVMDrU8VCcoub59cjitJaeGH9Q8ENNwmfWcMRu8KfyGYvAaf47c5SAh
         TPAxUAmiIKvjOyd6oUk9gkj0bjiwT/tu9PLMXw5oCyDgRWfb2i4J1uRXMbeG8IRm4k0H
         vJxrJq/6ArJx52LhaeKRGPPNQX4WdxnaXwn6H8rsj0d1kX+5RxhR+IaDGxRjDZ9Q8+OD
         lTryxziQxWoHNEFPPTpzefdu+yl0mdWgMUquj3hw82HRd4EU4tQ0vC8SZvd2VSI8D4YF
         8OPw==
X-Forwarded-Encrypted: i=1; AL+hErHiaGtE4xrcUSNLJaxLoi2TcJ7XTGJDAKl7lCkZeWp/jtNbWdX3MNsNh/Tz/XIJLYwQBTxVCc7avuRQl+Jg3A==@lists.linux.dev
X-Gm-Message-State: AB4q+uF/p55HnM8WREUbHe75u0TOfpOONa7x3gAO2LWOWS74n2hDZp+v
	wrzDY6CkDUn16qSNr2LxoH7qX/TmBKVuu3FN2/8BY+h0lDinp6GHARXV
X-Gm-Gg: AZFdTZcFBdTIRfRhfMlRFP4HtnrnxUuzTEbA+/uXNGFrTSifQH0Qw4pbS33NlMSCJIU
	qKRsqWR8S4UX4TAfYrnPvNaM/flndJMbIdAziqEzx4P0iFQttNOPeR4YK1RJUCT/ie8+mI33k/0
	pF+FEKoDU6bVIkl0OrWycx2giGmbFjtVZItmlSDTjxbWI8ZkpguYq+C4Q4ekEupeTvk5om/5nAX
	JlZtY3SRREhBzqM0q/pU68eZpiknASsp6GKqd8JDJW5tAsyaHHZ3O4j6klFfSxT2JK6QcenGtwi
	M+pbPzPkjK2aOaqwwSyNP56qTEUpC8ficoHb312JOJR3KEMAUNEP1a02hatW9OBNzGHu2KcxAiJ
	Q6GujAZtQcpwrvKdeoBsUxQzInq8CUWoe3cwpE6QXgiSZQnol8IMls8Ti9JAcsQ0dShrdyogNSB
	NgaQiFpRSDO6qJqrKpnKrSs/KiiRbL3TksM0wJsu8BETSwdk9fdDIruKL8mC8c+a6q4IateUMC7
	YIzAeVn7WVVEGN+3tnGn/Nbcx+AV5GKM9UIJVd70cez5yO+R62E63rvPT+35vSRwm/fmijc2Tu7
	5tcYQv3cKPjMvMhZPtDTk+3a
X-Received: by 2002:a17:903:1a4d:b0:2f0:96e5:1850 with SMTP id d9443c01a7336-2f47bc323d5mr6009735ad.58.1796938333851;
        Thu, 10 Dec 2026 13:32:13 -0800 (PST)
Received: from localhost ([2a03:2880:ff:8::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a19b0sm1606725ad.42.2026.12.10.13.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:32:12 -0800 (PST)
Date: Thu, 10 Dec 2026 13:32:11 -0800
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
Subject: Re: [PATCH net-next v8 2/3] vsock: factor out connected socket
 matching
Message-ID: <axsaW/AI7l7o0TU2@devvm29614.prn0.facebook.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
 <20261209145249.143330-3-physicalmtea@gmail.com>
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
In-Reply-To: <20261209145249.143330-3-physicalmtea@gmail.com>

On Wed, Dec 09, 2026 at 02:52:48PM +0000, Jia Jia wrote:
> Extract the connected socket lookup predicate into vsock_connected_match()
> so the virtio RX batching path can reuse the same matching rules.
> 
> Keep the peer address, local port and network namespace checks unchanged.
> 
> Suggested-by: Bobby Eshleman <bobbyeshleman@gmail.com>
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>
> ---
>  include/net/af_vsock.h   | 10 ++++++++++
>  net/vmw_vsock/af_vsock.c |  9 ++-------
>  2 files changed, 12 insertions(+), 7 deletions(-)
> 
> diff --git a/include/net/af_vsock.h b/include/net/af_vsock.h
> index 5549298c1ec6b..e2fe5c0390dae 100644
> --- a/include/net/af_vsock.h
> +++ b/include/net/af_vsock.h
> @@ -330,4 +330,14 @@ static inline bool vsock_net_check_mode(struct net *ns0, struct net *ns1)
>  	 */
>  	return mode0 == VSOCK_NET_MODE_GLOBAL && mode0 == mode1;
>  }
> +
> +static inline bool vsock_connected_match(struct vsock_sock *vsk,
> +					 const struct sockaddr_vm *src,
> +					 const struct sockaddr_vm *dst,
> +					 struct net *net)
> +{
> +	return vsock_addr_equals_addr(src, &vsk->remote_addr) &&
> +	       dst->svm_port == vsk->local_addr.svm_port &&
> +	       vsock_net_check_mode(sock_net(sk_vsock(vsk)), net);
> +}
>  #endif /* __AF_VSOCK_H__ */
> diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> index 44cee74519555..52640f7e15565 100644
> --- a/net/vmw_vsock/af_vsock.c
> +++ b/net/vmw_vsock/af_vsock.c
> @@ -324,13 +324,8 @@ __vsock_find_connected_socket_net(struct sockaddr_vm *src,
>  
>  	list_for_each_entry(vsk, vsock_connected_sockets(src, dst),
>  			    connected_table) {
> -		struct sock *sk = sk_vsock(vsk);
> -
> -		if (vsock_addr_equals_addr(src, &vsk->remote_addr) &&
> -		    dst->svm_port == vsk->local_addr.svm_port &&
> -		    vsock_net_check_mode(sock_net(sk), net)) {
> -			return sk;
> -		}
> +		if (vsock_connected_match(vsk, src, dst, net))
> +			return sk_vsock(vsk);
>  	}
>  
>  	return NULL;
> -- 
> 2.53.0
> 

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
