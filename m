Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674674;
	b=utMbyeBDxTgQaW8dM0rTa2zCEBoy4gsFIMup/qYE9AvVPWo+AXivePRC5YiN+n0FYM7O
	 Z/YlA2PbKWhSvTLCI2DFE5EXDX0ysmTiZtKbcNYH/eF10wnWChwo+hqpyJ0CAuci695Kg
	 i35EN4CWfLBektVtcguRIJvCHJijM4u7fF5oGWG1jGgnjew9bbxhTvxW7JdgKdtDiBpdc
	 d8DQHJJ6vYMt4ePN+NaOqXpAG6LzrgoMVv1ay1etVaNxgR144+SzVf+FqIcovG/bZEXgx
	 P3Bj5ubMuXSulhps8ti51BcaKrgUgj7GNsc6tFY5MF9KveRpIuD+XxCNntHbe+6aXgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3ajScTwqwSb5CNhPmz1kQVAHIf14P2fL7Eq4jHGYM3I=;
	b=Ae5AoZXahTjCUhgEdalrMfmL8lAMrzP5riNXEcW9jUrcCbtNsfjBrUct7ACTjFeivLAF
	 n9XZKCwRCVEhHrU5g9baLzRPnvLGQTiSzmR3DX5bhHOrHpEk4wVd5I80v1JzT3bb864f1
	 J8oRJIony+BTA181GsCEqgabJrn8I5FXN84z/myw2KNJps10C5V7fAbdUr0FZTOwxKr9c
	 GH4jdWzJHGzTFy/qT+MYuZZBwm4agz3luwdelgs+B3R0vOxPGhSBxqF49kBINXgwVOru0
	 3XtRu4gqbAQHFYVW4Hk6uyCdgeIVzr9x62QxFArDvp1r56hnNfVFeAhdaSKtrFrncwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KpcnTLfw;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1987D606A32F
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 20:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1987D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KpcnTLfw
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71ad5f20016so2331829eaf.1
        for <virtualization@lists.linux.dev>; Mon, 07 Dec 2026 12:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796674673; x=1797279473; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ajScTwqwSb5CNhPmz1kQVAHIf14P2fL7Eq4jHGYM3I=;
        b=KpcnTLfw0l7XjEn+rds+lwLRhi9pIx01j0mcIl3YgsoEmjmSN03fybybqN+Mn5Hnbj
         4Fko0uOsoWaOO/1E3fl9YBbkxfxgVrNPi12DkDQe2lfWmym6qNw+PjZZYMEj+fEblo4H
         DAY18Go3XK7HjF7Tl3KYEixXhFaaMtJdVRm9L8U7ewKiUo9V7zSYMg8j2eBXDqSRetUT
         iqLiQBKVepUKd1qcbyd3/jlkTNGJY5wV48wrvLIw0OpjwtA3Hai9ZJblXgD9BuiHo0r6
         F2dXg08kifgrV8F/3s9M14vb1I8x9AuUreh8UUMlFrRmJ6Wobbo0AcECgqVUpVS41Jrp
         S7Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674673; x=1797279473;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ajScTwqwSb5CNhPmz1kQVAHIf14P2fL7Eq4jHGYM3I=;
        b=khXLisO/XWzSvmu6BhZe+HJiOdv+gXXRtpBbOflB4NQv2BvhThcxBYzfNJpimyirvG
         xLI29Xbdo+OxKzv13g/GUdEnniSV2MVEOImLpzrU54L44TNyMmdnRs6ZxES3ZZi+Os4u
         BnukWxCaSfJgRUndLtrEFQTBnDw8goeZBegy8rogW6KThvDH8pTR2FJNY2JlBYNsV3+z
         gGA1KCxl9O2pw0kLH3IeG0EC0Fhg/lrC946CVBaebzU5wCNN7FQAAcOGoRErZye7vAqv
         CDesChX/jGf01oYqHFyNVXhwt3kS9ywYRWznExtrtUN0tum9SBgTDFyBG6mZP1CrMqJm
         EbhA==
X-Forwarded-Encrypted: i=1; AL+hErGPkAOl0LQ2FrmLglHJ5Vgv4PmmC7GwcDAK8pAJq1kqxdFY1Zjz4BpXtuIX/3yYVXHxWwYjXGusV8Kb+KK5+g==@lists.linux.dev
X-Gm-Message-State: APuU4Z9hZc8HO1HKGsjCZ4rTtW7zQx+k26uHzcgJzq2MyBtWOFjQqvrA
	4TgXRV6eKIAa43bRB3JWy9c9q7SuPb1LYv8ChkGMIPAqeZ+eETsOeOrk8vjVchravnE=
