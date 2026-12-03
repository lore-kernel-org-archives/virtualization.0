Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261956;
	b=rdAyRJh+XKAjpXZOEUZnzFCXxVC4Id8a2Sam1w7rmzu9rawb5uiycuRDd4f6Kob3lwhd
	 KQb+7MpknMtiVqLvPbbpOw5cLwjKnA8qW9tnRa0HMFGx2P62j0ZYvDw/0jPI1/2yiz4nm
	 gmpRZnR7MmpQSHNX1jPTl3V4FZbs2GgfDZ+veAtkZjUgPEScdWDBETUxHON7dGska92/K
	 obKu5oIw4oJqzkzjsT/Llsr3y1y9eXxSeilNCLxod4pQ+o1Ny0i9/1espo87UNKKxLzj3
	 HXu0G/J47LMl0GTGYsmU+zesSJmVRFCIHf6qGnsHLpYBzZio2WGG8dDupXKe3Q64aPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261956;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Date;
	bh=7uiTLiZrKx8b7dXoxCABwr62tNZOaAZnIpbqwRhPOEs=;
	b=07Oi3GRzTv7RjVqYlGs28rPd9heaTMbpznj66Zl2JIgUlF/5mzceQujjfvw2kHSuitMN
	 t2xeZsKG/m/82FzJwINQOiaxVJc311QAZBmLDdCskqp0ecb1H9uY8+TgLC2wSZC8ALIuc
	 lrP9xufCLZogpF66fCPH0liBBH8OaDPzcEzPMEU3zigVC8AVkpEpH0+uVyx4MnWJzqHJS
	 JSI/hTBzHP42LUUidBC6gfdjIdrM+uddbt/sKOH8/d1HJ13lCDOVRdnKFsBvIGG1RRCyT
	 DOw5GIcxvfuggcdMBNzwxGJ0WtaB8s8E9Ah7p3tLqgcDXPVuXQum7fzWTvFEefa7wxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 123B0606A322
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 01:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 123B0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id AC1E0C92FC; Thu,  3 Dec 2026 10:39:13 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Chris Arges <carges@cloudflare.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Eugenio Pérez <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	Björn Töpel <bjorn@kernel.org>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v9 5/6] net: virtio: compute the outer checksum of non-GSO tunnel packets
In-Reply-To: <axB_NPcujvScN_OI@20HS2G4>
References: <20261202.rfcv9.41657.5.zakinko@snowrabbit.org>
	<axB_NPcujvScN_OI@20HS2G4>
Message-ID: <20261203.rfcv9-reply5.zakinko@snowrabbit.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Date: Thu,  3 Dec 2026 10:39:13 +0900 (JST)

On 2026-12-02 15:06:38 -0600, Chris Arges wrote:
> After doing some testing, I found that non-zero Ethernet padding causes
> full-checksum fallback to product incorrect outer UDP checksums. I was able
> to fix my tests with this change:

Thanks -- you're right. I reproduced it: with non-zero Ethernet padding and
the inner checksum completed in software, the outer checksum comes out wrong
on v9, v4 and v6, and your change fixes it. I'll take it as it stands in v10.

Showta
