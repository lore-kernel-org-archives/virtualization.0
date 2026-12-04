Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356902;
	b=erv1OQfFc6NH85viISV/pzH++jvOENaLWvX2wJxPVz5XB3PgctPAbV8LLDMvoIstm0fo
	 Rhde0La8Yk7RVXi6TVnnMcAaX0ucCdD/1cPTPX3Egu9/w0oXA47XO+Tl/Rpo/GQZ08PAW
	 JyutJWcQB/XhvO4x+9LzhUBR9Z2hFlRNEilxqNwV62MZAVEIw65ejE86Vfa8+S7/3SImZ
	 p2GVeDuQIgTApkdWgazJ+BihIAGVKO92jrodgEr/34FIM+OEzFTwn1+Ou3TAKOe8ynANQ
	 bQh2GVc4IInLXYlYS2Ld6N5ZWtrAFYkefAiuzW2StTYW0Cxz2VU6az/1vQNMo1ANTVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356902;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tOSyANEShDnRtOjvYhkrGLCZ6ErB45eB4AisoQeXj0Q=;
	b=W7qhFqJF+n20EV2V+m8xx4vRp+Xxgrzqq43LRGNE54vQKhwndyd6UOh0AITRRpgT5ImB
	 G2HJde4Ljt7oSPoGMVTHPirPalN4m31jTyBRBua/OXtSFw9EYCXUXdnqIDbmdyoqpe2qK
	 ROMMuQyI0XOLUY6CwxE2glhLf4xqYic/nuXKmB0x1KBPiY/Ytr+JjZ8wxUSTI75+lo6Bx
	 5TJKTrQNPPqgIizcz4X++hVvWALfa9PMmpOAt6mWlIBa7yzOkuYKXeRDF3qY4TnlNrQNL
	 N1vvHlWhd6xQ5VdidUo4PIyr2Mobm0LnaSv5Y12T1lCzTDKNe3rt7Ny/JbMYhH7oe4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16352606A322;
	Fri,  4 Dec 2026 04:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16352606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id CA68CC92F3; Fri,  4 Dec 2026 13:01:33 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Pérez <eperezma@redhat.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v10 4/6] net: resolve uncommon partial checksums at ingress
Date: Fri, 04 Dec 2026 13:01:03 +0900
Message-ID: <20261204.rfcv10-reply-sashiko.zakinko@snowrabbit.org>
In-Reply-To: <sashiko-outbox-248923@kernel.org>
References: <20261203.rfcv10.52108.0.zakinko@snowrabbit.org>
	<20261203.rfcv10.52108.4.zakinko@snowrabbit.org>
	<sashiko-outbox-248923@kernel.org>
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

Thanks. I tried each of these in a VM, on the base of the series, on
v10 and on v11.

The has_eth one is real. On a tap that TUNSETLINK made ARPHRD_NONE,
sending through AF_PACKET with a vnet header, a frame with EtherType
0x88cc and an IPv4/UDP header after it kept CHECKSUM_PARTIAL and reached
__dev_queue_xmit() as ETH_P_IP, and an 802.1Q-tagged IPv4/UDP frame had
its valid partial checksum completed. v11 also treats a device with
eth_header_ops as having an Ethernet header; with that the first is
completed and stays 0x88cc, and the second keeps CHECKSUM_PARTIAL. Plain
Ethernet frames came out the same on both, since packet_snd() puts the
network header after the link-layer header. A tagged frame sent on lo
left the same way on all three kernels, so I left ARPHRD_LOOPBACK as it
is.

For skb->protocol after a failed validation, the SOCK_DGRAM case does
not arise, as PACKET_VNET_HDR is accepted on SOCK_RAW only. On a tap and
on an IFF_TUN device, from a socket bound to ETH_P_ALL, skb->protocol
came out the same with and without the series, whether validation
passed or failed. I did find one difference, on a vlan device sent a
frame that carries a tag of its own: without the series it leaves as
ETH_P_IP with the network header on the tag, with the series as
ETH_P_8021Q with the network header after the tag, pass or fail. That is
what a plain Ethernet device gives for the same frame without the
series too, and what the comment at the fill-in is after, so I left it.

A packet with a gso_type that is no larger than gso_size was not GSO
before the series either. The same frames were accepted, larger than
the MTU as well, and left with the same skb->protocol on all three; a
csum_offset that does not fit the gso_type is still refused.

For the stale transport header, tun calls napi_complete() after every
write, and as far as I can see nothing on that path arms the GRO flush
timeout. With gro_flush_timeout and napi_defer_hard_irqs set on the
device no frame was merged, and the transport offset of a mismatched
frame came out right each time. A frame with no NEEDS_CSUM leaves the
transport header alone without the series as well, so I left this too.

Showta
