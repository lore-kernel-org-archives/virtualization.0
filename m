Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281368;
	b=RUEe/IdztBvflhnem8yBw2+7IEqXTNFkO2n33ut6/HEMvzVVLFqCwusm0EcjdeuNqF9f
	 dKYU9BWEETA1khrkO/IzPrrCQ5rzs5xCCeLsFznEF1BmglMVv3SGMlGNfS7APInugC9jl
	 Kxpd3of5bECsm7W5Bx7ByBXDWyQt7Vdq1jAaI8XH0+RFnTHJSn9TdMUjChbl6x50Do2hi
	 R7rps0xt64wa6c0AFtXCfsAULhvLAlrAMr1n0XStsl0u1jhQCKUJQNaizHZ194NMzLOtf
	 A8O4OnveMV+A5c9Xq2V9hu7RXgjvL/IigiO3ps0D3yogRrvUfmK7ZiHCIL0C5r7sw/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281368;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=BR4NviEqW7Tcym8ltSQK5hr/7EJAh/jWfweaWWfDmho=;
	b=p7NooR3R34Z23/0S0wMzRpCXbC4SssWILH/E3TEcPvSMHSCmCypCIWUmzlURGBjHd2kW
	 fztc9BDehCziUHi/x/5cMyXLMTYVMqIvS4Q+px4nXVoLkuSre6l2gHPH2cfQGA1YBw7pW
	 2S8HkiCUZ06BlKv3Bx9wv5jANp7DXTVUbmFrGVdTd1V0lXd8hjL5pufeaHViKHkBr1+3p
	 PeWO+pE1UmyLhKsQcAP8nW21sWY5YI8voWA7krIZ0CIhtEpy8VZfIdNJ7j827JA75rsWv
	 V9gTlMqe8JWiVvxTcRyY0kPWj0R6iSPcrI0UccsWfHSW8G7L/pyhFfilhnsFmacOdtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eQS1ZauN;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67999606A32C
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 07:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67999606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eQS1ZauN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796281367;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BR4NviEqW7Tcym8ltSQK5hr/7EJAh/jWfweaWWfDmho=;
	b=eQS1ZauNP+8XKdLH0ZktE0rtQ4fgfSE1zXla/2gGOzN1Q+5Kk3rgEB/cH15WonTqJXmmvg
	p1S+J3j7ZNpVs1vh0gzcCNqz4OZBnq9HOjoIYMozQPV2SFO2CLkD98mzMV4br6gLMLn1sn
	q1DIfRFxIXaxqEFyzMVFtquKRr1fB6E=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-264-nYhB6TYWMraMXhRwKq2ybQ-1; Thu, 3 Dec 2026 07:02:45 +0000
X-MC-Unique: nYhB6TYWMraMXhRwKq2ybQ-1
X-Mimecast-MFC-AGG-ID: nYhB6TYWMraMXhRwKq2ybQ_1796281364
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a3705ea6ccso7498116f8f.2
        for <virtualization@lists.linux.dev>; Wed, 02 Dec 2026 23:02:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281363; x=1796886163;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BR4NviEqW7Tcym8ltSQK5hr/7EJAh/jWfweaWWfDmho=;
        b=wMiakr8cufPgz5JRW7iluP0JAplonNvzMEB7AWyhefCRvsG5ETOP+kLhl/wp7naa5h
         vTc85IlHeBLd5s5lYdRbZLYjZPe+LxM1XbIKA0eQpuZbTREd2cOF0kjsojIdc4D9iep6
         lAqy32M8QUB2V9xkhNqfxMaUaQhZdckDe8BhZ0xSPv7KXILQSk2XaeXfclUL/IckCvaf
         WfETIBRkcFQZPusLGmu3VEDYf7E7tqTRa+yr1qMt9ipditdlfMnczaMgGYAZU8y2hj21
         yLM3me32HnefdV09+G2o8yrNxQ6dkd0G061s1APqPqayJgTfNaGO4ydQkIzDAU9euCvv
         QeKw==
