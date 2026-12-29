Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566784;
	b=h9Sx3B5r2CA4Vu7Ppvv/+FS9pY6O5eKbUrX+wxAwqixuCZYQk6JTnLLQyFVfsZlwnHBT
	 Kg3aZfSONEKcyL1KdBpwrqIK95P0mUwhpZSY41L1bNuNc7TzZS8McK+WpuWKHZmsYBLyJ
	 JJfZ5Nz1wcHqZlNeACxorgKZjzpW1zSFVd8IHUWk4B5XRskiiQIP25K5a7XmAKvFGa33W
	 HvCTewWy20wEEM4sDKMzQIB40JllPlFp5z7T36uppXBTr5JRHKXe27EpcAIJ3uI3kV/VJ
	 FFh2jzAI0pInrjf0qYDM4dnDjfc4GqSFTiUkk5uARV4J8kAP50NQnGJ8UWqTKhUEZ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oXibXULgIhI+zbTQeLWxerGJNucB3KAfH/b9cwfe9Is=;
	b=OPpKw8UrYz5kdphKgkwPI3j01/1dHfRqO/mJws6IpstLlk0KUZEgu7aWTtfN7FTvKNh6
	 PlI3tzZ4iP0In3Cz4CRekxE5UC2gBuSz0tAYV/h1XEd9sm3EckpU69zA/rIcwgdkyndZ2
	 zFNBZ8hkJVx6iQd/v10Ye0BfmKv+h6Us2+UmVp9mxnBr45lADD580KDlbkiA25024769o
	 6j1RBZybkJIBE1gVAAXTt2G/1twRdgxChAzGg6v6ltLdClUOGFgGQ1qXAHApeUpZGeYhy
	 A95w0Itb764iPcKbA3tub0A5TfeNIWVRP7yPHMZ5lbdsn9g6oPDUbkCKv2652vklG2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqH3zcpl;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF21606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 17:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF21606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqH3zcpl
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so43932245e9.3
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 09:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566783; x=1799171583; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXibXULgIhI+zbTQeLWxerGJNucB3KAfH/b9cwfe9Is=;
        b=WqH3zcplEx3tT5ECgNswjzuCJTP4b1EWYA0BIAuwKD2zl3l6cg4+uSSvEh6ZMEVqpZ
         Srfw31vWPOS6YQR1U8DEGlfjEqfS/PhRGv6MUQCT7cFvRbi7qkFtfJDy3ciu5AWAkL6D
         DYQffGrcIBLWaQVJpo4Hvziip9NQ1HbM2yqOkN4sPfGh7o9q0RopduVyDp6fl2CUdRMe
         5dsLkwT3OsEJ+qQ0IC2+i4NNzfx6Y5I1wRbESzvMwkIt48r+zZAQ7hzhlad+f81iMx+X
         RMoqWEioC0lcVhKCPT0xr4LrLVTByO2ral2enHbplpMW23HrGmNlQqdrY0Sh48gJEIAP
         MJbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566783; x=1799171583;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXibXULgIhI+zbTQeLWxerGJNucB3KAfH/b9cwfe9Is=;
        b=c27gTEAxYNDa81yor5/BrjwwQewoJJF02kXZUtMIF6IXh/sAVRdUFMs7QsoRLLT4aS
         W+S34qaOZmkZp/08ixd6e8Vjjj8VXtg++zKhUT34V0/26alYHxW+dtRsmepzNCe7IfAn
         ZEDS9uTzemrS+uvaSLIgY2f/veAFilj+ghOW6U6LP37EqgOIBKGRDWYrzN1Up+p7c5HZ
         Z3WWXBx+WG+K62PXGp8mr7mURfcXXM/W2PBh5DuIVWyjXxuaWeBH57sN+uQHPDH2UeHe
         TBToxa9m3tOYlykqq8D54yDrHJzrFKlPvpnL8jQl4odaVOc2Tu/pjU2MWhf/fgC0aQR9
         MRaQ==
X-Forwarded-Encrypted: i=1; AL+hErFvXVQ347BeXY3xDiwfgfu/uqOsSuhY8PGvndD98RWTkqONAfnGqIvxcmsskNiOALQouksOdlwY6iIrrdVVSg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGDKF+CSLjKYaUe5inSV9StqZ3vHv/RetVCinuZmA1dT72NZBGe
	/omhWQCZPsjBcZ+sAOiBPHwrHD/w25Zfh2uO6d/dVeE1xpVTunrIcTzI
