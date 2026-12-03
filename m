Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265602;
	b=0Cu1EnAwX4pDmr1CuYLyGHpi25GOg1T2Br83W938R9ePIY++HSyK9F6ggqeIUdiRIBVS
	 0op1HgacbwQa6g7U86z+A8oDUmMldQnzs8l4Rif6joLE1zQ8h39I8UsGKD6vCuNFu8sI0
	 f4zFJ93WiwYe0TPbEF+rf4q8mItJ930T4CL4KcUJ9K0132xbFP6xKF0IrgCceC73Scj1b
	 TjS47mBMa34fHYYtM4Tl4aAdBwZHqDo2NLz4164LMg4Zh7b7uD+BqEWXrosMyNgND5o2y
	 zw0eAFJds+tXRmhJU+Pr1XIdFnxlKi9i7vez+Z69NtPt8MO6McdPQy+jK/+x14CBttQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265602;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Date;
	bh=rSPMpyEjF9Owrag1cNVQpqHPluJlUpY2fyiXMmR4X5U=;
	b=g4Uo/XK2lema1biGJwh3IoNq9Hxvu9gwsVReE68VKUGPxJ1aPYtjfJtEpJbG0B/EeylQ
	 wNHsB7Ris2pxDfFCa05Z0zWW/+/F0U4VOJ22JS2qbZUx7ix0Aw6oTcYBfJyRcGEKyRZEw
	 +i2itnaV/wHaJplDTE99Yqxegb7/wqn+SYXSqnc/+ymNgkCBTYcdAOIoYOrVmRGhvzzsC
	 9Et+UeBvRYGzFWKTnMasqlFKk9gHH2FTuHXyhwFFKhTq/gAoRcRnYeSefr2eiNAbMTkQn
	 SSHIw9xzELZYxr3swG4p4Ah+ViXWaaZ/4x5MupZUsMjQx1W/yPQp0yGsJ2Tt5McX0oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C02C606A32C
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 02:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C02C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id A6F9FC92FC; Thu,  3 Dec 2026 11:39:59 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: netdev-bot+sinfo@kernel.org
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
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	Björn Töpel <bjorn@kernel.org>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v10 0/6] more virtio-net csum hardening
In-Reply-To: <179626315509.3305.6607913790638974560@kernel.org>
References: <20261203.rfcv10.52108.0.zakinko@snowrabbit.org>
	<179626315509.3305.6607913790638974560@kernel.org>
Message-ID: <20261203.rfcv10-reply-bot.zakinko@snowrabbit.org>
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
Content-Transfer-Encoding: 8bit
Date: Thu,  3 Dec 2026 11:39:59 +0900 (JST)

Thanks. This is Michael's series; I'm carrying it, and the issue it
hardens is not theoretical and was not found by an LLM -- it was first
reported by Paulos Yibelo, with further variants from the people
credited in patch 4.

I triggered it at runtime. Injecting, through a tap with a
virtio_net_hdr, a frame whose csum_start/csum_offset point away from the
real transport checksum, a kprobe on __dev_queue_xmit showed the skb
reaching transmit still CHECKSUM_PARTIAL with csum_start inside the
payload; the stack then completes the checksum at that offset, past the
protocol processing that already read those bytes. With the series the
metadata is validated at ingress and such a frame is resolved or
dropped.

For patch 5, Chris Arges triggered a wrong outer UDP checksum with
non-zero Ethernet padding and I reproduced it for a v4 and a v6 outer;
the v10 I posted folds in his fix.

I can put these symptoms in the cover letter or the commit messages on
the next repost if that would help.

Showta
