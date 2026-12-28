Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488895;
	b=y7w8tnlwSZ2qrNjyhcNSI+KkT0R2Ymj/Z10+foZfLel1/Qn1ofsTrKbs8bIPZyWvqhyv
	 LG8AkyvZSSTCIb/BAB1tzYcLtznCUzpn1dxPJCEdNBxivuWX7esRo4nNuWul7fAnPfc0R
	 Z71SJjIZXi/b5J3dJGS2bles17S3baW9xk06l4zKSVio9r7EADxnXjkDcRbHaKkwUeHR+
	 hsD8w/B2tCfSlUFexHKQpEutmnwCWjQpq7Kmj0nd/ftr9zKJSW0o+hGspC+bBTHJ5LsEu
	 Icc42lYiIgbOjkPPUafTViklMx5kD3vioZAivr0P/Qs+ZslfclGPaUDofLjao5oM7AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hh//1qsP2Tx641QyFI9TXwOFZkbgSsKoKOI4Ub74dHE=;
	b=KGTIj2pVD570Bl9gWZHP0Mjt642XGQ3HyhKeWtsV3HNgff4Sxq/PSruKlPhaNFQ5kdRK
	 eFPpfWXPkfhxc5g5GyBiWU/lB6DHkpev0yKP6TUCv9UfDgj/wtD4x3xAQZW68ZYa+bfAs
	 kwUd4hP/xScJK0IDYK0gYlB9X5zZzwgPE4gByv9Ud4B3fjhWhewCr0pLBYaswEhrzdewP
	 sUhnXgXjvjRrvCvg/fHyCubKFy1GtH/3AVp9BuhNKqh4oie0zmc0fe+Gb0IamsoOYJvCZ
	 ywaC1HOgHPhlZNLsLk95rGSqwwK85bdLi/caL6/wtWlHkZ7QoNY+7i5/Zjcc9jU5rVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xax1r1if;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9CC606A335
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 20:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9CC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xax1r1if
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab8092b33so8721464eec.1
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 12:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798488894; x=1799093694; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hh//1qsP2Tx641QyFI9TXwOFZkbgSsKoKOI4Ub74dHE=;
        b=Xax1r1if/sZOrIaoPI/RNXO0fm36X4iZE4oXBwpXGDmOqhcvMmhoAY2sccoVt+Tsai
         HSyixDzS8mbFniwNPolIoO9VgndQBWuI1plNMEQ3/BrK7kgsGIms77vxMcNIAVzNTqqm
         cSnwSEvwjgb3cIzYSDgs3r/0x2TZ4o3ItUP0la3LK3gw9YB7zooJ6fHPyCDbm4eJYNG6
         ZmlBcLcBD+EUP+dKch0HXPdZ7IcUE3QUBBk76a2qDZMpQMOxNLEzhXpk/GwNe/PGpj3o
         zuy7aN1c9XquS4uL1euKByB0QL6fVjy/zpi43g2wKim0bDV6ol+/QAGauj0hfVgx+LNm
         87/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798488894; x=1799093694;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hh//1qsP2Tx641QyFI9TXwOFZkbgSsKoKOI4Ub74dHE=;
        b=IoTUumGjM3RiBa4k45IpRkY2j2o60/+JopIsxtznD93GpgFm5HukXwGmTsya8EJSyD
         Q/+PtlyMUojVHYtuQoQe7BaOTnYX6pCPB2m+EqPM8MduMUdykfszi8/Ll0WiyN/0HNVp
         efEKi9NrZaF/KoAbyPaFiHWjLvvqCv+O/uDET7XaDGVDLJwJYWGCeF/lyH2d5vVQaR0V
         3pC7NXgGPL+uPigwjOjqzDTIyVELlJ+RuIdEjU48d9pUUzpCz8Omnv9gIGYsJ9vjWaKP
         eJEAjsJ2BOE4bm41k/5x8ThSO4gY0tDFEWD1++2o5KpqSbGbEpb9lJubiWnTRN7bLCso
         EerQ==
X-Forwarded-Encrypted: i=1; AL+hErEMdzpZieCa0kOVDwaD8IqiaEco9j+QVkSvwjHOOhri3K6LN67efb1+IZbcvZKFebnie2sfZFfe4VoR+fQ7/w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHvoPGvVwGGZInanlDDn+1QTFLVFgQpqbXOxEtoykQyUxJL6UUa
	Di7MX7CLtHA9MjsqVZbbKD/FgpR/On9A0uze3m7n8PcBf3bk0uGp2UHN
