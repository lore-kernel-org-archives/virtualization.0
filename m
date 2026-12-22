Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929349;
	b=kq9VwOfmDho4DaBzsjyeabj8/znQzch1mMKM2DFITMleZ/fWJPI4MH9nh2bIWXkEDZjv
	 Tu6hao6MLKaZmN0OsC8BMLDKtQ2N527LVZfG+Wjh3Ucj/mGCVogvO3MimbcGIJ0KuHEUj
	 q80ekr2RpWt/wX+03lk2zWQuK2p3kAB9BXSayqkItODyphdKMbZNxHvpdcppC6tlMeU2w
	 4NTKX5l4oHBghif1aXQlo43WnBTRjIbRT1kh5xYBCtMMrb4cJNkjvg2PR2IXL2whB+otM
	 lex9ij4NvNsWZAyNft5LfrnWanvDsuwdDMR3y7ydyZUNbE3+Vyqb5Pxt4XnAd1+g7lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KpUCnwfTIh4trpUbvRbparGHHQvkbfqUHZeTHsySCek=;
	b=iJSTfS7BgV5geuaIOBrJnW0pnQNwwVsc1optwhODQuPVnSrxcAJlBjIyPs7+RmQX4lbT
	 RcFR9OwKkALSRuVRF7SZParwyUWfD7G8g1vxVyPpL6xWv/OPxJ/Gw68l3/D6rklxseWfs
	 cU542sqJZ+JGQQL/DnyFEgrXkCTwQW6oA3XWyVFM1TBr07Isb+odXjjv5wqoiIvuNzou1
	 Zet+9sJMm+SC2b5KkMjntX18ayF+OiZzO1keLnfMfD/S1FciEGgH06c8gTS3S4BRuznpE
	 kskCR/yOrFLsnfcrZEx+wjsqonLoNjv9HMjRziANGvQgKebpwBYTv0ZrmOf/lxYlMUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LGeI45Rp;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1899606A333
	for <virtualization@lists.linux.dev>; Tue, 22 Dec 2026 08:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1899606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LGeI45Rp
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f402a5e13bso3809695ad.0
        for <virtualization@lists.linux.dev>; Tue, 22 Dec 2026 00:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929348; x=1798534148; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KpUCnwfTIh4trpUbvRbparGHHQvkbfqUHZeTHsySCek=;
        b=LGeI45RpegyTmXxpuuup4z6BOvLuE/jZU0D017aG+oZYPKo+pPb7qMbwpEEKhHtNyv
         PfuwEdHGq6WAQ8wBXfvuVWeQN3ntZj4bW+vBQMUoWB6Aqwl6mrTyE/MRO2/2uQKlATZ+
         WOTBx90SM6f38/DGAawhZ9UVkk2YKcWiUHnL++tp9f8TUBOeBVmRu7x1taMpQOi4Z69T
         LoVQS+92t8ii/ya9CED2IKxqLVwQji9fg5uMBLc2Y6gCjPN3NLjGTeVqVzUpWg3fxg+R
         RRAQFcyIyi8LfIvaH5t4033kNcg3+CBDe3zZfV2iDo+8rvocaJDSL32uXmy2MG73aDmI
         lN9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929348; x=1798534148;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KpUCnwfTIh4trpUbvRbparGHHQvkbfqUHZeTHsySCek=;
        b=xVoYVJRfv2uSh28KdAp4Gr5fjVQ9BfWZqISOvxRG0Tm62jXDxZeYj98RWt6HXVBqMg
         sebF9eqV7wPtePxhlblJoI92Mbfwp7IhYOs6EUUsdBwDnIM0LiMcenQh1Gu6kCp13lqj
         hCw7uhCRqRDQX74565MMB+DME7Ru8Qrkandxomz+QIbmTLFueMd+A1keycLzuknM0OxH
         Cdp4XIW8BdMja9h+9x61pWb06jklc3R3PvGc2T2stipFXo93I602cxKYhtwwOlix1ZvK
         mBet5Yv/M+/yyO3RJaxDIn/SS6j7bOX9eB9h2w8NiaMAy7aPPm5kj7NI3BQYD2MUO4BC
         dHTA==