X-Gm-Gg: AZFdTZcYlq0++k6yzFUkUpTbdv2fwyY0KGo932gAP2etCrH82YKEubWE2mXO08BAj05
	wD8bsUr/ryu+CZvun+8oOhIKa6foKkkwJM+YaQy1YYW+iwJytLxqFLRZXUOIPDbjADHbO7rmou8
	IbgvlDBAOzZZpCNd8YEWwuT1JIxmbeLBzjNwGCVZDkQ7RstbpHijndOSr4L+0f7uUR+Un6hkm2f
	xh5wmBxpW79AbqHJ8gFeBDeD9Ew/4LxiSSjw4JsKglnwakSWBGyseSBcJ9C1Dww0l3LDb3bMWUm
	/B2Nlhhl1yYT2PpiiSUebkiNcFuDCbw2116q222HIp8oaRFKrMEfxFLc13STGLu3+mq8iBPhSci
	oKBIcDDgYDnewdLx2RCRJDuOJ7Df8qXFwmzqcYAX6lrMNWRfNx1hlSzMSogzxgMxdh+IPros63o
	sv2b2dGfRYcYSj9BtxqTAjG8lIoqYprkkJtvNdmlNJuZdXiLfi1Ix5FgnkD5CUJfBITTt+JVTR6
	tPfg8Y14bUPNAE7tqCeYPfqMyc2WLgR/8kUXAjx8AYyusw+Q+iYyocBrjSkmL1zckkZYnji4+st
	ay0BkZwCgqAjuDcUh4IRwuHrVLNhVJif
X-Received: by 2002:a05:6820:8917:b0:71a:e4a8:bed3 with SMTP id 006d021491bc7-71bf22c12a8mr7259674eaf.77.1796674672937;
        Mon, 07 Dec 2026 12:17:52 -0800 (PST)
Received: from 20HS2G4 ([2a09:bac6:bf21:3064::4d2:5e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beee02c30sm10980890eaf.0.2026.12.07.12.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:17:52 -0800 (PST)
Date: Mon, 7 Dec 2026 14:17:49 -0600
From: Chris Arges <carges@cloudflare.com>
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Jason Wang <jasowangio@gmail.com>, netdev@vger.kernel.org, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, "David S. Miller" <davem@davemloft.net>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>, 
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Paulos Yibelo <habte.yibelo@gmail.com>, =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	virtualization@lists.linux.dev, linux-um@lists.infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH RFC net v12 0/7] more virtio-net csum hardening
Message-ID: <axcTz7ExI5fDrrwi@20HS2G4>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>

On 2026-12-08 01:34:20, Showta Ishizaki wrote:
> Michael's series again, now v12. Patches 1-4 and 6 are his; patches 5
> and 7 are mine. v11 did not link with CONFIG_PACKET=m, sorry about
> that. The other changes come from Sashiko's review of v11.
> 
> Changes since v11:
> - Rebased on net 6902a2bb708c. 7ea2308ccebc changed the conditions
>   around the two pskb_trim() calls that patch 2 moves.
> - Patch 4: has_eth compares header_ops->parse_protocol with
>   eth_header_parse_protocol(). eth_header_ops is not exported.
> - Patch 4: skb->protocol is put back when validation fails. On an
>   IFF_TUN device, a frame with proto 0 in the packet info header that
>   failed validation went on as ETH_P_IP.
> - Patch 4: af_packet reads dev->header_ops and dev->type once.
> - Patch 4: on a device whose link layer header is not Ethernet,
>   AF_PACKET no longer validates; the checksum is completed and GSO is
>   dropped. On an NBMA ipgre device the sender writes the template the
>   outer IP header is built from, and a frame that validated as IPv4/UDP
>   left as another IP protocol, still CHECKSUM_PARTIAL.
> - Patch 5: with an odd number of bytes between the outer UDP header and
>   the inner transport header, or with padding behind the datagram,
>   lco_csum() gave a wrong outer checksum. The inner checksum is
>   completed then, and the outer one summed in full. A UDP length that
>   does not fit the frame is refused on both paths.
> - Patch 5: with a Routing header in the outer IPv6 header, the
>   pseudo-header takes the final destination from it (RFC 8200, 8.1).
>   Type 2 and segment routing headers are read; a packet with another
>   type is dropped, where it used to leave with a wrong checksum.
> - Patch 6: the netns is read under RCU.
> - Patch 7 is new. The validation dropped GSO packets with NSH in front
>   of the IP header, and tools/testing/selftests/net/nsh_gso.sh sent
>   nothing. It is a separate patch so that it is easy to drop, or to
>   fold into patch 4.
> 
> I replied to Sashiko with what I measured for each finding, and why
> some are left as they are.
> 
> The two issues Michael listed as open in v7 are still open, hence the
> RFC: the inner packet of a tunnel can have a valid header at
> inner_nh_offset that overlaps the real transport header, and completing
> the checksum at input breaks nf/BPF programs that edit the payload and
> rely on CHECKSUM_PARTIAL.
> 
> For the bot that asked on v10 and v11: the issue is not theoretical.
> It was reported by Paulos Yibelo, with more variants from the people
> credited in patch 4. Injecting, through a tap with a virtio_net_hdr, a
> frame whose csum_start and csum_offset point away from the transport
> checksum, a kprobe on __dev_queue_xmit() showed the skb still
> CHECKSUM_PARTIAL with csum_start inside the payload.
> 
> I ran the checks from v9 to v11 and the new ones on the base, on v11
> rebased and on v12, in a VM. Apart from the changes above, the only
> difference between v11 and v12 is that a tagged frame that fails
> validation on a vlan device now leaves with the skb->protocol it has
> without the series. nsh_gso.sh passes with patch 7. The um vector
> driver builds at each patch with W=1; I did not run it.
>

Tested patches on an x86-64 system. This mitigates test-cases I have.
I did not test the UM or little-endian patches, for the others:
Tested-By: Chris Arges <carges@cloudflare.com>
