Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499900;
	b=Wu448tfJVEsNcFH9z5/TRC0nJ/oOrFOuisO5lcMVGk+BP9x5fY+Vh5rvHCEKoWtJ0yuf
	 U2lecgWMmlHsmFC5DH/2aHOXwqJiKb7X379BvWuzXN4yv1UtgMEDO+8Ixq8F9okvqAUGO
	 UjcqXxzdYYqDwRbiEHKJIdlbo42DTekl6p3Pz3jkUnHndu13isJVuNg00lc25maWcGnTe
	 WyDUGyUW8kThkRbQP4SNwWCMMIKocD4CCmpMDc0Yzgu8ZEemLj1JGsI8LptKfV+1EFtG7
	 VZY8rpjJnA8Y8kdqfC+QliODeNUzx4OrwPfLuFScUPdYCef7ERyoOeAoHNQlfbjzVkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499900;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=yjfUWRYItVVeEZrxNnAy52GIn2PtgopHj50/glULCSc=;
	b=OV4kXJvZJn5Sifg9AdQNnBW0xXal81s78yasMvTr4qngMmYdsRXpYKhWaH1c126jCUM2
	 srS4Nh8Nm2tMXBbj5Y8gE9voMeS87AWUfTDIjOYAlNwUr+4jq+Y/vigXcoChx5HGmoXQn
	 jVlXtQDDIRPEYA0rO4ly4yCapJ4O5uEuib6YCSm3bySl/NKc0TT1kpwuPhzvZ2MVUCobx
	 McNKYXMLDisuyyQprFQEB3r5O+EmjN6oBHfXtdp/j3jBw51PSUZ6S7ByC/eggk2xm8MUA
	 WTjuc3t9bzHvt7z4Fz0xG06sJ0Ve9lwL2vw3o1cIXJ/0ZyYVMR6D8agynNDQaZLqTcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IoNg0Xpt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB35606A329
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 09:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB35606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IoNg0Xpt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797499899;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yjfUWRYItVVeEZrxNnAy52GIn2PtgopHj50/glULCSc=;
	b=IoNg0Xpt282hkh0lcrk3BUx7AVgAIOAuBwaiH0B2huzQshKPVMZRp+hdFPT97F79ZhZk6q
	0ekiu6rwY5IdPTmGAprU7iuoPT2YqvHaR8hVWrkHMiyTij6pharmNxH2TxwTzL3AeRVj1F
	rdPVLiEsW5PFBrZiycX/ji3D3onEc/k=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-279-rjid6IVTO62dfCHTNkWepg-1; Thu, 17 Dec 2026 09:31:35 +0000
X-MC-Unique: rjid6IVTO62dfCHTNkWepg-1
X-Mimecast-MFC-AGG-ID: rjid6IVTO62dfCHTNkWepg_1797499894
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-490c1867460so333801f8f.2
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 01:31:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499894; x=1798104694;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yjfUWRYItVVeEZrxNnAy52GIn2PtgopHj50/glULCSc=;
        b=K/GZ2NK3TqXThMN6F120p6a6x0RFAQ8NhPJC/nDLp0/3RlDOs6JP04QtLaULVWHb1s
         WS3Vkqz6V1nd0FsD+JSLafA2tHeZnmlIG94UAjHhKWK4QAQ73dlS+cmKqIg7qx5ykk4w
         HHl089a/5MD75b9aGIazS3Kwkhj7ctLI1sM4YjkEs+HE7A3P2J2gn2zRho7Vm9TL6DeW
         ULpvwdfG0iZqORTcNjBXvDyd7WxS0Uc4BnC5zNVOzIZQ5jaejOqX94o9M/TdZe82TXkl
         TyEkWKtXGQPfBWA2tpnfh3bZb42DeyuziJKfJJ4Vzf0Sc0TNz3VaNb7xXauXIs7LHUSA
         qW1Q==