X-Forwarded-Encrypted: i=1; AL+hErHSm7PxxSJt2pBt+HwExCsyBzTtSqWLVx/k2IXZWqYV2xuTwP92YIBN/m2R00mHH+o1O3zBL3SaE3syI0HHTw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGvCrhhIEPlQsK/uNw8ApL3dIEWkJxx+HP+tl9bRUi9qD4e7zbe
	OhkB5VWWRZqmpNmSelN2U6jYR1RAlgXL9q9uOVLTSWIn9ooJ8C8oneSm
X-Gm-Gg: AZFdTZfMUNHeCwbuWqL9uxbOcXx1IpCX/yAMcCYRDtIuR7PRxq2PrKyWomM/ZYnxAqN
	8NRz/FlDnlltA08uk4lR8BEizSKaG/d4Z7YcDbP9db9Y0ZcfqB4MX6fLyADw/oPKGAxKIRGYYDM
	SYAImHL6jS6Sp4+aOBK/NkqPVLEcbrwyUQKh9TEPE6xeI76RcBHrp0zLd/ntJWOF2Txt8idScEv
	zBmFBuyYdpTueBuJsxxbRMkwBH/Zzcz45xlK8thw87n1TNMtx/6P+Jr7BbVVCOCGsqEU/LqhpnD
	UhNeHzF+VtpRAIvg6QrmQR/Z7z6/epY1BK8yJGr1ierzThzn2rXYEzoupIlXvCmZFOSJXEv/PQF
	1/lEueUx1lLJKQ9GuKc+urj1tNY5HynHnYJZsVCb2JydXWE4z0fpj0b20F6RLD6AlOrqjEzBvvc
	+AENBhEVjjAxZhLmC62ld+EFWW26xLfyFKZCMtODSQZojXvzkhPQ5wpsZE3E80vP3Ni8V1pcchg
	lEkRO3f9uwMKMrMe2DJfeVEcThTvgrjD6o4MBqf8S/tIURCwyIwJJODtQjidSMwwRzVudy9HSCv
	64bBEWgbDE3hnG3iNm++PDmEgjiIImyMQDyXNiAbBrPdGAAY40eetfOweqWwYODkXHrSd1PT1Yx
	2v8WRElRvLuwT3m4Se6lJjaUjMMKsZ6IhW1JwvpWiy5jL0Uu6yKi0IQ7PIrb3dL+PXcg=
X-Received: by 2002:a17:903:40d1:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f771d4aa44mr12166795ad.7.1797929348182;
        Tue, 22 Dec 2026 00:49:08 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm33367725ad.56.2026.12.22.00.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:49:07 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Eugenio =?utf-8?q?P=C3=A9rez?= <eperezma@redhat.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 Jiaming Fan <fan.jiaming@hotmail.com>,
 Janis Edvarts Lacis <janislacis06@gmail.com>
Subject: Re: [PATCH v2] vhost/net: drop the second grace period from
 vhost_net_release()
In-Reply-To: <20261221-feat-vhost-net-release-gp-v2-1-b0a6a33e4d3e@linux.dev>
References: <20261221-feat-vhost-net-release-gp-v2-1-b0a6a33e4d3e@linux.dev>
Date: Tue, 22 Dec 2026 16:49:03 +0800
Message-ID: <179792934347.1994702.709020907616466899@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Qiliang,

On Mon, Dec 21, 2026 at 09:10:10PM -0500, Qiliang Yuan wrote:
> V1 -> V2:
> - Say that vhost-net sets use_worker, which is what makes
>   vhost_dev_cleanup() wait for a grace period (Yaohan Li)
> - Note in vhost_workers_free() that vhost-net relies on its grace
>   period (Jiaming Fan)
> - Drop the Fixes tag, as this is an optimization, and cite
>   803b45f83129 in the message instead (Janis Edvarts Lacis)

Thanks for updating the commit message to document the use_worker
dependency, adding the cross-reference comment in vhost_workers_free(),
and sharing your experimental_zcopytx=1 + KASAN verification results
earlier on v1.  The v2 changes look clear and complete to me (I have not
independently re-tested v2).

Best regards,
Yaohan Li
