Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.166
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796284621;
	b=C7cq2tyygOf6kMZM8nQrm1s64FPzylf2+YMbMlAU08pIKN/PtxA4n6qyW+bPbeqRVhI9
	 Mw2qayyebSe3VAfn2MNldAUyuRhjdPIBTJTluUv16q63PCLHDFyR67cC7ME+bgmWPOZFc
	 5b/CmFIr35FmO5HaQStfE9LsHtNMxvzYmOXH3YcwrCp13qgoV5Ohs+iXTtigi5tvzIOGV
	 rph/s5Qrv/vGA7X2Fi5SrOZ84mcbrd4tAlsTrH2uuCaDBmAzpyAAevmGweC+zrPiDKzXu
	 KLhQ4nPUd/z3AXHdItnjJPWHWm0uSbw3HOaLH01UIOedtDh8Vqaw0bWtsZPSRSNgk2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284621;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=K41N8f9JCprMmcOeiQG1+jkJyxawpwvxEv438XK+QZU=;
	b=QcRxEttvJx08OGRw0P8ciN3qq7CrVndxnRnzngTaz1XFOck8kTyB8mBROmeU1Dxp2xsv
	 tiwkI1NQ26ifqYb2Orqv/wy0AZm1A/icqBkjeV/M0RG2oZ+0/2rIg817A5g1tw5OR7Wci
	 BozE3Zir9Yr/kJ5+8qp79BD0+GVZWSKrFwJtgpI6+mfMcmyL3k4MrLR3NEHyTVlrQN32R
	 ahe9bSZggN87cN4+m9oUxw0vVkgX5XNLUohOfYy7hT2CZZtj/TiS9q+MIpJvqHYp4hiA/
	 sYYevYAgRDFSmW936CKGdrzekkX9pLnQVJugy8nWmgyS2yNISTpwRLabREdMwFJ89eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eldare.de;
	spf=pass smtp.mailfrom=eldare.de;
	dkim=pass header.d=eldare.de header.i=@eldare.de header.a=rsa-sha256 header.s=dkim header.b=uHbtcTtN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.166
Received: from mail-200166.simplelogin.co (mail-200166.simplelogin.co [176.119.200.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B609606A322
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 07:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B609606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eldare.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eldare.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=eldare.de header.i=@eldare.de header.a=rsa-sha256 header.s=dkim header.b=uHbtcTtN
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796284619;
	cv=none; b=fYXoZ7uoqsr97v3CXFnUQFdi5j+5VHGB/sVqzijpAd6k6CC5+3U1H1tvhRI0f1D7wXP2J0BXtCGF3wxJVMV81hsTwDpAzyz5xnJcB64uPNZU/ydCK4HXHDaoh5BCtgeY08oyk8CF7g2xu6NX3FS+1A601baccaKgxk0IK4CirCWyzWEYdhAVJKSbejmK8f93C1GSn63v6CNb6Erqt9WovXx1iceVPjwJ96g9531lZZTfJfBiA7S7YO4vXLashaSLyoWr0k2mD3k4RWw7ZTr7J5F+7sK5gomHDaVF/3qSq0ea1MmsnGTsOXTIUhv5wgmkwJqqIhHbky51CLhc105p1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796284619; c=relaxed/simple;
	bh=K41N8f9JCprMmcOeiQG1+jkJyxawpwvxEv438XK+QZU=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=cdIeIGCO+/ugxtwKUzbKeCslUmzgEzsoaS9CI20KgsiM60Zns1KD1MSpD6rAXFqDSYwGM6kGYT6L7nLk8wpTx1+gNKfOddBD5SLsRT0uRMoLtrm9+Nd3Ph3fn3R1RscsxHk8w7fP9Cahp0Cn4FaRi5h4P4kA7urrxfyWdFn9/LYvgVHtDbugjv6qLpLiehmrC9xDG1KFsKRUEG5w5rREaCVOKbzD0zvyc4976GZ6IcVtMnzKY9mACYFv9Q+FXj6S70aM8kyQHTVeKlC1NKV9rC8ljwdtn8hN8Xqiah3qKmPqdKIbtPmV8KJD7gV4D5/wH9VmQwPOjKejRpNseuCp3Q==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eldare.de; s=dkim;
	t=1796284619;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K41N8f9JCprMmcOeiQG1+jkJyxawpwvxEv438XK+QZU=;
	b=uHbtcTtNERcm1bkBXgXeXS7+fwS0mPaMBZMxhpPu+zGw8h1wBwzeuyFiIBw6mjfDRN14hI
	gjRdcCk5HA4N+f4JV03TiIpnUYAC+7KJ0ezc0KUKsQ3ieuPB2MZrF2XQjLn0dFnuqMjheO
	8a8esMieCqnEcmL7WN9XqlI3ewzFSFY=
Date: Thu, 03 Dec 2026 07:56:53 +0000
Subject: Re: [PATCH net] vsock/bpf: do not count psock->ingress_skb as data to
 read
In-Reply-To: <aw92GP5n9ydBzM8x@devvm29614.prn0.facebook.com>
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
Content-Transfer-Encoding: quoted-printable
From: jrmmhm.kernel@eldare.de
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>,"David S. Miller"
 <davem@davemloft.net>,Eric Dumazet <edumazet@kernel.org>,Jakub Kicinski
 <kuba@kernel.org>,Paolo Abeni <pabeni@redhat.com>,Willem de Bruijn
 <willemb@google.com>,Simon Horman <horms@kernel.org>,"Michael S. Tsirkin"
 <mst@redhat.com>,Alexei Starovoitov <ast@kernel.org>,Michal Luczaj
 <mhal@rbox.co>,linux-kernel@vger.kernel.org,virtualization@lists.linux.dev,netdev@vger.kernel.org,bpf@vger.kernel.org,Sashiko
 <sashiko-bot@kernel.org>,stable@vger.kernel.org
Message-ID: <179628461880.7.9850109758188110811.1829254461@eldare.de>
References: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
 <aw92GP5n9ydBzM8x@devvm29614.prn0.facebook.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1829254461
X-SimpleLogin-Want-Signing: yes

On Tue, Dec 01, 2026 at 05:36:24PM -0800, Bobby Eshleman wrote:
> I remember modeling this after unix (and I think udp?) which seems to
> still use ingress_skb too. I wonder if the issue exists there too?

Thanks for asking, I tried unix and udp with test programs in a VM on
the base this patch was sent on (net 656683f2e292). unix is affected:
with data only in ingress_skb, a blocking recv() on a stream or datagram
socket (seqpacket cannot be in a sockmap) returns -EAGAIN at once, and a
reader that slept first sleeps until its timeout although its data
becomes readable once the backlog has run. udp does not hang but spins
at full CPU and ignores its timeout, which Yuan Chen already reported on
bpf-next on 2026-09-29, where Alexei sent his fix back for changes. I
tested no fix for either, and all of this is from one build on one
machine. I can prepare a unix patch if that is welcome.

Jerome

