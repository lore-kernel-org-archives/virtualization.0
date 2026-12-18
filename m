Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623204;
	b=Qi0394JKIvom+C1uSVQdimCUbfZwnsnPxl4j1vGomABFGtQEmFg3msCN4DCDsN7Z6Kdo
	 Gsg77G5nI4Hq2HN84Xi9ubMc7nF4zilvKTmRhZNsj2cMgKunHxDdgX3D5c7odFzn/0Gua
	 ExKpZD1ejNB900YxkzQSpSwKGb5d/FTZmgTOK530T0yN8yRcBZSiQwsWHpRJaZi/nFamC
	 yPVJOVGdQC6HjiPuqbEi1T2mwLnKj9PNGQibGC6s8Upvpba8CFQF/xJ1Ql69Z0ftlvUXW
	 NsUtU6fgVeAxM3CmdR7E+nq/u10cirz5pdbWy5iDFwZpF62SIz7beeqcJ7KsEDIqPEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623204;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xFQDPf9aL++fLp01vkyJcKafN/Qa221XSrB+PXO2L0I=;
	b=hZSyvIAbLl19rSYm/vTlLXlmIqTTnEc+3mAxWc9fbO3Uior4ied+6BNl+jWRFalqkrP1
	 wKmE3Yu10g9+sh3GDcxDp9KUL+tZGabrDjZ3Nx6csTxOIoN5fY3ivyP4sztnGATg6XROe
	 jBN303Q1VcP6qiRPj//xfpkaobKkKC3o74nIjnGgdLgbbMUChmPflkR+0EuTZ3YRGLzPp
	 YM5cwemVplEb+kvwQ3nNsN6cmmuwlDggMKUox/LM4JRlZTm7UNzi07uGjIxdgwp3F56vd
	 c14yrodRVqP6UETIRHq3G4DTRgGm14bT3or786A6tb5ycrDXODJe2xD9TSWb6JxVjDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhP4UnQf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EC2606A32D;
	Fri, 18 Dec 2026 19:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhP4UnQf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 482141F000D9;
	Fri, 18 Dec 2026 19:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623204;
	bh=xFQDPf9aL++fLp01vkyJcKafN/Qa221XSrB+PXO2L0I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EhP4UnQfjgZTMViWu6z1zHsf5RFH3efIGAyF93KhNdvKa/bChLzcAhDapM91li7dE
	 0MBzq4Mbovxz3KeRMxCEQoPZG7lOkLRY2sNESp6TUzbObNrOFdvZ1K+Bm//KrE99OV
	 e37c5Cl1jB+e1ZAalHOUB2ITczjwIacbVdkv6DmaB/eAVFTtOuy7q12vDxd862l69C
	 aFTgrELNh/OenaV2v2aD+OsYdk5SbdiveB8tKxcjqGsbbROTOFRW2Fg5eud5J1s6eo
	 PDV3zSgO9UhytjJuIS8xchOTqS1Sedpga7yfmmVHYaU2BDLjbTxZw/iHNXQU7V4NKD
	 Z50pXd6C7J2iQ==
Date: Fri, 18 Dec 2026 11:46:44 -0800
From: Kees Cook <kees@kernel.org>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	virtualization@lists.linux.dev, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 3/3] virtio_net: keep the XDP program across
 suspend
Message-ID: <1797516113.b8b27b3b58cfdb84@kernel.org>
References: <20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com>
 <20261214082314.15115-4-yanhaishuang@cmss.chinamobile.com>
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
In-Reply-To: <20261214082314.15115-4-yanhaishuang@cmss.chinamobile.com>

On Mon, Dec 14, 2026 at 12:23:11AM -0800, Haishuang Yan wrote:
> virtnet_freeze() drops the XDP program with the receive queues, and
> virtnet_restore() never installs it again.

This also fixes three bugs that an LLM found for me on linux-next. The
freeze leaves xdp_queue_pairs as it was, and without a program, "ethtool
-L" isn't refused after the resume. If that sets 4 channels or fewer on a
machine with 4 CPUs:

- is_xdp_raw_buffer_queue() takes all Tx queues for XDP ones, so normal
  packets are never completed: "NETDEV WATCHDOG: transmit queue 0 timed
  out".
- With 3, no program can be attached any more: "Fail to set num of queue
  pairs to 65535".
- With 4 and RSS, detaching the next program divides by zero in
  virtnet_rss_update_by_qpairs().

With your series, "ethtool -L" is refused after a resume, as it is before
a suspend, and all three are gone under QEMU, with rss=on and with
rss=off. Since one of them is an oops, a "Cc: stable@vger.kernel.org"
would be good here, too.

Tested-by: Kees Cook <kees@kernel.org>

-Kees

-- 
Kees Cook
