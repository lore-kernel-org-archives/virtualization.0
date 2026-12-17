Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543347;
	b=U1gzesg2PjlLN3Btu4IAgCHG6tOqZSy1aEapIU7RQG9PenyWYN98aRvU6sVF0qnsZmtM
	 svg7H8r3ScoSdO7rDIG2AINEqvpnN1Ipra6l0ZJaGheaSc23IyxSWM0L7v8TomWwgWmT8
	 EbEUmqRcPyQOt6VlAhw37IExrdhhhPksNL41i9ZjRbQsTYKgWYW6Kze3q2RKdS3Ef8lpR
	 jiMwdSlhAWonAQEEmvluNKj9YvVj3NQxaxIRNFJq35pqFicDsh/qhPHxKudVUvYXKkabq
	 SnSCvEPEiuNeWDjp8Zat3sqKNNojGXm7fQxU0rfx0gKzB9PfaNGFDkdsS0rDkpmjmsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3jzJM3b80QxbNyT1+nPySAYNz2rV/78eE1nfwiZM+1w=;
	b=cVT5U/knICsU9JKBwW6ayBVa7s+xolwJ5An98Ej40FnnUNLLE/te3AAJlaJKZl1I7xwd
	 OuIh2qI8v0IAdB/BO5V+ZUfgVzHXU/Fn5zQZ9D/vYHUpfskfF1zZf/tb4mklYWIQibHBJ
	 A3RJyxsZ9bSbeJFD6SL3fpWUcA9D4NvLUP3Z9RbIfN+eLhMaIivx+xSN2DiEf1vH5v0+O
	 kdk1n2rgzZKH/HDZj4dNbDARDeiZSTEPZrmWbBargxxXOebQ/3DPahpq58dRi1AXwLtSF
	 aBWAB27F+O2r0uBsZgHDUOSM0BFKG7VgG9K/JSIj8Y14T4hm6Zjpkcf2oieMgOvB0jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=YUlwXJIW;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD260606A689;
	Thu, 17 Dec 2026 21:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD260606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=YUlwXJIW
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8Y-00AnFq-2o; Thu, 17 Dec 2026 22:35:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID;
	bh=3jzJM3b80QxbNyT1+nPySAYNz2rV/78eE1nfwiZM+1w=; b=YUlwXJIWSVIy7ARCWIT/HinR2N
	zsfGs2jM/C9IMJ6XnJQO5p1de7EVBT9sUFux/v5xHSXfaWcy4vX1Mdc7spTSNOm4KY5lQP7Jp/pTw
	0fsxeigYx4dZ7WEqj42V7daqQW0hkQHfqgyi3i7UkIjJnn4aC92U2Lhk3yab4QhroNDjWkpSnDRI6
	aRj6vyYR6iVuTQGdJM3Ap/kEzOpLGr2VvdBdIP+KjlwmkGuQ3CY9aYjw98gdeRlkdqbbbBEUrvBn8
	DMVDA7ymFX3a0T65b/4KfrGGJuZMISz5SI9PwOmKRsJVh+XL4p7tZmmk4B1sDr6RpCTirU5dwf9VK
	euCZ7Gng==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8S-0006Fj-Ma; Thu, 17 Dec 2026 22:35:36 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xeJ8N-00DD8I-Ba;
	Thu, 17 Dec 2026 22:35:31 +0100
Message-ID: <2c9b9dd8-76aa-4a09-af9c-644c747b9433@rbox.co>
Date: Thu, 17 Dec 2026 22:35:30 +0100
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
Subject: Re: [PATCH net 2/4] selftests/vsock: parametrize
 __test_loopback_two_netns()
To: netdev-bot+sashiko@kernel.org
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, mst@redhat.com, shuah@kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>
 <179743753868.3136.16097254421691873001@kernel.org>
Content-Language: pl-PL, en-GB
From: Michal Luczaj <mhal@rbox.co>
In-Reply-To: <179743753868.3136.16097254421691873001@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 17:12, netdev-bot+sashiko@kernel.org wrote:

> [Severity: Medium]
> Is SOCK_STREAM=1 correct on every architecture this script can run on?
> 
> MIPS has its own socket type values in arch/mips/include/asm/socket.h:

Fair point. Fixed in v2.

