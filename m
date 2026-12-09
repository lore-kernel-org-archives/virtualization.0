Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823330;
	b=j5S+yS0wbxBykuDiZPJBN/ilUEHurgfCai8ucu/mFXoQqLzerGS+75YSTEcJCJPoflMU
	 wMxU4XOl/YLVRpSohvysDPpYSqBr8XaCwAzXkhFosDXegmzrVF1cl2JxDZIA0oTbpYE/u
	 E4YgLmEGF3T/nZYVL2zeUiN9yaAE1gkWLnOHEmSox7uIIpcZGF/pstuiplTQn7VYd58oj
	 nugF4/37x39TJ46YlP41uYX2dJsXmglsWWioq8Do5wJMlqgonbJhSG6koXr204YkT7Reo
	 ffaS9yr5obbLvkmxIX5+MPOIKwZkVVIP6CoSTh2GNzvsYy1VwSuRzTvUVOsLFJ+1uoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823330;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QlqJLHPTHcEU8edU5oeBdORaDy+MJADkAcJfxLs1R5c=;
	b=3wWvubOh0iqdntjYzdk9R5I7jyLvu2rEd2XSe2HoUNVnZSNqkqpUhN2Bt6GHhAXDg+MZ
	 Mr/Hvgh5hCw/GlI2H0xp+oxwklhRR+FGlFY1luyOVXcjdEWRKJQoFJXu7eGl9VGhh+Xjj
	 PfDvh1AusaKaVi7j9dM4HRPax9uWjhSfJKAfJC3oG6/hdZ4J7MBbs5qOcgTQep6RyK0jQ
	 3uqO5jU4jt2CbjL+mQIADnSJux0fMGfEJJEyc5n0Yy/MCPQ0ahKrztx1FtjaFTL3PdyIw
	 i+FmFpspDrUd9T+s10X8KwDjgQEC4SFYxf2vBccQNBzAJrZ1ocYByV28eM+0/DqeHIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7963606A31D
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 13:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7963606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 7B33BC92FC; Wed,  9 Dec 2026 22:35:27 +0900 (JST)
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
	Jiri Pirko <jiri@resnulli.us>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v13 00/10] more virtio-net csum hardening
Date: Wed, 09 Dec 2026 22:34:16 +0900
Message-ID: <20261209.rfcv13-reply-bot.zakinko@snowrabbit.org>
In-Reply-To: <179681179264.3307.3490057953987648970@kernel.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
	<179681179264.3307.3490057953987648970@kernel.org>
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

This is not theoretical. The underlying issue was reported by Paulos
Yibelo, with more variants from the people credited in patch 4.
Injecting, through a tap with a virtio_net_hdr, a frame whose csum_start
and csum_offset point away from the transport checksum, a kprobe on
__dev_queue_xmit() showed the skb still CHECKSUM_PARTIAL with csum_start
inside the payload. With the series the checksum is completed at
ingress, or the frame is dropped when it is GSO.

For what changed in v13, in an arm64 VM:

- With v12, root in a user namespace could pass a writable fd of the
  sysctl to root in the initial user namespace, and the write turned
  validation off for that network namespace; with v13 the open fails.
- v12 accepted a UDP tunnel GSO packet with NSH in front of the outer IP
  header and an IPv6 packet with two Routing headers that both have
  segments left; with v13 the write fails with EINVAL.
- Plain IPIP, GRE, VXLAN and GENEVE packets from a guest without tunnel
  offload kept CHECKSUM_PARTIAL on the base kernel and were completed by
  v12; with v13 they are kept again.

The double free in vector_legacy_rx(), bond or team over an IFF_TUN
device, ppp and teql with SOCK_RAW, and the team type change race were
found by reading the code; I did not trigger them. For the race I
changed the type of a team 100 times while sending through it and saw
nothing.

Showta
