Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837280;
	b=zaZMMgUUCMKEXgcc7IrcxmFiAPU74YpciDsueRy16POo2NolRtWX5FBVQJVi0SPCgkEP
	 kuENRZftyCBDmedAvbwkuKG2weKGzE8W5ZZw4pR0UGnCT6UbveFE/Ze+84sRld7s8QyCY
	 aECmErZdDoDw9x3yREnLM7Z0XjvAk/r28BvS9PRTGjAMQr/HGBwfptqPR2oG4mKrxgpnL
	 bOZN307N/P0vUAV3Yl7VPeJAQG8OU3OGl15d1Q6SJjkMlI6uO2UvpY+jvZLdxgQ1z7jCm
	 86djJ9XSPZlrbgEkujIf1PT+y4U/nO64LyH5dj8XtUIY4udUXOMXZnw/0DoiWYQnuHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837280;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Y+joF8+EltBo8LqV84RmRpxT3rBv24m1MCLT+xDvNU4=;
	b=wRUdvDrOpPVWt/E93SIFbIW68pxr2dz1u+ZYi4QuHn2LHEdzvntPzJBTNIPluBTBMX/e
	 ve4AFyQGv106XXV0twl2p2M2XDqFc1bp05/EE84TozVtFpfsMknzr1aPkZktsdS9FaGr+
	 WV7C4U813yS4YW2qdLSRi9Ke9Nk2cqtJVJLpjcn5Fg29EfJyQURLOwghQ4dP++awevZ/C
	 NhzPS0Tbzt3CwtksJP9Wauvwuf4ALRH2e1n3KF75yMJWxgMNL3f2FI/E5oePxmSJfgHfN
	 ru1lqUgQHJ5YQvJ1IG4gajgsVUaoQ0GWdEyzaL/01OC3RZxfHNt6+MR3BG4dF7BCNgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=jIl0mC7U;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668D2606A31D
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 17:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 668D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=jIl0mC7U
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xbLS9-002HVY-0E; Wed, 09 Dec 2026 18:27:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=Y+joF8+EltBo8LqV84RmRpxT3rBv24m1MCLT+xDvNU4=; b=jIl0mC7UpRPYBTUG74qLWN+vE2
	1B7+RjUHFwUAveJUyK+8yyPYY99NmO5YFFI0VgVx6j7gs0P30WJt12fe5yPzZ8u3RC+l0ACoTR9FL
	Z1V6OyGNP78OdfcA5MGK8n3/XFxuLl6DR++NwtBwYaHgDWkwfVTTSN9ChfUM/ciGdkfGMO3KZ5coi
	cG9ZRuWAbrCZfgmJTP56u0pMKEtfYrfNQtfnS40Ut3AxwegjbB4V25jjydElLx1p0W/DDnJylG8J4
	gZ0gCK7CrEZYeTC9ZRqwQB2Zq29Jpl7GyI+SaoEToyCyeD5PXQ+wYaTsBTn1SkeS2vV/trymbNQtL
	g9YnI36Q==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xbLRs-0006Vo-7E; Wed, 09 Dec 2026 18:27:24 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xbLRp-0018UQ-E1;
	Wed, 09 Dec 2026 18:27:21 +0100
Message-ID: <d7e3373f-6ac4-4b86-9c7d-c34c75cd1a47@rbox.co>
Date: Wed, 9 Dec 2026 18:27:20 +0100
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
Subject: Re: [PATCH net 1/2] vsock: clamp SIOCINQ count to INT_MAX
To: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>, sgarzare@redhat.com
Cc: bobbyeshleman@meta.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 arseny.krasnov@kaspersky.com, yudai@ikotaslabs.com, satoki@ikotaslabs.com
References: <cover.1796693971.git.ryosuke@ikotaslabs.com>
 <d3c53e7f6bab7d0c42d2874da22d2a9bd1407bbf.1796693971.git.ryosuke@ikotaslabs.com>
Content-Language: pl-PL, en-GB
In-Reply-To: <d3c53e7f6bab7d0c42d2874da22d2a9bd1407bbf.1796693971.git.ryosuke@ikotaslabs.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 22:31, Ryosuke Iwahashi wrote:
> In vsock_do_ioctl(), the SIOCINQ handler stores the s64 result of
> vsock_stream_has_data() in a local ssize_t and writes it to a userspace
> int with put_user(). When more than INT_MAX bytes are queued, put_user()
> narrows and wraps the value. On 32-bit architectures, ssize_t is also
> narrower than s64.
> 
> Keep the count in an s64, preserve negative error handling, and clamp
> non-negative values to INT_MAX before calling put_user().

Hi, are you sure you're fixing the root cause? This seems related to [1]
which remains unfixed, as pointed out by Stefano [2].

[1]
https://lore.kernel.org/netdev/523A8D3C-F4D9-43DD-A3A6-01C9EC335656@doyensec.com/
[2] https://lore.kernel.org/netdev/acuKUpZQq6z1DY_n@sgarzare-redhat/

thanks,
Michal