X-Gm-Gg: AZFdTZcJeujwW1i3Qg53qi8joM6/iB4UDAFjMLbSULPk+0IjUIiKae6xfrST9FT+hcF
	GtGxh/V92lu0yT61dbQwLzZLrkWAwZ8ck75X9lXfXTy+xcTPTLSU9vIixh4jGcJzk6yVVIp/uXA
	i2d5XiZ2eRDGF1arK0oj65JTALHaUiGIy/L2TNls2Q+VANqbLBvzpxlrbULUeBITrq/aiPjTyVZ
	ts8CLovMtO3zfmGF0TERNFWIPMDyiVF6hoZLpR4daIk0YCC3Bzkmm0y+fJ/nvFB4BT4vQPq7utS
	mH6ShXeIOLlhClSbFBfCUGJ99PfOvHjwCQEARn39UmAl4nmdSA52V/SNukGDKq2Zs53SYpNTkw9
	83aJJqc2i5ji8Dy0BhbHCCCHfTKSMlCJRIUbdcYR4CLqBw7lE6Pzjofna0Z2ZXmndQAgBEAheJG
	1MQrxkSW9W3pcaiOmqsm6RXNwZI6+7NbfmhE9fy9lGlvIWqLGmZtE1OOk+RS2Ctc5ueQprY652O
	xZtyUh66/TrNvIQ9S1LqwkPBZOE1K1K6TNMDdhTLf6+9jhOUA2oYQ4YKgYWHayG9yMX4NhAwY+5
	MydcdOKSQ2a7f+TLsnoA6WMrdv6Kntl4rszs9IgWvR6jYXEe/0LDkWQ5isSZ
X-Received: by 2002:a05:600c:3b9d:b0:4bd:ca55:7184 with SMTP id 5b1f17b1804b1-4bdcf85be56mr379597965e9.3.1798566782634;
        Tue, 29 Dec 2026 09:53:02 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm814855445e9.4.2026.12.29.09.53.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:53:02 -0800 (PST)
Message-ID: <f6a42e8e-4085-425d-8b8b-6ac28298209f@gmail.com>
Date: Tue, 29 Dec 2026 20:53:00 +0300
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
Subject: Re: [PATCH net] virtio_net: fix out-of-bounds send queue index for
 XDP
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stanislav Fomichev
 <sdf@fomichev.me>, Dust Li <dust.li@linux.alibaba.com>,
 netdev@vger.kernel.org, virtualization@lists.linux.dev, bpf@vger.kernel.org
References: <20261228145343.299794-1-omermetekaya0@gmail.com>
 <OS3PR01MB10251D7D663873D960E2E1D87E722A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <OS3PR01MB10251D7D663873D960E2E1D87E722A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/28/26 20:36, Jiaming Fan wrote:
>> When there are not enough queues for XDP, xdp_queue_pairs is 0 and XDP
>> has to share the regular send queues. virtnet_xdp_get_sq() instead
>> checks curr_queue_pairs > nr_cpu_ids, which can also be true in that
>> case. It then picks sq[curr_queue_pairs + cpu], past the end of the
>> array, and does so without the tx lock.
>>
>> Test xdp_queue_pairs, which says whether dedicated queues exist.
> 
> What if RSS is negotiated but MQ is not?
> 
> virtnet_set_queues() returns 0 without updating curr_queue_pairs. But virtnet_xdp_set() still sets xdp_queue_pairs. 
> 
> So XDP may pick a regular TX queue and skip the lock, race with start_xmit(), right ?
> 
> In an RSS-only, driver may incorrectly record the number of XDP queues. this might be a separate, pre-existing bug
> 

Right. I can reproduce this with mq=off,rss=on: the regular tx queue
stalls even without my patch, and v1 oopses with maxcpus=1. v2 adds a
patch that keeps xdp_queue_pairs at 0 when queues cannot be added.

Thanks for the review.

v2:
https://lore.kernel.org/all/20261229175058.577998-2-omermetekaya0@gmail.com/
>> Found by Sashiko. Reproduced in QEMU with 8 queue
>> pairs, 2 CPUs and XDP_TX: KASAN reports slab-out-of-bounds in
>> __free_old_xmit() without this patch. With it, XDP_TX works and KASAN
>> is quiet.
>>
>> Fixes: 97c2c69e1926 ("virtio-net: support XDP when not more queues")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>>  drivers/net/virtio_net.c | 6 +++---
>>  1 file changed, 3 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
>> index 2b58b7e4f059..ac87a87574ef 100644
>> --- a/drivers/net/virtio_net.c
>> +++ b/drivers/net/virtio_net.c
>> @@ -1589,7 +1589,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
>>  	return 0;
>>  }
>>  
>> -/* when vi->curr_queue_pairs > nr_cpu_ids, the txq/sq is only used for xdp tx on
>> +/* when vi->xdp_queue_pairs is not zero, the txq/sq is only used for xdp tx on
>>   * the current cpu, so it does not need to be locked.
>>   *
>>   * Here we use marco instead of inline functions because we have to deal with
>> @@ -1603,7 +1603,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
>>  	typeof(vi) v = (vi);                                            \
>>  	unsigned int qp;                                                \
>>  									\
>> -	if (v->curr_queue_pairs > nr_cpu_ids) {                         \
>> +	if (v->xdp_queue_pairs) {                                       \
>>  		qp = v->curr_queue_pairs - v->xdp_queue_pairs;          \
>>  		qp += cpu;                                              \
>>  		txq = netdev_get_tx_queue(v->dev, qp);                  \
>> @@ -1621,7 +1621,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
>>  	typeof(vi) v = (vi);                                            \
>>  									\
>>  	txq = netdev_get_tx_queue(v->dev, (q) - v->sq);                 \
>> -	if (v->curr_queue_pairs > nr_cpu_ids)                           \
>> +	if (v->xdp_queue_pairs)                                         \
>>  		__netif_tx_release(txq);                                \
>>  	else                                                            \
>>  		__netif_tx_unlock(txq);                                 \
>> -- 
>> 2.43.0
>>
>>

