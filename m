Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398949;
	b=PxRgihsVu1KljYMUmwG4Q5q090T82WO3QXlV/HaN5vmis4hxGxGdDuMjhtFOxDD8Qqfh
	 uYAryZGFitgvDL7VQGn7V2yHtaUZLRfkYWdIWvp4zVyjk++K/ktpu7WR6CxqKEqcEZHx3
	 Fnk3gkkFZHRqaOuiejNcFBq16LsLPr8FVggkBx2a2uZJYOFWOWQADOnT+CqZ+sA517/ES
	 jK0llgSx8mAqv2g5VkYvUQGkFQMMac6hF9fXV0RW+9KGo/Vioo8hIdAufz1FaGqCAD4WI
	 KDkKQjsU7yLdWXRP+XH8Su5Maei1bNyUNK7IMiTzm34v8qlJL80AsaS+jT2h688u82Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398949;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DxZiiZsQeBvbkE9WVWSZh9TUqPg+G0ezI1Udv4/jU9s=;
	b=WGflaNYyBzUcwRdP2hJztP24x3e6AsyWcmkKGmAeCp7OzejQFUDJkb7v9QJ5iHqijJvI
	 yXJ4DkZ54mYz+2BcD0nUspPbWOMFDvOsd52IKasi0r8bSyFfBszj2TxOMTqKhKAMqkLRv
	 Q1yKQSoXywH6i8MQf4oo/+B7WLPO6T3Hh7tbp87n23uyUAt7+UeOoyHFt1Tg4IoPfAmPg
	 5C/9N/RSRlauid3AInl2eLdor8hJp2SrOqRpyRxaW9QRPzsOJF34DAhsArzX7F2IxkXGJ
	 UMFx7qX9CGzVsCNSVZpzciZY9foRWY78hsQJ3rsWz63JOgWP/b9FlOZbzHmeXcijW+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8ZqrNRg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A999A606A31A;
	Sun, 27 Dec 2026 19:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8ZqrNRg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2BC61F000D9;
	Sun, 27 Dec 2026 19:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798398949;
	bh=DxZiiZsQeBvbkE9WVWSZh9TUqPg+G0ezI1Udv4/jU9s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=V8ZqrNRgY3NvUYcKG/KPI21o/wMhxFW53e2EDPIcgmRPUuv7Y8a8IGwbq66Riu5Kt
	 51CCxzsqczMipk/cnnoU4jRkf7BCk8LPDBmtEybw8mUs7TaJStgKdA6sdldmdycurJ
	 3zH5Ptolj2WHGBb+QILRQb8G+s6kSQNfsTo2134nAhKJMHCr6+BtWt6P/jMBxtlHjU
	 6vpzPaY9cjkt5rpvTWiziR1I7glHvC0qjpC2aRLiDa74ASM0iNCEV05B8RZT8NN1tF
	 cIlsd75oDIwRSXQofm449SWJc8w6h7KYdlDzQ6SeRbTQdWj8auPDbUgKZ6lRnc2ceS
	 8iNheubgClgcA==
Subject: Re: [PATCH net] net: virtio: fix out-of-bounds read in
 virtio_net_hdr_tnl_to_skb()
From: netdev-bot+sashiko@kernel.org
To: xmei5@asu.edu
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
 xuanzhuo@linux.alibaba.com, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 co+f9eeccae9ffdde11@bugs.sh, stable@vger.kernel.org, kuba@kernel.org
Date: Sun, 27 Dec 2026 19:15:48 +0000
Message-ID: <179839894824.179043.7200011403570772270@kernel.org>
In-Reply-To: <20261223190548.3010183-1-xmei5@asu.edu>
References: <20261223190548.3010183-1-xmei5@asu.edu>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 (1) · Low: 0 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch makes virtio_net_hdr_tnl_to_skb() read csum_start of
  a UDP tunnel GSO header as little endian regardless of the device…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  virtio_net_hdr_tnl_to_skb() (include/linux/virtio_net.h:526-533) sets…
