Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350859;
	b=aGot8vpmCdEDwAzJ4WEVlgNkCr2aKXU6lZyfhgYz3TsKjhsQVx+erU/cr6m7uFrd8cXw
	 v+uTPGyXbJmh23Xpq10en8Tr7ClyuyIxMYS9IgHRjUP0C5IuMWgUJr+LvYLmjxF5W1qLQ
	 re7nHEjTiQUBI5bZRVokA1z2yt3IrpIytq2rCvZPme5DX+c7NX4bBNRbRuYshxaMxTAxY
	 yBzFyjQOOKOanKU6nA7hsmhigL0XimuXBTNW4C9HczisrWQsXgjdDlpP1xY7LhczEwOAN
	 WQ444sL+CK1Q1aXvEmbQeXszOpuzVp3RHg+ZBN+OakptfIILHIN5dR8xK79E5jccF/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350859;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ts+0Xy6MfXQ8pannK+vIysI+RZqrJkXN4KwP+33fAzs=;
	b=M65+nlTeTCPyvEItM3B7UWV4bEKFabohCkhtPINx2SfBBihPPzpkeifeddrj2VFcFlZ7
	 gLpPXuiBZZ7YkyBPXH/8/X78qSq9avCnk+cFGqzKD/TZVOhe/ijgI5+WnYr6693lflu8A
	 dt8RgKn1QueGuIWzQ+2NYobshdxih3XPHKixJNSlVQJKhe73D2ZNI5MUgcCS/FgZyjqcA
	 WyD/aNvo4ib36JzwOUnL5o5P3SNIpnsAPr61GRV5Qd8ZMiHUkkbBaBkeB+nGmsijsrzGH
	 u/CEJA0GnaZ0mIEZUmquDN0pmwPu+sVbzX82AZWM63pHgzZzkzwDCTHFSgz6sLxYeYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=mv9EhUsT;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A8B606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 16:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=mv9EhUsT
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xdV3t-003KcR-Pp; Tue, 15 Dec 2026 17:07:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=ts+0Xy6MfXQ8pannK+vIysI+RZqrJkXN4KwP+33fAzs=; b=mv9EhUsTeazQhlAtz1kpT0dDqh
	ECWUSFD5yUxzAuYpkn9oZy/jVsC2PNsPYsGM46s//AStIMiWd8+CX0JBLwtlsEPyT6milZZmGkdsy
	CphjS2wUGLk3tecnlDqE20NcKrLLuzIM9KhvuSsXbxIFDGt+hFEfSho+UsBd+EoRlBbSwbILMEAKC
	aEyjMATUDTJoSRCJgr3T24vCvmYhjfhH1TysYODhqr/MhgkwGtlz2URb9uCmqVa6sdj1bc4PepR+d
	6UNCLXare1p43j1CfnEM8vumEtmRMq9PSKmjbD2uLHpU18PYoZbiDNKmbqd+IFpry5/5gFhuPrxlc
	l481Vt+Q==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xdV3n-0000Of-W5; Tue, 15 Dec 2026 17:07:28 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xdV3Z-005hKP-Fy;
	Tue, 15 Dec 2026 17:07:13 +0100
Message-ID: <e404fb2a-66b0-4dd8-a343-c8fbaef81bb5@rbox.co>
Date: Tue, 15 Dec 2026 17:07:12 +0100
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
From: Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net 0/4] vsock: fix loopback ns local-mode SEQPACKET
 permission
To: netdev-bot+sinfo@kernel.org
Cc: Stefano Garzarella <sgarzare@redhat.com>,
 Bobby Eshleman <bobbyeshleman@meta.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 "Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <179735053872.3294.17481028953847557399@kernel.org>
Content-Language: pl-PL, en-GB
In-Reply-To: <179735053872.3294.17481028953847557399@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 17:02, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

Found during review. See
https://lore.kernel.org/netdev/170b397a-0ccb-43d0-9405-a496f873309d@rbox.co/

