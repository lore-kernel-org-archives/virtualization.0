Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492986;
	b=4TBA+oP6+/CtqiU5pZ6ZywFtzk4HcwKWx4PXO+5UbZ6WzKY+tj0ztsiPCsQb5dvHnXbo
	 4kmUZ9Sg36IvAr2N3Yf0XZJJsnfdHeno6Id0X/zEio21THtyti/eFm2vtYs9a5XGLLj81
	 7xkr81HlEwOENg/pNWmEmksloorDq+wuVhkOU9p8ZBwJFTpJSdzRkEOypNZk0zdVUCgYn
	 coZxGGeGSqV08o3beTE227umxhEulOlD3XCS1lTF4ubMmyCi1fjAYpYC501SBkN8pqBco
	 tmnAIc8ew7vKcERAJ3PkboagXPo8O/6zjnkGrjjczak8nhVP4HTNCMMP184Ea9Eqgqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UE55c0UoR9DmuOOr9EcmHA/kZVuD/fd2vh3J7uuVAGQ=;
	b=zFcPBVxqX4laiZVu4I0An9c1ES9sXjCjX1L0LoecfZ2z0SzVYD0M8o2Fr867iAGKhQDK
	 lXqY7p4G25L00AGOGCRJDTmfvc4GS2+DXj5QfnHkyxFIR9a0DblcY2VRh+KQKynx41IOd
	 NJUvTyysISfsCd17UCdVOhcQjyyqdazqzpNTV3DC1Sna+VccxYXuY88/5neSntri34oAJ
	 MIqkm3tpMdofkCXstZiuQjcdChsOt0JpeqjBNn3m7p2MURu7U3G84a0q27hf0rZqXTTb7
	 shkUqD53/RvGzZ90M8i+nbJVbTd1CNVYWTQQgEVySSpWJSukfnLQ1XlsvMIMVPE7lag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aqv3wfJc;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD69606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 21:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BD69606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aqv3wfJc
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f16f23042fso484439f8f.0
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 13:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492984; x=1799097784; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UE55c0UoR9DmuOOr9EcmHA/kZVuD/fd2vh3J7uuVAGQ=;
        b=Aqv3wfJcveYkg6lRRnAlEXpn6q5uQcbX6fqE1GBRoundhlUb+UnO36WSyhmVBjS3e7
         G5l73ZazAAa5xGheJ02/fP8hTkmQcezSYT23Y7Xg0uQck/yZX0pyLXC2L4a8affQWBaN
         T26hZsaIQI9vK48GRsgaQ21oI2bfp6Idh/GMtrlgPE2Q/dh3lVhrHE4L+eyh3sr60k4N
         RUHIRY0PQSg7QgBGhpYY3kmyP+lJiNNwWI3BdFbuUHp+tAuqpgb/D+lZ8M6a9gGs3GO1
         KHAiivpNvtUchKUvvJoHBg3PfiMYRS1DlE9BWzo0N3L3lBbSHIt3Yc8HyflcyEh/PfSA
         7tCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492984; x=1799097784;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UE55c0UoR9DmuOOr9EcmHA/kZVuD/fd2vh3J7uuVAGQ=;
        b=S8vQaOheRlNPjphnbBpjnXq0GNo4xVYzoacCI+zAxLD8qJZcydMzLBfOfvwinGJm4g
         mtjiF/py6kuZjr+xsrw+wzt9DwkGoMPu5sDMYa6l4ZyafL2PtRYAauGurhfRvw5o5j1u
         fLswPxXKpnyxMuUUYFe7Banhw/xhu2dp5BwBIXDsCPRZ7bzxqMqcyk+dYxx/gjzrdW5l
         /Q3DMNCDlJdX6HBiHiv6p43ZVQANZusoABp8oASjQ0ChIFkrr4SVSDIKI/V3ECPOpqzW
         Xgi1AfDqjvedqiCRmuhlbnhiyiiI2WqJIRE7SRjtWCZpZ3q9zvnhEYxB3HJTJbD04O/Z
         3fcw==
X-Forwarded-Encrypted: i=1; AL+hErGmBCunvJx2eISLx+uHpXk8jIx0ht4mTryUzWpI1WPOd/UfxA8MN7zDgZ34aOaqOFd0jOinNYCmndEmLLYDSQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGZ9XMBe0yRYa/2xujUqgGDEO3d/PD9Fyjxn9VvxeF1cNMyZJhy
	oNJMvBFnYVLq5I9ADvviTjKT6ieK6QDTWXhI0+TghRbnna/Xg/qyQhNM
