Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532006;
	b=En4ozW+IRe0kq0y8bpumQPwRM+nHR4OZ79VqiYrperNgX2NJ6zc4wEKhz5qqRbenAORu
	 Kriq6XVs3rcoF6SWIUznVfT857R3MpvyZh+52373YKUZtODMLXfTd7bs8ie1tEbkppgBr
	 fn3CyspUcytkGJWOx5CbhInyWhnuq2Qzo5bga7qhJv0EgZ1CX+533B5mpIvoYtwVy+xsE
	 h7Ex8rdOsKpRqTL8EDYoPcMBH/rHvWWl1EdpT5wXYivh9bhFqYwTuTtYCOMgM1baDk70q
	 +8YGcDJ9GQmqulSdFERH6a+nBzZCygQ3BaNJ827yws7czyz6fB0CNQ3DvqxCrBTaGRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=3J99aOpEdhc/kN46NXHnXy9sdfDey+P++nXSCUpnk7k=;
	b=32jThmlpgJz6zQ95Dr6R6KZ6khV/U4/ZkzUS55vV/WqzE6kNWcMM2nrT/kscrCMqJvFF
	 UeFCQuJVlUPNV7VE/RlA1Zqtv9EfEW92PI9r4YJ+wIw3c8JcqBotmqfN++xdQApnxaK6r
	 0kp7PKmpS/9GCIrArrDU5U6Okf5QFxYk9Ed7/RAAaT4ECP31yklelP2q/6t0euDe2hkmT
	 /0Fqg8IHL/27R5fOCFZGHIjEQ8us1vOhxQSQNv7K/sMMYJSINfZMZCQJje065D82GufIZ
	 sK9ulClLby8vDWSKo0k4CYUDtIoVrU++lA+uuNqTap2iqTBYeCbxOd33uE3AISgmlyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/BEL6yB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0184606A321;
	Sun,  6 Dec 2026 04:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/BEL6yB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 297E11F0093B;
	Sun,  6 Dec 2026 04:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796532006;
	bh=3J99aOpEdhc/kN46NXHnXy9sdfDey+P++nXSCUpnk7k=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=W/BEL6yBnz9y35RYrOYWt3SoeKN4JT+UoywPLGzk3ool244ZXKzn3Fznnje6rtuGm
	 158Csjox9gzwWEJ8teFEf6/WGa+AnHyqe5t7Z74xsOkGeBRpE1D9l68/VPY8iKNbzZ
	 ygus37F0aUCKDEHu8L/4aZe0Y2l4RuEvdT0KtyHjCD5JkpcBCNtpQwp3ffeJaEWFRE
	 FlQg1IMWquTbXMH3rUg1r/ldECPcn/NO8vVbrdSM51pOnMrUS9l+qXIcavKd5oikQ/
	 +bmaj1YvNGMbpYljc5WEXwanfrqmoA4rMiGdbwhxJkXJBDFaUdiLf8A/NWgK5//Ql6
	 naGv0+U56Q5eg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB743808236;
	Sun,  6 Dec 2026 04:40:06 +0000 (UTC)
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
Subject: Re: [PATCH net] vsock/bpf: do not count psock->ingress_skb as data to
 read
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179653200491.2482135.18152222478476070565.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 04:40:04 +0000
References: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
In-Reply-To: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
To: Jerome Mohm <jrmmhm.kernel@eldare.de>
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, mst@redhat.com, ast@kernel.org, mhal@rbox.co,
 linux-kernel@vger.kernel.org, virtualization@lists.linux.dev,
 netdev@vger.kernel.org, bpf@vger.kernel.org, sashiko-bot@kernel.org,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 01 Dec 2026 09:32:33 +0100 you wrote:
> From: Jerome Mohm <jrmmhm.kernel@eldare.de>
> 
> A blocking recv() on a vsock socket in a sockmap can keep sleeping
> after its data has become readable, until its timeout or a signal.
> 
> vsock_sk_has_data() counts skbs in psock->ingress_skb, which recvmsg
> cannot read. With skbs only there, vsock_bpf_recvmsg() falls back to
> __vsock_recvmsg(), which waits for transport data and never looks at
> ingress_msg, where a verdict program puts the data. This happens when
> the socket is the target of an egress redirect and its peer does not
> read: the socket's own data queues behind the redirected skbs.
> 
> [...]

Here is the summary with links:
  - [net] vsock/bpf: do not count psock->ingress_skb as data to read
    https://git.kernel.org/netdev/net/c/68ece668d3d2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


