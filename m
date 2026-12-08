Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768810;
	b=YH5r5gdKyNjp2deW9Uvn5/dTZ0GqE/i8nDX7MgJhPPqmhSx4TpwVtV9Ok4NVtHaOCIZe
	 vs65UvEpveeOgyN3kXvvAR37p+A3MHvYslk3WDhbfKCuu5LoTnwU8W0R93ZCvPyJMyl0F
	 Ld7FU6LtmG8c09hHU4gP3Q6guGkxvFZvQicXV5gO45waeWf44USOfvBm9UcTbMNbpb26H
	 Io74GFuVq9/CvQd+vdH3we6gyDhgT7GJeACNzmb/2b7voH8JPxGKwjnc36KWL34q3efoS
	 MPqqvYfz7b3deq4JuEL1+F2HLqArM5u88/SCc6yIk/hx12PrW7l7ZSKMmZnbViDhwLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rxI0BCQWNt7whpDmlhKpo06yx5nSKTESVRlSmvfXmyM=;
	b=bhIJw9UbNWUsEp9bLkeqLvvaLYjYk/1AzvmQNdTGlHXZv6TEAaoH5HT97bnIK+NvTDjI
	 fD7nkOYT030ZyyfVqQlhb3wI3Bw4/9nSMpy3gq2vOG2kDzT9vbLHRIAP7vbB96Ak7xiA6
	 ebCyBxfLvBMjaD7GNETW+Ds9BQIj9NQBmImjWdMx4ejenixjdQN1Qw1pSR1fTdowlGyio
	 1RsPW34duwMkyeF0atSMKjX2FJXoiT7+zO4r69T3/k3mhF8IK5tQRD8imTtXRFZKh/rVA
	 NEMiSlIa7IEEpjyT5TDSz6qFh+snHlXzYopHv+lmxX1N4MH6kHqveMpgs6XHk/2CegQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i9UhYWrK;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E1F606A32F
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 22:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71E1F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i9UhYWrK
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386c336eab8so1509495eec.0
        for <virtualization@lists.linux.dev>; Tue, 08 Dec 2026 14:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796768809; x=1797373609; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rxI0BCQWNt7whpDmlhKpo06yx5nSKTESVRlSmvfXmyM=;
        b=i9UhYWrK4VmiXX5ZXpz/B8NN0MWsAwCDKurMUrJC5aX4rt62X7XSdQqEN4lm6nHBId
         AGHH3jLydi0Ya2dUT3tM2ymmzCWpaqlXrakiXJzT7Re4lRlW3iFADXWeO6flr3N5ybsl
         6ZGC+5a1niejHDlk8dF0sCQrqPBw6T64lxJO3R/s3iEQvGT6Zw1Fn+nCXSAUXqeccd2B
         93UAW+sh8bg1fsGvfDcWZlYq/ENW8sDJh/UevrUnZXohkjLA32nvPVfZnVaZ3d4Gn78n
         cIklAJVp0xfEBal8mpucgUrl7Gqneo5XAbFyOmZSohzMyCrpIllHjT4hlBrHmxdNufJN
         DQiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768809; x=1797373609;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxI0BCQWNt7whpDmlhKpo06yx5nSKTESVRlSmvfXmyM=;
        b=u9OZ8u01SSi4rKtlzU3ggkRxSBgvFkvrGb/qR76NiK/v0vvSYd6oNZc5hupfrAjse9
         WFW+TzcczoL6krcuNZxi48M7xHw7F0sM0YRBxSL13nv2WPHoMVD992w6jJGdblrrVZ+Z
         DVEOsx1UOMhBzLS1ZJyv8l0gJvRmCu2gg/CA4m4oebi3fnWwk2YwjUWgnAoCOZzVmFna
         qrXauEjV9iZJRDjiKVJZPHmVBb4nZclpcbTmloi8hnUnYuMb20zIMEzTtZOafa1pJsda
         onCGdvCOfLf86WwXyr0D2CGtpWlyHovbv49C5tRt9XMkTIOT1RJtP90jqs0ieRaGvorS
         ydpw==
X-Forwarded-Encrypted: i=1; AL+hErEUpFgBYFrjfSWJLt/wAxTSTH5pC0kWd+/VTM2RiXRaep1z1iZHU9bXanJDC4Xz6FpOn/S+OlzhXH9vHnxQUQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG70QtQjXZvaEA+wg0RSKR2rvp+1FAZz8RcFnkyVvQK2/cYOPRr
	EAPDTfO18izbn5/+42LlY6qGUdtseZDV/VS/pif9st3ZFaq0Ap0qIE4syhlSSbHFKoCD7ZT8uS7
	I5SCvEtY=
X-Gm-Gg: AZFdTZcs9d2QDMlj8HK/2WQEYnhlqtekRy8uK8DsXmn4j+6wRr0KHD+0Y2inPUzj2gw
	PlFpyi1Tvsvn5NcBsSBUlpqi2xx1CEbD+oSxyzQgOslv9LbcfWaEIsM9XEfNWMokxoXCQm7i5+V
	f0Ahvtg3zjECosbuWBtVFsXQd11v8wfE9R0mqgiaMDFIfUdGCgpwyUO6OGACmz+PaMW2hKVqOtZ
	CWe2Tf9+RcUDTpprY35Us/R+kF2X8E7Sde4Zg5CMHAf2yBzdB0MFsrD5bsPZ/CJra1PRBumC0IJ
	JvoqRi0XP2ZKTCclDhqrSED6pxk9ZWqw++m7eEB0F6HIvK470KQZbF0TDR4euB2Ruw62e5x7NOV
	y4E8LpNwVpTZwwTxhCnPj8Id9qOjhqfIAoDnDn5Yl32ot/dAq3CsiExYSakVlc6wuZIcqzQ2q8i
	WjGtYsE9nzLAfJIzVgm9bNFmg7UQraamePtgOUV/bXEEgMYjy6ES9OtakCh1UYpy6i1yI8DHwVu
	TM/8kLoPHNVdN7eDPEZMUWw137fPbR2xkV68RT/5EsXi/LbqL1WhKBtDeuw+fjX1jHF86A7mWHU
	GAu71YUApvHoXZAYnlzKiZCqVHn3TgJV01bpPxvb+mZ0/bK+tfKLUSQVf+1TXNQfq+IZ8gz6RDc
	DZn8mHyT7pw8Wc224tLi//OocdtbgIyIg8ylh14zXgIDGzcbS4+zH8YbpIz7mkVhdRqCy
X-Received: by 2002:a05:7300:b214:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389bc3aa883mr1088749eec.13.1796768809104;
        Tue, 08 Dec 2026 14:26:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm1127636eec.27.2026.12.08.14.26.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:26:48 -0800 (PST)
Message-ID: <9991bdf4-dbd9-4b5d-bf5a-f2a548019141@kernel.dk>
Date: Tue, 8 Dec 2026 15:26:48 -0700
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
Subject: Re: [PATCH 2/3] vhost/vsock: honor IOCB_NOWAIT for IOTLB message
 reads
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev,
 "Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
References: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
 <20261207-nowait-vhost-v1-2-229d49a6e670@kernel.dk>
 <sashiko-outbox-257515@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-257515@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does setting FMODE_NOWAIT unconditionally here expose the blocking
> vhost_vsock_chr_write_iter() path to IOCB_NOWAIT callers?

Same issue as in patch 1, and same fix will apply there.

-- 
Jens Axboe