X-Gm-Gg: AZFdTZcUM575i1oS/lDbWoN6uA/P4xk+tUX/DLWjREvJ6Qv5jP8UEBhH9clpeBd/Yug
	WPY10M3qHBlUrCJoEMJlmK4E4ICORS7zkj/v0RkxOpw0ihIMMKY76MqBhnpc3W0BQBMySxgtLeJ
	clfduC4s1iAcLoTDme6H8JHPTUsNlWtXQp8ZEPq3mmk7mbQt3CKtfe4Jzsvs+h9sKiZttrYhDGx
	hW1PcBE58wEEc5geKfb7/+mICKT6J1gzzKSXZsC0Ut+G5uFaLTJyzX++CjyR01hRPLOxOH+ZKAQ
	kEQ1MGvzxS1yiJo3E9C2QyXUcC8VQJmw8Tbi+a+0P4l/zQvf6WIurXmW5YMDH7DfNzjxx5LrkoJ
	b+tcOjWF7VMrVJnfx8j0/4lg22lQ3GzSFV/EY2UuNna0jJoYTF6vfbDn/MGt0pu4cu0mjvGNr1x
	0cu6JAamT/VjimmLgRBcmR1BKMXyQx8w/1bpdsWN3GjkkVoKDzz/98fDb2a57SBcKxcaVxpXOzp
	fVArkE5PXINGVkKWNPsq5je5nBqPVt1Jtk+6WkO+9UJy1ddy0tiOMSnkHIodnPFn6DooGodWGVU
	ma4CJiTGqsIP9pMWLJEfQS9gzzuDDuAxCaajTKZ3Pbhl1hkH8axJtxlp4kqWVAhDQUlzvh0C3nO
	9Ytyo3Pc=
X-Received: by 2002:a05:6000:652:b0:4ef:f2ca:97a0 with SMTP id ffacd0b85a97d-4f00e1d50f6mr30579621f8f.41.1798492983969;
        Mon, 28 Dec 2026 13:23:03 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm38856755f8f.52.2026.12.28.13.23.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 13:23:02 -0800 (PST)
Message-ID: <433a123c-5a60-4dbd-af2f-112eb67a1ff2@gmail.com>
Date: Tue, 29 Dec 2026 00:22:59 +0300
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
To: Mohsin Bashir <mohsin.bashr@gmail.com>,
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
 <f31b0f37-46b9-496d-8c39-a825172dd28e@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <f31b0f37-46b9-496d-8c39-a825172dd28e@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/28/26 23:14, Mohsin Bashir wrote:
> 
> 
> On 12/28/26 6:08 AM, Ömer Mete Kaya wrote:
>> receive_small_xdp() passes the full buffer length as frame_sz, but
>> data_hard_start is VIRTNET_RX_PAD + hdr_len bytes into that buffer. The
>> frame is reported larger than it is, so bpf_xdp_adjust_tail() can grow
>> the packet into the skb_shared_info area and build_skb() then panics in
>> skb_over_panic().
>>
>> Subtract the offset from frame_sz.
>>
>> Found by Sashiko. Reproduced in QEMU with a program
>> that grows the tail: the guest panics without this patch and passes
>> traffic with it.
>>
>> Fixes: 9ce6146ec7b5 ("virtio_net: Add XDP frame size in two code paths")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>>   drivers/net/virtio_net.c | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
>> index 5eef2c315963..2b58b7e4f059 100644
>> --- a/drivers/net/virtio_net.c
>> +++ b/drivers/net/virtio_net.c
>> @@ -1915,7 +1915,8 @@ static struct sk_buff *receive_small_xdp(struct
>> net_device *dev,
>>           page = xdp_page;
>>       }
>>   -    xdp_init_buff(&xdp, buflen, &rq->xdp_rxq);
>> +    xdp_init_buff(&xdp, buflen - VIRTNET_RX_PAD - vi->hdr_len,
>> +              &rq->xdp_rxq);
>>       xdp_prepare_buff(&xdp, buf + VIRTNET_RX_PAD + vi->hdr_len,
>>                xdp_headroom, len, true);
>>   
> The bug looks real and the change should fix the issue.
> 
> I was wondering if instead of subtracting the offset from buflen, can we
> update hard_start in xdp_prepare_buff() just like we are doing in the
> merge path virtnet_build_xdp_buff_mrg()?
> Basically, xdp_prepare_buff(&xdp, buf, header_offset + vi->hdr_len, ...)

Makes sense, thanks for suggestion.

Cheers,
Mete

