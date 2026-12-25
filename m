Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168905;
	b=sDuOrYzAM8pW1CifbCwk3nHh8DCLAZ9x0TyUPqt18tdB/GZH3uHGmOahS8219bQXseC2
	 jSDBc6Qb6h05JWwQmDHSD+eL8uRZxcKikUgzvW9qAATvGeKNIfWZ4ub9XIPa9rKPg95uG
	 eO3eot6s6oRCLGfyO8D3Pej7N7GDP7OVe7RPF2n8hfEUqbMK+S+FtD7p/RKn/uXduNtoJ
	 nfo8Gi8DZ4h1uerN1WMLomAst+VWAfBe126ldj6Wr7zFDmMb2KpoqEVfD9UrXN65qfhPu
	 dafM5PlHUL2g3PVDEbWcMV92QXPSJ+X0kTHt9f0D/f+4fAA79JetlUxMKlSThJCvr1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168905;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=dHzmgmeEDIHkRLStuVpIsg8t0TZVlkc/6pqZgvgJXms=;
	b=YAPovlnjK0bsfdMoqW9cL+t4mj5PcytMFruu5OMI7LM1kWRArFzOdqYtRcYNRV+B0yvF
	 9j3QdVkbK6pbgOvZiomjwsKOeNKo7NtZRR08h2s2vnRi8XigBDJTdaDMUZPv6GWLnOO0F
	 LSrjZTRqgRCv0wdmxwNQU+cxb+ER/W2TJV89AUG3uOnyhbeynf+iFvk0+4wi76U5XuHPB
	 Eh5MPFXsN+ovIolrc1i2ylUhsc3eYz8e0xah02J5KcugVkRXm1TYzB9m0Z8LF3dUhSiNZ
	 HgzeQRFHQ9+QmjXSQ9oWfxMeTlKJZm/HOr4xTvgIuxz6N5G4aeIPEwy4r789X3SMk2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=UMtw0mse;
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9963F606A31A
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 03:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9963F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=UMtw0mse
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=Date:From:To:Subject:Message-ID:MIME-Version:
	Content-Type; bh=dHzmgmeEDIHkRLStuVpIsg8t0TZVlkc/6pqZgvgJXms=;
	b=UMtw0msenFdqyTgTTtk2NzcNPX+s+dgwfPlrenQAXXAVd7Zk2FP0khMoaiN+Jz
	jA9tRMO7qboAvgJF0hfxSTqNyLetak6Al74uSKfLpO4SN2LTkw2waeVD3eQbRIM6
	4EXsQNQBrlnMYtU6N7b1DUqQGlKAOWltNpVow7OM0H9ew=
Received: from test-pc (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PykvCgDnL8Ub4S1rwSyiFw--.52628S2;
	Fri, 25 Dec 2026 11:21:00 +0800 (CST)
Date: Fri, 25 Dec 2026 11:20:59 +0800
From: wangsong <wangsinggg@126.com>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: mst@redhat.com, xuanzhuo@linux.alibaba.com, eperezma@redhat.com,
	andrew%2Bnetdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
	wangsong01@kylinos.cn
Subject: Re: [PATCH] virtio-net: remove redundant ctx array in
 virtnet_find_vqs()
Message-ID: <20261225032059.kvpamybjkw62qhni@test-pc>
References: <20261224123306.848057-1-wangsinggg@126.com>
 <OS3PR01MB10251B7384185B2849EBA61DCE726A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <OS3PR01MB10251B7384185B2849EBA61DCE726A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-CM-TRANSID:PykvCgDnL8Ub4S1rwSyiFw--.52628S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF1xGw17Jr4xJFWrZw4fXwb_yoW8JFWDpa
	ySgw18Ka9rJasrXFykJFy3Zr1akws7Ary3t3yxC3Z0yry5AryY9FyUtw4Y9F95AFnYkFsa
	qr48t343GFs7ur7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2NtxUUUUU=
X-CM-SenderInfo: 5zdqw25lqjwwa6rslhhfrp/xtbBsBylw2st4RxZlwAA3-

Hi Jiaming,

Thanks for the review.

On Thu, Dec 24, 2026 at 04:45:28PM +0000, Jiaming Fan wrote:
>> @@ -6409,7 +6409,7 @@ static int virtnet_find_vqs(struct virtnet_info *vi)
>>  	struct virtqueue **vqs;
>>  	int ret = -ENOMEM;
>>  	int total_vqs;
>> -	bool *ctx;
>> +	bool use_ctx = vi->mergeable_rx_bufs || !vi->big_packets;
>
>The code looks a bit odd;
>
>local variables are ordered from longest to shortest, right?
>

Fixed in v2: the initializer is moved out of the declaration block.

>> @@ -6447,7 +6440,7 @@ static int virtnet_find_vqs(struct virtnet_info *vi)
>>  		sprintf(vi->sq[i].name, "output.%u", i);
>>  		vqs_info[rxq2vq(i)].name = vi->rq[i].name;
>>  		vqs_info[txq2vq(i)].name = vi->sq[i].name;
>> -		if (ctx)
>> +		if (use_ctx)
>>  			vqs_info[rxq2vq(i)].ctx = true;
>can we modify it like this ?
>
>vqs_info[rxq2vq(i)].ctx = vi->mergeable_rx_bufs || !vi->big_packets;
>
>This doesn't even require local var :)
>
>Reviewed-by: Jiaming <fan.jiaming@hotmail.com>
>>  	}

I did remove the if and assign directly, but kept the local bool:
inlining the condition would exceed 80 columns and re-evaluate it on
each loop iteration. I also kept the name "ctx" rather than "use_ctx"
to keep the diff minimal and consistent with the .ctx member of struct
virtqueue_info.

Thanks,
wangsong

