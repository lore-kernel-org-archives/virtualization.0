Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543610;
	b=UmYOjMZ5PnficttN+F/7t9jCDW1dRksdkRy+j8kLZrCyPnaZMH84ZtdeOm7sjzTljtqO
	 i9YvQ+eZxzhfYcyFh3A1zy73mu39+iDo+LikFzoOz0U8CJfyouZmUZc7rffeNuLD+1P/d
	 wev40+ZqidY1xHD6Y01Z4wMar18fnCpxtI71XoMmoT1PANF5kO2gBIycscDpiV8WRzS4l
	 FmtHC/2uO+PoVF07q1Gg8UOTp+7yPsCEeZTVMX3vn92e4tu+K96OBUKhyKA4eW2R8hjfy
	 iglr98O3m5UK83+48i2GYckIZykqYfKZFQ4PJ1RT4ydvD2Vle1Uqb8rFHOyMpfEnDVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543610;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hBc4G2nIGRemsXyeWBZZYbRnaoGp6JpYU34WHZM2sjA=;
	b=iPMlGNCUT2T7clYVgvRJyegvPeJGy3flWkcVr7JWzPk4F0TBWPj1dleaqjcdza4jEe9w
	 ZJvlPF0Vsk+SEzzpuKY+oeZq5rD8bEMKhGjsChxDBDnLPTH/XKkouU4tYnxjtc31Wvhst
	 Y6oc5QBL579VHNXubjIn7eqxwG/y17GNMa1g7tY9tXbhqQygeU2WDDPsEp0sLakp4EeSE
	 L0fT5y0KksNTr2m7DeqGAAL1gjy2s0gTMlkbx3X9ohSi65ZpU2ItvWsjG++ull4QEjnQb
	 ZzV0LB8gICMnSx0BNtYoMuVqsb92JnecxJMsG9k+IK7CZmqpOpqWspsrYGzQRgAR88g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWTj3Jy4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244D3606A337;
	Thu, 17 Dec 2026 21:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWTj3Jy4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2F4A1F000D9;
	Thu, 17 Dec 2026 21:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543610;
	bh=hBc4G2nIGRemsXyeWBZZYbRnaoGp6JpYU34WHZM2sjA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gWTj3Jy4Eilb/twqLF6pA3/NNp0SwuLqk38UDmrSpQ+Jv8Whe71EcpuRSF/OjVZnl
	 CIqMf8wHlrmWkMu8TuzYu4Lrg8XABg+gFaHTX6G8SNZ+et6rZ7QPHBDY3ByXM1eUgy
	 Oixc6xkevyG9arhB4jEV71LBje21SWYxjhYoUPHE+STPMhGcTSwMLCGz86khNF78tb
	 hsYMAXpJwo2L09yPOnxjuR9LQItHkF7hYcTS7XZ8fdEoGpIhWTX0s4wDCGxnOiafi4
	 EpUNX7p/ox0m2qgzf9GIU8Cwgo5OmG9xu7AX0mVSRXth/cL25gP8xDqbNPX7pLPHFq
	 fCKXLMF4IBTzA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9DBA380823D;
	Thu, 17 Dec 2026 21:40:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v9 0/3] vsock/virtio: reduce RX per-packet socket
 overhead
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179754360848.728182.17637544485756465678.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 21:40:08 +0000
References: <20261211025655.17892-1-physicalmtea@gmail.com>
In-Reply-To: <20261211025655.17892-1-physicalmtea@gmail.com>
To: Jia Jia <physicalmtea@gmail.com>
Cc: sgarzare@redhat.com, bobbyeshleman@gmail.com, mst@redhat.com,
 jasowangio@gmail.com, eperezma@redhat.com, xuanzhuo@linux.alibaba.com,
 stefanha@redhat.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 11 Dec 2026 02:56:52 +0000 you wrote:
> This series reduces per-packet socket overhead in the virtio-vsock RX
> worker.
> 
> Patch 1 separates socket lookup from processing under the socket lock.
> 
> Patch 2 factors out connected socket matching for reuse by the batching
> path.
> 
> [...]

Here is the summary with links:
  - [net-next,v9,1/3] vsock/virtio: split socket lookup from locked RX processing
    https://git.kernel.org/netdev/net-next/c/9de95889516a
  - [net-next,v9,2/3] vsock: factor out connected socket matching
    https://git.kernel.org/netdev/net-next/c/c64c82a5c349
  - [net-next,v9,3/3] vsock/virtio: amortize RX socket locking for stream packets
    https://git.kernel.org/netdev/net-next/c/164ac8691768

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