X-Gm-Gg: AZFdTZf/VRMGL2Au5IylHi019fw82UtpBskKj3NoId8uJLEiQYeCiQvG3t/uaRy0qWX
	kvNkNNncmx76PVSNuzBozJ7QN4eBUUxDAWSwQMcetSceZyu2HoN2C5qaizCNpLaT76wXSsLzJ8f
	4PM+9483s/dtEB2z6B6jHMEmBq3NqCY1yooC+aMe/dA9DAspEz9l0jSFbmQpRmQhiuEPTGGd/zE
	Alyr0uM+jKt2CU1hpMF/OC3XlCYqkdiGXHbYkGdrt08j5nnzMLEyCumGcshXZrSQnlyrJd0w6QH
	1jMGonXWdJ2bK3LLJsNdiPUY4mak0cVgy+WnIS4BlZx2G03ecShtq064rEBme8U0UuNaVGC9Aua
	LM3Q7eDKmSr92ta87iO25D9FXZZgCEr0vomFjaYRO4WPyHigYCwQV/ucS9PhBUuhHHtFwK23LWt
	CQ6itwu65W2sZwHkDx4FLYh2pr6QSwVqBG1g+mOAKM1NU/H/jgVy7IJ9qLtN6PmVFe4zSQHS5ia
	85EWM4iQez8ho4nxjDKx0AYcGVwKvGcbxZnn85OOuMQ/yfxZR8lnsGVu3aSsMSUdfVaag9TOGDW
	A/NUG5syp9vD8okjLapc/T+ZxuACVNZv694uAAPJYRdiJc/I6ZiH7FrVnRyh0jfvgLIGr0InD7G
	zXaWdCX/8V1xN
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr30645751eec.4.1798488894085;
        Mon, 28 Dec 2026 12:14:54 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21c1::11d5? ([2620:10d:c090:400::4:3632])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm66011424eec.0.2026.12.28.12.14.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 12:14:53 -0800 (PST)
Message-ID: <f31b0f37-46b9-496d-8c39-a825172dd28e@gmail.com>
Date: Mon, 28 Dec 2026 12:14:52 -0800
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
Subject: Re: [PATCH net] virtio_net: fix XDP frame_sz in small buffer mode
To: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, bpf@vger.kernel.org
References: <20261228141159.295215-1-omermetekaya0@gmail.com>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261228141159.295215-1-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/28/26 6:08 AM, Ömer Mete Kaya wrote:
> receive_small_xdp() passes the full buffer length as frame_sz, but
> data_hard_start is VIRTNET_RX_PAD + hdr_len bytes into that buffer. The
> frame is reported larger than it is, so bpf_xdp_adjust_tail() can grow
> the packet into the skb_shared_info area and build_skb() then panics in
> skb_over_panic().
> 
> Subtract the offset from frame_sz.
> 
> Found by Sashiko. Reproduced in QEMU with a program
> that grows the tail: the guest panics without this patch and passes
> traffic with it.
> 
> Fixes: 9ce6146ec7b5 ("virtio_net: Add XDP frame size in two code paths")
> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
> ---
>   drivers/net/virtio_net.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c315963..2b58b7e4f059 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -1915,7 +1915,8 @@ static struct sk_buff *receive_small_xdp(struct net_device *dev,
>   		page = xdp_page;
>   	}
>   
> -	xdp_init_buff(&xdp, buflen, &rq->xdp_rxq);
> +	xdp_init_buff(&xdp, buflen - VIRTNET_RX_PAD - vi->hdr_len,
> +		      &rq->xdp_rxq);
>   	xdp_prepare_buff(&xdp, buf + VIRTNET_RX_PAD + vi->hdr_len,
>   			 xdp_headroom, len, true);
>   
The bug looks real and the change should fix the issue.

I was wondering if instead of subtracting the offset from buflen, can we 
update hard_start in xdp_prepare_buff() just like we are doing in the 
merge path virtnet_build_xdp_buff_mrg()?
Basically, xdp_prepare_buff(&xdp, buf, header_offset + vi->hdr_len, ...)