- [Medium] This problem wasn't introduced by this patch, but the outer
  transport offset check in virtio_net_hdr_tnl_to_skb()…
- [Low] This problem wasn't introduced by this patch, but the selftest
  helper build_virtio_net_hdr_v1_hash_tunnel()…
- [Low] This problem wasn't introduced by this patch, but the error path
  of tun_vnet_hdr_tnl_from_skb() (drivers/net/tun_vnet.h:251-261)…

--

net: virtio: fix out-of-bounds read in virtio_net_hdr_tnl_to_skb()

This commit makes virtio_net_hdr_tnl_to_skb() always read csum_start of a UDP
tunnel GSO header as little endian, matching the later call to
__virtio_net_hdr_to_skb(). Before this, a non-little-endian tun device could
pass the offset checks with an unbounded inner_nh, leading to an
out-of-bounds read of the inner IP header.

> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index fc9667176f23c..3135dae031a4d 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h
> @@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
>  	inner_l3min = virtio_l3min(inner_isv6);
>  	outer_l3min = ETH_HLEN + virtio_l3min(outer_isv6);

[Severity: Medium]
This is a pre-existing issue, but should outer_l3min in
virtio_net_hdr_tnl_to_skb() include ETH_HLEN when has_eth is false?

tun_get_user() in drivers/net/tun.c passes has_eth = false for IFF_TUN:

	bool has_eth = (flags & TUN_TYPE_MASK) == IFF_TAP;

