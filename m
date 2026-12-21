Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851694;
	b=x9FJaoFwNz5HDYUky3/RgumIcbRrz7MRiNNcADNSGn4fzjyA/NQCrO7yjuEtpecNZXSO
	 CbAuN+xh9mSXRdtdbRUmlJdVFNCIokoIliJChpo3RVs3N5dhSomcGjHW/pHIW4TNaIURC
	 +vYop4Cwwbuv7LM2fMqA2Lo5erbuB/foF+lJWTDB9OEjmbyPSTa9QRyQqX0UP79qbhUkP
	 j1VWYxbsYCbEUUwhK9O4yrFGFQDu6zNHt6/4fQ42hVyLe4Dewb4JhlzJtNSvbzUqBPqfD
	 qP7OkGA9InAzWjyW0kYEm6VjLKcHiXEOazYCvTwANJ95kt3EdlIrh1YvNgYNYTWysKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851694;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NOMsiGebo/kLfCUieKC/LsQhpLhr+I+p1dH0Jh5qPwM=;
	b=yiCuN04RecRE9yEHxQFYHKP5Bc6ee0FKNhGQLbqAaYKwOz+VOOAGJ1O+rA4gzkkxokmO
	 bnBog2oLYIgXIZk2ADK9Tj/9oH+rYpYxlEgvdgBQ47qD6GnKDPUf+J2yUFWxf+ucYyMlC
	 QDa91T5Qcijpe+RseQjSn3rQBNo74Wl5qx4FFr6MlESb/SiWqYUDg5iCnN49cWPiof2uD
	 yiWDLRD/X+e5ymYkQWUBx+XZbQUF+EbOSVnMTCao9BZ8sebuMUEmKIb2GCfQHOmD4dilX
	 cIXlqV18Zz/VsZ3rLCJTOHPC9ezVOcTV702RW1OglLCDgqbj+4jV9fHxGE+E2BjUfDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=cLNZA1WC;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFC26606A31A;
	Mon, 21 Dec 2026 11:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=cLNZA1WC
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 1FCFFC9344; Mon, 21 Dec 2026 20:14:53 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797851693;
	bh=NOMsiGebo/kLfCUieKC/LsQhpLhr+I+p1dH0Jh5qPwM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=cLNZA1WCyN3OcMeebMPovLJ2WBVbecv4YSVEeEoSn9cLUVx3s8HoZyPeRfQzYnyFq
	 h7ZsOVvlunLqECm7pE9WLDzpRcGd0JY9wwJsEhjvg0th9fJjR7W6X7ReIr2xCxV+jA
	 VEdkRrvnZ0YOtplZMx6fgAqqc7a04KaA1nZ0igt6HhsrRhnHhsgs0Jt70xlUhd527q
	 hrjsQlkzY8xeapXdeL7omUpaYhSqEGQjN6n5NT+ANMDAAUfbFVsYGMHVLt7OrmPCnK
	 rVcwpeepyMLRvskNd8bAGAeVXkPvqU+kznaLQc07rvsE/BVQJ8U/RIt6o2Sf57PwcH
	 8/L+mge8SF9Yw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Pérez <eperezma@redhat.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v13 10/10] virtio_net: accept the inner checksum of plain encapsulated packets
Date: Mon, 21 Dec 2026 20:14:20 +0900
Message-ID: <20261221.rfcv13-reply-10.zakinko@snowrabbit.org>
In-Reply-To: <sashiko-outbox-260784@kernel.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
	<20261209.rfcv13.71530.10.zakinko@snowrabbit.org>
	<sashiko-outbox-260784@kernel.org>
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

On Thu, 10 Dec 2026 10:19:24 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can an untrusted guest or AF_PACKET sender bypass the ingress partial
> checksum checks on UDP ports 4789 and 6081?
>
> For IANA_VXLAN_UDP_PORT, virtio_net_udp_tnl_inner() checks only
> VXLAN_HF_VNI and assumes ETH_P_TEB, ignoring VXLAN_HF_NP, VXLAN_HF_OAM,
> and VXLAN_HF_VER. Since vxlan_config_validate() allows VXLAN-GPE on
> port 4789, a raw IP inner packet gets misparsed by virtio_net_skip_teb().

Thanks, this one is real. I sent a VXLAN-GPE packet to 4789 with the I
and P flags and an IPv4 packet behind the header, built so that its
first bytes also read as an Ethernet header followed by IPv4 and UDP.
The inner UDP header is at offset 70; with csum_start at 84, where v13
finds the transport header, v13 leaves the packet CHECKSUM_PARTIAL with
csum_start 84. With patches 1 to 8 the checksum is completed.

The same with the header flags: I and O, I with version 1, I and P in
front of an Ethernet frame. v13 keeps all three partial.

> The GENEVE branch also omits the gnvh->oam check (unlike
> geneve_gro_receive()), letting OAM frames and arbitrary UDP payloads on
> ports 4789 and 6081 match a fake inner header and mutate 2 bytes on TX.

A GENEVE packet with the OAM bit is kept partial by v13 too.

> Finally, uh->len is never checked (unlike
> virtio_net_tnl_set_outer_csum()), so a forwarded or bridged packet with
> a short uh->len inside a larger iph->tot_len can place a fake inner
> header and CHECKSUM_PARTIAL past th + ntohs(uh->len).

And so is one whose uh->len ends in front of the inner packet.

For v14 the VXLAN header is followed only if the I flag is the one bit
set and the reserved byte is 0, which is what vxlan_rcv() takes when no
extension is enabled. GENEVE OAM packets are left out, as in
geneve_gro_receive(), and the checksum field has to lie within the UDP
datagram. With that all of the above have their checksum completed at
ingress, and a plain VXLAN packet on 4789 keeps its partial inner
checksum as before.

What remains is what the patch does on purpose: a datagram to 4789
whose payload reads as VXLAN, Ethernet, IPv4 and TCP keeps
CHECKSUM_PARTIAL at that TCP header, whether or not anything on the way
takes it for VXLAN.

> [Severity: Medium]
> Does virtio_net_csum_partial_ok() parse the outer L3 header twice on
> every plain encapsulated packet?

It does. Counting with the function profiler, ipv6_find_hdr() runs once
per frame with patches 1 to 8 and twice with v13, for IPv6 in front of
IPIP and in front of GRE. For IPv6 and TCP it is not called at all.

> This path also calls virtio_net_encap_inner() without checking
> skb_checksum_start_offset(skb) > thoff, so mismatched packets with
> csum_start <= thoff can still invoke pskb_may_pull() past csum_start and
> linearize paged skbs unnecessarily.

Also true, although the skb is not linearized. For a 6 kB frame with 40
bytes in the head and csum_start inside the outer IPv4 header,
__pskb_pull_tail() is called twice per frame with GRE and four times
with VXLAN, against none with patches 1 to 8. pskb_expand_head() is not
called.

For v14 the outer headers are walked once, and the look inside happens
only if csum_start is behind the outer transport header. That gives one
ipv6_find_hdr() per frame and no __pskb_pull_tail() for the frame above.

Showta
