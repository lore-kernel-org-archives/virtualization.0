Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810966;
	b=sMPyD+eB3KM1Aoih+0fHqhbICRnBVXRT6g/9oMgpOwpHg7Xl/lfDHqMkRQkBA/udOwVd
	 9qZbdr7qBb6iJskOqYqSyaUNvPd1NJXj31L9LYilpH34XIK+4YPcbu+PTQNYzGHu5VF83
	 tyXqM8Rd/m1Syu7ooCKzaoey65mw2GMwfjWc9YvhbFW4zpCzguOyjDXUXX/1tgBYcoWr2
	 k2PMMLw99SAUlwjKZxAnBoQdVOa6GgDRcBWhoEhlxwkjsRKBKA4fbskMEMsFcQCA9+/JC
	 HhEnk7LwxgOSP2meAwHxJfl8zhzkrkRLWblhCyGJToZ979a3R6JgdmnS4w8HxrFABiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810966;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UhVQd4802s0PggaJf0WPdsE2OlWUcGcRuKRhJki0Cr4=;
	b=Q/iiRXSaGn461IcH4VVfKzNbd1MZc91yjxkyZIr/URmUpqxkV41RzGiPYHpW7SOBSW0n
	 PGLt9NQrVXQfT8w72HLTH4sZLborPtUVd/tif8aBcHVF0RVFfJIbE2rx2RNIAPT19HgDb
	 XgIT6UeYa35f2AcoYUgJN/r/+VuGLw90SsO+trIv4qj5tnsLYqy4NWboP6DbpzU1O/NHa
	 rfExIzLhVNmLBRYoAzgWuIp7UYBD4mTcQxDxiHIDK6NmvoS4URc+YlxXHd2uhyUHo4XnO
	 W0vJKIP9s8E5h7hxWWZcy+Z+ODKnRc1WrSTxcA2lSHQmL0PFx2u2eEuA+yqlT0Fv8Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3977606A31D
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 10:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3977606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id B84BBC92FE; Wed,  9 Dec 2026 19:09:18 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Michael S. Tsirkin <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	David S. Miller <davem@davemloft.net>,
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
Subject: Re: [PATCH RFC net v12 0/7] more virtio-net csum hardening
Date: Wed, 09 Dec 2026 19:09:05 +0900
Message-ID: <20261209.rfcv12-plain-encap.zakinko@snowrabbit.org>
In-Reply-To: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
References: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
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

While testing v12 I found a case it gets wrong, so I wanted to report it
before anyone runs into it.

A guest whose virtio_net has NETIF_F_HW_CSUM but no UDP tunnel offload
sends IPIP, GRE, VXLAN and GENEVE packets with the inner TCP or UDP
checksum left partial: no tunnel GSO type, and csum_start at the inner
transport header. virtio_net_csum_partial_ok() only compares csum_start
with the outer transport header, so these well-formed packets are taken
as a mismatch and their checksum is completed at ingress. Nothing is
corrupted, but an overlay network inside such a guest then pays a
software checksum for every packet. I checked this on an arm64 VM with a
tap and a bridge: the base kernel keeps them CHECKSUM_PARTIAL, while v12
completes all of them.

I have a patch for v13. For packets that are not GSO, when the outer
header does not match, it looks one encapsulation deep: IPIP,
IPv6-in-IP, GRE (parsed the way gre_parse_header() does), and VXLAN and
GENEVE on their IANA ports. The inner header is worked out from the
headers in the packet, so csum_start is still matched against a header
the packet really has. VXLAN on other ports, such as 8472, stays
completed as in v12.

The same tunnel-header parsing could also address the first open item in
Michael's v7 cover letter, where an inner packet with a valid-looking L3
header at inner_nh_offset passes the checks. For the IANA ports of VXLAN
and GENEVE, the patch checks inner_nh_offset against the tunnel header.
In my tests, packets with a fake inner_nh were completed when small and
rejected when GSO, while honest ones went through unchanged. Other ports
cannot be told apart this way, so they are left as they are.

Both will be in v13, as separate patches.
