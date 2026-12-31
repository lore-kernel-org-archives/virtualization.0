Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739202;
	b=myvTDzG+yY4HdiJ+Y9SVAswdanoDllduRiohg+Coka7hYLaWkJB61xJWmXZbqOtsgEs9
	 Blby7ib/+VakYWCgwj13aELitkykCQIb7gH5HdBNUXbuSI0nbHBrrqmEopAV9qAGNpcJv
	 NtkCKHBiTdiE+6z9Qbwpn/t6pR+fauqq0h8VpE1yQp0R178dgn21c4JJhP8Nx1NiU1oN4
	 CRFBYKgvof7fQV623eIYd2YuwbgXBbYOiK2ldMHNEk8D+YR84h38Swzup9a5z6LU9uqOe
	 JU1RyyAnJ8MN9KxDIIJ2uiJSX7xScGfSLla5/YILyVlB/yhsVRhHorVGCryNRMspgBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EMPjvkxmPNg5nUXebjQQ/pOVltu43f1VY0MISjBujvw=;
	b=DcP2dZ9uB0sQ5AaHp34Cdq46U+6WDtvOkSolh3AmDMQFEiM1esoAifnuVwa354f5EHTT
	 4btlbania3qHDSaKt+bsuokd2oUoEq8q+mid8XWRm7/KpsZhwX3553GsWtXgddtk5/AAn
	 nEPIbdCJreGPqgM3Gmmefa/9RFb04BZIifbUphIZSDjuPFFmDI+gL+sU1t/41/yM8ewT8
	 rkAnVKKgYWMmjl222FdKKaIzXJ10b/+A+VYSDBuNMiH0YdbCGMtVBODwle6nbbfJ5KK0N
	 8HfbEMDqeVRM1488kf4MXGVfwv4NBOC2wFuOg6TxbKDV1U4iTvNr3ag6Zo3GLlwVxnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZtribSOY;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2360A606A696
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 17:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2360A606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZtribSOY
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so67756775e9.2
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 09:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739200; x=1799344000; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EMPjvkxmPNg5nUXebjQQ/pOVltu43f1VY0MISjBujvw=;
        b=ZtribSOYo0+LQZuCeO2KLThp6PuyAXVaZAl2DMa041kRtkHZw/sxazj2DFfrMy1W2k
         Cfl4dvBlU74SuM+kMveXkhWSSX/JYkRC2yXW47PUmTNalphofZyT87WAncdPxJnEvF7Z
         WvxO4/5uVr0YbgGfQ7Faa00ydz5Gm9K7eQ+V2EX0+lwOsWK0pPbXSj7UesrRKh/vk4+h
         T48P0M93OSUjxpLXAhKtUKx4YM8LgiYjVmflWpOz49lvyLK3TvgRg8J5KTBIIIxcHvlI
         UsexyD4o94yOejQBm2/X7qxD26WG5W0x42ps9MaEDPXaZK+Psc0LUzQiK6IWiw2nKrZF
         U3HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739200; x=1799344000;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EMPjvkxmPNg5nUXebjQQ/pOVltu43f1VY0MISjBujvw=;
        b=tJlyvquC5IEREjGSGX6TWzDw2TE0qEBAdtuf+z45XAfRR7iSwhU2nw1xfQI2mLbVxN
         gm6k94ogdRAkNI3TTuTX4aNBayoYNrR+oMaH7xP8HpRNgbiNdiM6YGzEqnuP4cfCrrO8
         Iw18zqKy1zHhyyY7ys7RUl65f8WUtSoZLKRi2BGF+JqA2V/SO1WGk/31NzczCO519KEQ
         J7nKICX270YeBZxiujBIjF0iCxVWLzxRsjMzrMh0Q3t6MwIjKFSTJhtoFeQNPKDLfskJ
         hkVN1Q6u58MxkLPZ14WqKq1LN4iO/CkHmVEZze2bJRQPIBwQHzwpkJX/W6iSFVJ7nF0G
         y/Xw==
X-Forwarded-Encrypted: i=1; AL+hErFxTZ2ZuLDGDbnyxiy/Y/uAOtq8W+zm/Ya6my+mHSOVK6hfeYvXwo/EoxcFPGFKZix3AvYrJbx/nYJD4vQTPg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF4puLRY2vbRZ3DZXbGY1mZrXY2UEREQu5DaDCuO8Y81V0N8S7y
	RDaAAYtTfsVADP+QCwUfg5zrpjHRuThgmjw5GZISPfnclCkHvLMUAzFh
