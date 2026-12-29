Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553052;
	b=BajHK1WCynY8wwn9s02MgDWvtf2CojTqgonDL3x5QSLJ7krvVvbTmC+gvfMDFXuFRE3A
	 jLm15HQ3DiFTTRHZx720SZ5PKWLzscjtqsYh9VQSxpJ7WvzGbZIT1qCnW9sU0qt+NP9kF
	 IcJ61OMhAxPTeyQHh8szU6qb/JcEUtq0hDWn3ao3nq3a5Lzfp95Hxm1wxityoXJGrugaI
	 6jp8FDaBZhf6osGIeZjMStXNg7b2270RkEsTXO6fzNtmmbmLBo/sk7tqfuDe6/x8Er4yl
	 32JI4ZlGjbEyFqorlEVX/zvRXu+5oIK2N1iojTflqMA2aE5p5wL4joZ44LN5lj7TbuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553052;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OcCfkJDS9sh6Vr0SUJ2MYoxJK/Rc6qnUUJE6k5jx0Do=;
	b=ZHzZOmIFF6ihgo7N32saWqdjn5SxahClZjQ3lUNIZfmeAKjRQEwN73ufFq1pS4t9NGMu
	 0mLcDCXQCCyg7gfnFTKl6yaQmKQ0Sfcug6DFiRL0sp7WCHDqwPhPflpi/xbDxZfw7lKe2
	 fw6/QEeStMCU9pnB4qsj/CC4E5N2rgd2O6Qg2by4GiPOvQ1ymGdWjOIx/32oHgc42w2k/
	 QX3ng7iOMSWYskh9saYI08MahXB+bCi3AARZRzj8YCC+CA4MeV0Ymi+Z4oC559HzDQwa+
	 kB1AEWxzipoVg1mq4HBtA3Af48UvCUP+44EuKptw2nzHmgTLahTiYvhQ/Wn/IYVXU8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JY0R+myT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A6C5606A31F;
	Tue, 29 Dec 2026 14:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JY0R+myT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7873F1F000D9;
	Tue, 29 Dec 2026 14:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798553051;
	bh=OcCfkJDS9sh6Vr0SUJ2MYoxJK/Rc6qnUUJE6k5jx0Do=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JY0R+myTVRa2QjxpPq8ioTwdvl5wnlNhJb2OkuJ8aSJ0jw36jnLpbTQcRN267zX9P
	 lYmpaxklYLdA07e7Z6iOP3+xPXS7WYlscSQXJ8X25H/aHcJy+CvX9zaegnotpeVCgf
	 vfLQmvoVsid9le6HfcPsOkButxRmQV6WFxDM0iBsDgxqg9mo+2cxkW48iXtMmbp3sP
	 3dwsUr+oaQVyIJxnrAkwt4LZ7bPkzNKkQYT4g4MZSWOWwRNH9ihklIndaRwDRU87AH
	 nUMFQNf9D1QqgREGM+pS1a3wmIsd+uTCCShNtPv0Bj/4f8nn5HunNcHIcE6cyn+n4N
	 yl/aI27gAmrsQ==
Message-ID: <sashiko-outbox-291617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] vhost_net: do not busy poll a virtqueue without a
 backend
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261228140258.290752-1-omermetekaya0@gmail.com>
References: <20261228140258.290752-1-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 14:04:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vhost_net: vhost_net_busy_poll() breaks active vq polling in
  single-vq mode
--

commit 74ada4655d2f10ea41b0060fe8397fdd6eb3aa74
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

vhost_net: do not busy poll a virtqueue without a backend

This commit adds a backend check on the paired virtqueue in
vhost_net_busy_poll() and returns early if no backend is attached,
preventing notification updates on an unvalidated ring.

> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 2adfe3678f764..0be4981a344d2 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -566,6 +566,11 @@ static void vhost_net_busy_poll(struct vhost_net *ne=
t,
>  	if (!mutex_trylock(&vq->mutex))
>  		return;
> =20
> +	if (!vhost_vq_get_backend(vq)) {
> +		mutex_unlock(&vq->mutex);
> +		return;
> +	}

[Severity: Medium]
Does returning early here also disable busy polling on the active
virtqueue?

When only tvq has a backend and busyloop_timeout configured,
vhost_net_tx_get_vq_desc() flushes batched packets via vhost_tx_batch()
and calls vhost_net_busy_poll().  Returning early skips polling tvq as
well, leaving the NULL check in sock_has_rx_data() as dead code.

As a result, unidirectional workloads fall back to interrupt wakeups on
every drain while still paying the batch-flush, mutex trylock, and
descriptor re-check overhead.

Instead of returning early, could vhost_net_busy_poll() unlock the paired
virtqueue and skip touching it, while still polling the active virtqueue?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228140258.2907=
52-1-omermetekaya0@gmail.com?part=3D1
