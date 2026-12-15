Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350400;
	b=YK4fbkbMsBJOIRV1FcL/d/Kjj3Fwy5rUJBnV2wBPRbWRXkQWRmff+kDqa5xrX/NN4WHw
	 9jVDHGy0FSROPlXcGrLDPV5npBzJlu8Cnu/KbmCTJd5RXN7nq+2x4KMRW3i1KLhKOxAAA
	 EQTQwgci9bxp4zZNd+fmql+CuWgTkXiTiU/O3qivUpImFDUD3Q51jXLLFX6faOud3/VMJ
	 0jBVVnSOVMkkJW+kVxLXMJrhywxW0P8f5TgoeUxg0Lc0bIXbaGxIqbJwnHDKKby57RafQ
	 0v6+xoxPOmlkrOGFiz6Qv6XiwofmLX8taptP7bQU3otFe2pTXFRe70QmCt1lwrG9kHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350400;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+y5BZ8s6HOA9WG3rbQi5NKToxK7p92wWdUBVrA7ja2A=;
	b=sqDBYme9IO+ojX9oZmLTtyikogAD8nrtzETz2+BNNRsWvJb+kxAPVoZThFCZLAhQShNG
	 mv+MXyiTQHZmAOAfT3ay/9KoU/OMpt5r7hDrriv0kOWetiPC5VifYD9XN4clDnaOwNsZ/
	 5DC/8mg5vWPpo/T8L9kgJp+1lg3dwf5EcIwNOKvvuGSUONTvC5EW+WtSxbfDVhakGRDo3
	 Ghe97UWfJaRrfsIfaRii/8dD8R8g50ncFC5yb7xxF+YNAgP1u7NyRqGHL+W02Vi9WyntD
	 Yj+aLzca3roALnpgEt4EnOFjHcLJ7caKBsKimf71VWzYrJMjgTshtMheu4kJt46DKZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=lnVzIvab;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3622B606A31F;
	Tue, 15 Dec 2026 16:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3622B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=lnVzIvab
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xdUwY-003JLu-DQ; Tue, 15 Dec 2026 16:59:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID;
	bh=+y5BZ8s6HOA9WG3rbQi5NKToxK7p92wWdUBVrA7ja2A=; b=lnVzIvabOk6NVdvnT7BFglr4ea
	VQobK2Af2WkMqWG1V5IvfTN/SYySX4aA+0vPhoYGC+G5sE6W265YaiiWIoC+6kmGm8Gq5R7i6QMfE
	nQ+rukLfpDvwIi140jWnfC1Fr2EQZkh67/Ta0v7g2126pnr+EzkSGUA07c2L+Ic2NZuZm2HCPL3d2
	T3wS01yfe+V/4eq2ID5gzxFRxt2ldjQW00RyTAkdnqIqYKyNQNX2FUtuHndF9PkKZuu2wM57NMmwh
	BUfbUgIPiBgsW7kvYfn6+3Isr5qktHR5UwYVBdi8AU/WWvIBFcbECz3kOp7Lgr9aN1uG2PwI5H/b7
	kUMunG/Q==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xdUwN-0007ua-Uz; Tue, 15 Dec 2026 16:59:48 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xdUwH-005fnm-My;
	Tue, 15 Dec 2026 16:59:41 +0100
Message-ID: <93654266-4d33-4189-a96d-2445c7a061b2@rbox.co>
Date: Tue, 15 Dec 2026 16:59:40 +0100
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] vhost/vsock: do not use SS_UNCONNECTED for sk_state
 in reset_orphans
To: Bobby Eshleman <bobbyeshleman@meta.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>, "Michael S. Tsirkin"
 <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 "David S. Miller" <davem@davemloft.net>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
References: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
Content-Language: pl-PL, en-GB
From: Michal Luczaj <mhal@rbox.co>
In-Reply-To: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 03:47, Bobby Eshleman wrote:
> Commit 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
> intended to change SS_UNCONNECTED to TCP_CLOSE, but missed
> vhost_vsock_reset_orphans(), which still sets sk_state to
> SS_UNCONNECTED. That value is 1, i.e. TCP_ESTABLISHED.
> 
> Set sk_state to TCP_CLOSE. Like other cases of the peer going away
> (e.g., RST), recv() now returns EOF instead of -ECONNRESET.

Right :)
https://lore.kernel.org/netdev/20261112-transport-reset-state-fix-v1-1-5698375f52a9@rbox.co/

Note Stefano's R-b. I don't know, but maybe you can carry it here.

> Fixes: 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
> ---
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> ---
Something went wrong with ---?

But anyway
Reviewed-by: Michal Luczaj <mhal@rbox.co>

Thanks