X-Gm-Gg: AZFdTZcpshVOiukByOUncJfHZ4dOnV3zv/nZ8+I16iD3kRbxC0LyMO4PfKfb8vflEd3
	nJr6IfC84zw6Z99tf9z2NUx7TeLKq6cB6Gi9pCz1f+cuT5OITYMrnmff02Y5FwzSd/g6bTRUHdL
	OLDLPxX6UlVr4eQ7SKbRS8DQNqG+vQpZSLDlYiyF5z6tDZ6qMwennrt8Ffyp2LhJEbRXykumc9R
	6VRiWyK/2lhd1hKWDLtyBoZqWDuS8na1OdhzCBmxH2kuDvqSy5yOabQkjvOceyaWemmj6n9P3UX
	5V5DRK19yzFrNLMgUmaRjQ3y0A9ze3iSVRu+jsBGnc0Pz1o1uNgE9A06tDs8s37YpLlGV4JUkvK
	0FW3teudqb8jHnEVwUCNCFdB02RZiZPikzKdU8YhAS1BrP0iLgc54Y2EylOZxFDthP2c8IGX3Pw
	aM7wgznH+fyszMC9J6QH4WVCw4BwoP0cRz8J1rRhcH0KbD0agxvm9LsJXUDkf4/ND0X1oqXaHw3
	2DqpJ1/kWKxDACz/WM5XBnufGPw2eFs/aHIHtUk+Kz3SIBtAri/6/Ior92zkP1B8NdMUXu25cTL
	kVRWS0gfdciR3zKYt/qfzUc1iGa8zvLb4/61/NS9oBIsCJVIt7BDMf9HhxqCMpZkwzAg0+DWVE7
	FTKPdPA==
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bdcf8d6685mr494757745e9.23.1798739200338;
        Thu, 31 Dec 2026 09:46:40 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm73469932f8f.21.2026.12.31.09.46.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:46:40 -0800 (PST)
Message-ID: <c7506ae2-85fd-48a0-beb6-528065850fc3@gmail.com>
Date: Thu, 31 Dec 2026 20:46:37 +0300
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
Subject: Re: [PATCH net v2 1/2] virtio_net: do not count XDP queues without
 VIRTIO_NET_F_MQ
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
 <sdf@fomichev.me>, Andrew Melnychenko <andrew@daynix.com>,
 netdev@vger.kernel.org, virtualization@lists.linux.dev, bpf@vger.kernel.org,
 Dust Li <dust.li@linux.alibaba.com>
References: <20261229175058.577998-1-omermetekaya0@gmail.com>
 <20261229175058.577998-2-omermetekaya0@gmail.com>
 <OS3PR01MB1025123589AF82B6503B4D6E9E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <OS3PR01MB1025123589AF82B6503B4D6E9E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/31/26 18:30, Jiaming Fan wrote:
>> A device can offer VIRTIO_NET_F_RSS and several queue pairs without
>> VIRTIO_NET_F_MQ. virtnet_set_queues() then returns 0 without changing
>> curr_queue_pairs, but virtnet_xdp_set() still sets xdp_queue_pairs.
>>
>> is_xdp_raw_buffer_queue() then takes regular send queues for XDP queues.
>> They are not cleaned from the RX NAPI and stall: attaching XDP and sending
>> regular traffic triggers the netdev watchdog on queue 0. The next patch
>> selects the XDP send queue by xdp_queue_pairs and would then also skip the
>> tx lock or index sq[] out of bounds.
>>
>> Share the regular queues if the number of queues cannot be changed.
>>
>> Pointed out by Jiaming Fan and Sashiko in review. 
> 
> hmmm... What I mean is, that virtnet_set_queues() finds there is no MQ, does nothing, but returns 0.
> 
> Maybe this is the root cause, right ?
> 
Right, the root cause is in virtnet_set_queues(), I can reproduce
the ethtool -L problem too: it returns 0, but only 2 queue pairs are used.
> Why don't we fix it there?
> 
> And even v2 applied, on a mq=off,rss=on, ethtool -L has the same problem
> 
> eg.
> - ethtool -L eth0 combined 8 // succeeds
> - ethtool -l eth0 // combined is still 2
> 

will send v3, thanks.

>> Reproduced in QEMU with
>> mq=off,rss=on, 8 queue pairs and 2 CPUs under XDP_TX, XDP_REDIRECT and
>> regular TX load: the watchdog fires without this patch and stays quiet
>> with it.
>>
>> Fixes: c7114b1249fa ("drivers/net/virtio_net: Added basic RSS support.")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>> New in v2.
>>
>>  drivers/net/virtio_net.c |   10 +++++++---
>>  1 file changed, 7 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
>> index 5eef2c3159..8c805c1f3f 100644
>> --- a/drivers/net/virtio_net.c
>> +++ b/drivers/net/virtio_net.c
>> @@ -6110,7 +6110,7 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>>  	unsigned int max_sz = PAGE_SIZE - room - ETH_HLEN;
>>  	struct virtnet_info *vi = netdev_priv(dev);
>>  	struct bpf_prog *old_prog;
>> -	u16 xdp_qp = 0, curr_qp;
>> +	u16 xdp_qp = 0, curr_qp, max_qp;
>>  	int i, err;
>>  
>>  	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS)
>> @@ -6140,10 +6140,14 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>>  	if (prog)
>>  		xdp_qp = nr_cpu_ids;
>>  
>> +	/* virtnet_set_queues() cannot add queues without VIRTIO_NET_F_MQ */
>> +	max_qp = virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ) ?
>> +		 vi->max_queue_pairs : curr_qp;
>> +
>>  	/* XDP requires extra queues for XDP_TX */
>> -	if (curr_qp + xdp_qp > vi->max_queue_pairs) {
>> +	if (curr_qp + xdp_qp > max_qp) {
>>  		netdev_warn_once(dev, "XDP request %i queues but max is %i. XDP_TX and XDP_REDIRECT will operate in a slower locked tx mode.\n",
>> -				 curr_qp + xdp_qp, vi->max_queue_pairs);
>> +				 curr_qp + xdp_qp, max_qp);
>>  		xdp_qp = 0;
>>  	}
>>  
>> -- 
>> 2.43.0
>>

