Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812421;
	b=xytXT9r5PZlm3eLwtReu+GyQt9pl4f5itzZhHc8sAv/IVoEhn7fJh8AudtKXFCLLLrSi
	 5Sf5SkCgkUs1dPLX4gD27eHyzAoXsXWvoT/mxXRcnvilJ9memrcVSv0dbN97f/SO2XuKg
	 l1Ip5z4MtRIZMIHZEtNwZ3wTtKJYdNFvAK+hbejzPc76W/t/NancS9MtQOwdapBfE6ZcI
	 vILitUiBsMqEQnIg4trk86zSiL8G5LvW1XBGYA2ug2AykCa1xEIuSY/kzeYFpN9ylg6R1
	 PTO2qGa29UaFDt/FRS1J79F1wUfRM5IejAh/VWxku+R0krvFGSFBQFsy5us4vluXr5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812421;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RWyCzRsIU+Z9ieR+E8NBMZ8D2CMqI9Uoiv3LEerdk4g=;
	b=CxrqAKMPbklzmM4CSIpc80CLPKb1H4V+BQ+w2BKkZrOifOFWmmHLFWjhN3NjkTBxacJv
	 IQKkDxj9Lrr9J00TCLILXEEdS9rtfY3PPkCc327+9hLLzKmj12FJDy27VXK6JW30WjwCn
	 y2FETQnqjUWcKRDd5keSOv7kr5ViN25KMU7EUBHut1YYiMFpePt3HQc6wNtWlRZJi1NfW
	 cyxuMNcY/fybbPcEetXGbwqjITGwKgWEYXimaxWvcN4UO7Kv7eWudLjN1Fb0PEoH//mOW
	 G1QSpX0Ryyl9FHoSMxsG5iu/WzfhatI3QwjWUpgEbENlNhPbZ/aAY6/b/GCQQF8Y1AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=lmcXIjZ3;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FAAA606A691;
	Mon, 21 Dec 2026 00:20:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FAAA606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=lmcXIjZ3
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xfR8L-002V6K-44; Mon, 21 Dec 2026 01:20:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=RWyCzRsIU+Z9ieR+E8NBMZ8D2CMqI9Uoiv3LEerdk4g=; b=lmcXIjZ3AxuJigWlW+2zSYhp8I
	ntO3QiF/NWmAIYKt4571gqWcBJad3I/wSitGFGiApw1Dfi4SJ2mPwdgOWICH1WUFTq0Hgp8/Be3kS
	ciW/vHzYg9fiV2rFWHcdTJwPDLfcNwfw0ePbxwD8KI9Qgzf1IzzNCSOrVpfJJyZyewpqLndDQMOL5
	doY+D3c9ri9pxGKEB8SmlUJ0kh4mtQ4AW63X7oOHOdnrRND5wzSMOd+wu6KYn/k29gE7VbmI1c/dL
	uisLG+U5G2teLOKfzxlh1cYaIrn7HOnbdjQrs6ZNXM0KIEhUGsqnXokzre4XTQh6XBHkZvPFLCFRg
	ba7NVH4A==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xfR8A-00076d-8Z; Mon, 21 Dec 2026 01:19:58 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xfR7u-003hBe-RV;
	Mon, 21 Dec 2026 01:19:42 +0100
Message-ID: <8876b2ff-29c8-4d92-aa84-50b3cbed3b3e@rbox.co>
Date: Mon, 21 Dec 2026 01:19:41 +0100
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net-next v9 5/7] vsock/virtio: support guest device
 network namespace
To: Bobby Eshleman <bobbyeshleman@meta.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin"
 <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?=
 <eperezma@redhat.com>, Shuah Khan <shuah@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, Donald Hunter
 <donald.hunter@gmail.com>, Eric Dumazet <edumazet@kernel.org>,
 George Zhang <georgezhang@vmware.com>, Andy King <acking@vmware.com>,
 Dmitry Torokhov <dtor@vmware.com>, Willem de Bruijn <willemb@google.com>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, sargun@sargun.me,
 jlinbox@meta.com, Bobby Eshleman <bobbyeshleman@gmail.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <20261214-vsock-guest-ns-v9-5-6b4dce2b822a@meta.com>
Content-Language: pl-PL, en-GB
In-Reply-To: <20261214-vsock-guest-ns-v9-5-6b4dce2b822a@meta.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 04:20, Bobby Eshleman wrote:

> @@ -1736,8 +1752,6 @@ virtio_transport_recv_listen(struct sock *sk, struct sk_buff *skb,
>  
>  	lock_sock_nested(child, SINGLE_DEPTH_NESTING);
>  
> -	child->sk_state = TCP_ESTABLISHED;
> -
>  	vchild = vsock_sk(child);
>  	vsock_addr_init(&vchild->local_addr, le64_to_cpu(hdr->dst_cid),
>  			le32_to_cpu(hdr->dst_port));
> @@ -1758,7 +1772,14 @@ virtio_transport_recv_listen(struct sock *sk, struct sk_buff *skb,
>  	if (virtio_transport_space_update(child, skb))
>  		child->sk_write_space(child);
>  
> -	vsock_insert_connected(vchild);
> +	if (!vsock_maybe_set_connected(vchild)) {
> +		release_sock(child);
> +		/* Only reached for g2h, whose send_pkt() ignores the netns. */
> +		virtio_transport_reset_no_sock(t, skb, sock_net(sk));
> +		sock_put(child);
> +		return -ENETUNREACH;
> +	}
> +

This pretty much duplicates the error handling of 'if (ret ||
vchild->transport != &t->transport)' above (outside of this diff). Maybe
it's worth merging those somehow?