Those frames start at the L3 header, so outer_th is 20 for IPv4 without
options and 40 for IPv6 without extension headers. The minimum computed here
is 34 or 54, so this check returns -EINVAL:

	if (outer_th < outer_l3min ||

Using a larger outer_th doesn't help, because virtio_net_tnl_offsets_ok()
requires it to equal the real transport offset.

Does this mean UDP tunnel GSO frames with a normal outer IP header are always
rejected when written to an IFF_TUN device?

>  
> -	inner_th = __virtio16_to_cpu(little_endian, hdr->csum_start);
> +	inner_th = __virtio16_to_cpu(true, hdr->csum_start);

[Severity: Medium]
This closes the out-of-bounds read, but do the callers still read csum_start
in a different byte order?

The commit message gives the byte order disagreement as the root cause and
says:

    Little endian is the only consistent reading here.

tun_get_user() calls __tun_vnet_hdr_get() before the tunnel parser runs, and
that helper uses the device byte order for every gso_type:

drivers/net/tun_vnet.h:__tun_vnet_hdr_get() {
	...
	hdr_len = tun_vnet16_to_cpu(flags, hdr->hdr_len);

	if (hdr->flags & VIRTIO_NET_HDR_F_NEEDS_CSUM) {
		hdr_len = max(tun_vnet16_to_cpu(flags, hdr->csum_start) + tun_vnet16_to_cpu(flags, hdr->csum_offset) + 2, hdr_len);
	...
	if (hdr_len > iov_iter_count(from))
		return -EINVAL;
	...
}

Take a tun fd with a vnet header size of at least TUN_VNET_TNL_SIZE and
TUNSETVNETBE set, or a big-endian host without TUNSETVNETLE. A little-endian
tunnel header with csum_start = 100 and csum_offset = 16 is read here as
25600 and 4096, so hdr_len becomes at least 29698.

Smaller frames then fail with -EINVAL. Larger ones continue with the wrong
hdr_len, which tun_get_user() uses for its linear and copylen sizing.

Writing the fields as big endian satisfies __tun_vnet_hdr_get(), but
virtio_net_hdr_tnl_to_skb() then misreads them.

vhost_net_build_xdp() in drivers/vhost/net.c has the same pattern:

	if ((gso->flags & VIRTIO_NET_HDR_F_NEEDS_CSUM) &&
	    vhost16_to_cpu(vq, gso->csum_start) +
	    vhost16_to_cpu(vq, gso->csum_offset) + 2 >
	    vhost16_to_cpu(vq, gso->hdr_len)) {

Could these helpers decode the fields as little endian when gso_type carries
a UDP tunnel bit, or could tunnel GSO be refused on non-little-endian
devices? If not, could the commit message say that only the out-of-bounds
read is addressed?

>  	inner_nh = le16_to_cpu(vhdr->inner_nh_offset);
>  	outer_th = le16_to_cpu(vhdr->outer_th_offset);

[Severity: Low]
This isn't a bug introduced by this patch, but does the selftest helper
build_virtio_net_hdr_v1_hash_tunnel() need cpu_to_le16() conversions to match
these reads?

In tools/testing/selftests/net/tuntap_helpers.h it uses host-endian
assignments:

	vh_tunnel->outer_th_offset = eth_hlen + outer_iphlen;
	...
	vh->csum_start = vh_tunnel->inner_nh_offset + inner_iphlen;
	vh->csum_offset = __builtin_offsetof(struct udphdr, check);
	...
	vh->hdr_len = hdr_len;
	vh->gso_size = gso_size;

On a big-endian host, an outer_th_offset of 34 is read back here as 8704 and
the header is rejected.

There also doesn't appear to be a net selftest using TUNSETVNETBE or
TUNSETVNETLE. Could one be added to cover the configuration fixed here?

>  	if (outer_th < outer_l3min ||

[Severity: High]
This is a pre-existing issue, but can virtio_net_hdr_tnl_to_skb() leave a
tunnel gso_type on an skb that isn't GSO?

When gso_size is at least the inner payload length,
__virtio_net_hdr_to_skb() in include/linux/virtio_net.h returns 0 without
setting gso_size or gso_type:

	/* Too small packets are not really GSO ones. */
	if (skb->len - nh_off > gso_size) {
		shinfo->gso_size = gso_size;
		shinfo->gso_type = gso_type;

virtio_net_hdr_tnl_to_skb() then sets the tunnel bit without checking
gso_size:

		skb_shinfo(skb)->gso_type |= SKB_GSO_UDP_TUNNEL_CSUM;
	} else {
		skb_shinfo(skb)->gso_type |= SKB_GSO_UDP_TUNNEL;
	}

If that skb is forwarded, for example over a bridge, to a tun device using
IFF_VNET_HDR without NETIF_F_GSO_UDP_TUNNEL, netif_needs_gso() is false
because skb_is_gso() only tests gso_size. The stale bit is kept and the
following path is reached:

tun_put_user()
  tun_vnet_hdr_tnl_from_skb()
    virtio_net_hdr_tnl_from_skb()
      if (!tnl_hdr_negotiated)
              return -EINVAL;
    WARN_ON_ONCE(1);

Can a guest or a local tun user trigger this host warning, and lose the
packet, with a crafted tunnel GSO header? This comes from reading the code,
not from running a reproducer.

If the destination does have the tunnel feature, the emitted header has a
tunnel type with no inner GSO type, which virtio_net_hdr_tnl_to_skb() rejects
on the receiving side.

Would it make sense to set the tunnel bits only when gso_size was set?

[Severity: Low]
This isn't a bug introduced by this patch, but should the error path of
tun_vnet_hdr_tnl_from_skb() in drivers/net/tun_vnet.h also treat these
headers as little endian?

For tunnel GSO skbs, virtio_net_hdr_tnl_from_skb() writes the base header as
little endian:

	ret = virtio_net_hdr_from_skb(skb, hdr, true, false, vlan_hlen);

If that call fails because of an unsupported inner GSO type, the error path
decodes the fields in device byte order:

	int hdr_len = tun_vnet16_to_cpu(flags, hdr->hdr_len);
	...
		   tun_vnet16_to_cpu(flags, hdr->gso_size),

On a non-little-endian tun device, wouldn't the netdev_err() values and the
hex dump length be wrong? The dump length is still capped by
min(hdr_len, 64).

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223190548.3010183-1-xmei5%40asu.edu