X-Forwarded-Encrypted: i=1; AL+hErHDwYfuU2SDJYRme3HAtm2wBcg8cAyQETpAuS8W5nBU58wrPRxN7z1B0faAEJmTYwp5OrUhanKw5r1KpLrxqg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Y88XAsMISS007dxxGOeGuAsSjosq/PIQ/MAlvCRZAsZGJq4bt
	SpkWXu/RdaaVJ9n/IGnJ+UVS2Lgomffv5X3wkxFmhUxGejcDq6fuM+UFOpHA5Jqryt2s/l7lhoq
	eW4fR7CB0+NTMF9PEA4KyRK+gNNB2Nl+h1ZAWgtDCwRtVcg8xQw0XEtPpwt6bWnyd8Fxj
X-Gm-Gg: AZFdTZcsw6IiZRd2w1xezgLTft+cm2FyWMBwXSCA48vJeLuqwG39Sdw39e94CiF3lnK
	wdQ5StaSoVDdur4/EnMIF5g5heSJTRXrineg0QoEdZebXzFE35M4xcuQbXUfQ3JPoCzxkmpWend
	d4lyyGD4XJJgfecGQGExTY1i+XMdL7a49kM9G6IyiuGhWNtoqsH3trNvkAOMr/d9gYUwCziFYRt
	v3RXrKM3EW9umsa7xEtjh2gBZYluRGRBpQVqXdrBapa4Z2sjkkq8buyBLpnBp5tuYwR9+1STFqK
	6ppGVmzDlQIruCvDtmsOoogEf44PJ7stau18IrIXvGzZBBRuixgLIJm1ikpburgxDrYbyoU4jIB
	cHXhy91bgOZwwy8HERRMMe/6IH9zV5ClV92eRvgQ7bA==
X-Received: by 2002:a5d:6691:0:b0:4a6:c3f:9d0e with SMTP id ffacd0b85a97d-4abb3d2c0bemr62125513f8f.44.1796281363042;
        Wed, 02 Dec 2026 23:02:43 -0800 (PST)
X-Received: by 2002:a5d:6691:0:b0:4a6:c3f:9d0e with SMTP id ffacd0b85a97d-4abb3d2c0bemr62125448f8f.44.1796281362445;
        Wed, 02 Dec 2026 23:02:42 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm80587434f8f.49.2026.12.02.23.02.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:02:41 -0800 (PST)
Date: Thu, 3 Dec 2026 02:02:37 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: netdev-bot+sinfo@kernel.org,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>, netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
	virtualization@lists.linux.dev, linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH RFC net v10 0/6] more virtio-net csum hardening
Message-ID: <20261203020144-mutt-send-email-mst@kernel.org>
References: <20261203.rfcv10.52108.0.zakinko@snowrabbit.org>
 <179626315509.3305.6607913790638974560@kernel.org>
 <20261203.rfcv10-reply-bot.zakinko@snowrabbit.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261203.rfcv10-reply-bot.zakinko@snowrabbit.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: mShUCYOWuKjSyVajU61Mdl_-yhJmoG58B3vVNjwDyds_1796281364
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 03, 2026 at 11:39:59AM +0900, Showta Ishizaki wrote:
> Thanks. This is Michael's series; I'm carrying it, and the issue it
> hardens is not theoretical and was not found by an LLM -- it was first
> reported by Paulos Yibelo, with further variants from the people
> credited in patch 4.
> 
> I triggered it at runtime. Injecting, through a tap with a
> virtio_net_hdr, a frame whose csum_start/csum_offset point away from the
> real transport checksum, a kprobe on __dev_queue_xmit showed the skb
> reaching transmit still CHECKSUM_PARTIAL with csum_start inside the
> payload; the stack then completes the checksum at that offset, past the
> protocol processing that already read those bytes. With the series the
> metadata is validated at ingress and such a frame is resolved or
> dropped.
> 
> For patch 5, Chris Arges triggered a wrong outer UDP checksum with
> non-zero Ethernet padding and I reproduced it for a v4 and a v6 outer;
> the v10 I posted folds in his fix.

Just to put things into perspective, we are talking about
users who already can inject packets with bad checksums.

> I can put these symptoms in the cover letter or the commit messages on
> the next repost if that would help.
> 
> Showta