X-Forwarded-Encrypted: i=1; AL+hErHSv8bMSLx+5RGgK/eriymcpPXN7Ln/39sEHcofxZf+pxGYH8ZLOF2qgTJDHkpx+3i1mWkz7vDHc6EWv7Q6iQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGK1eAUXemu8nTI8IWCXLSm6K2ISWz+aViYTFKDXMHTm5MDmumQ
	M2wSVSFFy7P7JDfkg0RGFItVGNkKsL66lYGpakfXRjbyXCmDGrHyrRfIEM+GzdKmn/L2sqWGmVE
	stSdgR85qvA7GWlm/FG89GFQVcwjl/vnJ4gK58LUUzFyyAt833szc4H8B1XZQQehZwtDMrFa2Zy
	z9
X-Gm-Gg: AZFdTZeC4hCPQvzPKDTd9NCWstIKVOJJLDXK4rXG5KL3Tw+LjIDaRtKI+xWr1Z9h5w/
	UU+h2XlgxIlbRTjL92HJ77QoyUhr0LHfnFeFq+hOpKuPyopN6IVoHxqkcgAf4s8M9U2qyeNoy1y
	HbXeZpBcaR0fiLC4ZrVIhdq7LXFxBSbHZl64wEQx8VinkUmoFLStRL1y6/pB45bmG1WHd0XCZa8
	XRtDnjnh3VjDaz3uMTI394+k8YgUd9Nn2CfTGYC31+SoGqqeGPOaZzHRRLJluNbVffTbI+eeEhO
	jjEru6FpgacmA5VBjN0hn/j+CkilRDaGbrktIATu2TtdPWuCBTe0gqhvvp0ZxlcakEXueLYNU7q
	K9qPCZZ4pJUJScUQ3VtotBOjjfww5U40LQPySIJaK0eBXEy6XjuKlr3HmQGYbqIe0tlGNPhK7Nr
	m1lhvDbS/G7Dah6fg+1Y11GBOKhAsydcdB1OsCM2jc/enQ/qsVkn2U0+I=
X-Received: by 2002:a5d:5f45:0:b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4ec1a8834f6mr2431397f8f.5.1797499894137;
        Thu, 17 Dec 2026 01:31:34 -0800 (PST)
X-Received: by 2002:a5d:5f45:0:b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4ec1a8834f6mr2431376f8f.5.1797499893744;
        Thu, 17 Dec 2026 01:31:33 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm11167866f8f.31.2026.12.17.01.31.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:31:32 -0800 (PST)
Message-ID: <f1ebbb11-0556-4a83-882c-b5890ce097a2@redhat.com>
Date: Thu, 17 Dec 2026 10:31:29 +0100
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
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX
 packets like sendmsg()
To: Willem de Bruijn <willemb@google.com>,
 Haishuang Yan <yanhaishuang@cmss.chinamobile.com>,
 "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?=
 <eperezma@redhat.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>, Jiaming Fan <fan.jiaming@hotmail.com>,
 Yunjian Wang <wangyunjian@huawei.com>, Zhao Gongyi
 <zhaogongyi@bytedance.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
 <willemb.1b75332dc151b@google.com>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <willemb.1b75332dc151b@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: s-OxfWDw832xV7FT_LPjdVVeuKJo6Un9WBSs7kqCrSE_1797499894
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 01:44, Willem de Bruijn wrote:
> Haishuang Yan wrote:
>> With unlimited sndbuf, handle_tx_copy() batches packets as XDP buffers.
>> A packet that vhost_net_build_xdp() rejects with -EINVAL or -EFAULT,
>> e.g. one with a bad virtio-net header, is then retried forever and the
>> TX queue stalls, while on the sendmsg() path tun rejects the same packet
>> and vhost drops it.
>>
>> Drop it in the batch path too. -ENOMEM still falls back to the single
>> packet path.
>>
>> Found by code review. Tested with a bad packet followed by a good one on
>> /dev/vhost-net: the queue stalled before, both packets complete after.
>>
>> Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlayer sockets")
>> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
>> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
>> ---
>> v2:
>> - Drop patch 1, the oversized frame is now rejected in tun [1].
>> - Reword (Michael, Jiaming), add the missing \n (Jiaming), remove the
>>    vhost_tx_batch() call before the drop (Sashiko).
> 
> Michael (mst): opinion on v2?
According to v1 discussion:

https://lore.kernel.org/netdev/20261208044922-mutt-send-email-mst@kernel.org/#t

this looks like net-next material, am I correct?

Also sashiko noted a potential behavior change/regression:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com

which looks avoidable.

/P

  this looks
