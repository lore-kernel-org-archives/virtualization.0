Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796527209;
	b=2b2JDvbcVDPYH7nqdmpMC30zsFzMEXu+O9jqP67DewckA6HIUIOB550ELXY4gAFQEGqF
	 jNFlmMbq682OAmBrhXBId5zaHolPEG8WjX3G6wqBXAdRSewxOiyCPTZRjfIINJu8YwMEC
	 dyGm7AkSDqjQt/avPEGC7LkucsLPj70gc1H/PoXS91apBA4gMopTllayRctgE+mis0seb
	 eQ/x36Axg84ap8tz+uI9fi0v9efyTRkZ4VaUYW+mONR+Wy7wKlod3NmiwuMGq4KxpL4hZ
	 IOe06rajJA5Zkz5ZpGtN0aoXanGlphAXNxqmV1oWWcsMgc6ClRoGmwo9JDC17JsCktQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6eCo5zOtP4n2YLvnUG3YQrOfAp0azQfUuff/mbj+KU0=;
	b=Ik3l1o3m+dIRRYTG0uCoUN0+1Uf6TuXecEX6H6m8zWYc2qrhweBEL2mC8t9vq67Nbcsn
	 S1YK4foHnMOm4Qkl7/0OPpEq0fSa0ZgJ1d/QbK2h2nePCZiQbbs/2IVSPNUsUYz/BBVJ2
	 +iCUBw310c+yUUQYqfyRqrkHyxDQ6AG2VjRmgEKtQCGxcE6EXBX5rVN8mmANo6uebWUY1
	 N5OPSvub+nA7dEUGWnpTz1AghzR/4V4/9BPd+q88JhZmNxpyCuNscpJBZumPpElbqCuk+
	 cs/iCDNyNDlJQpatUOQ2Tfn1HFd1FOgkKIVUyx5oCG4YNDluTQsbynzMXnEKPEVYzhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5fEXEsS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A08B606A31F;
	Sun,  6 Dec 2026 03:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5fEXEsS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2466D1F00A12;
	Sun,  6 Dec 2026 03:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796527209;
	bh=6eCo5zOtP4n2YLvnUG3YQrOfAp0azQfUuff/mbj+KU0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=X5fEXEsS0jCcSBD1ECiXGit/cgVprJO5MQOJjCzeHF8yx8FY4jeDa3VhHRyql542Y
	 yBnxUH1nTZL/XR5Z3v/I8nqcOOp1oqsvldMovQvg4/TzKw2n6dLjRrD9Xed+SO3zg9
	 zNAhyXleWyiOb/T3ygruB68SEYaxeS0jopjPmNH1bYfJStjS1LAHHSgcd3KvWaThQq
	 ZhUjsV+9RD3kXPP9jc9isFFk1J7xPrmYq/xFYnEZvoy/Akbp79Ba3A3yL/iIEDpVkQ
	 sAAdg9IYRy5lzOSQWdOWAQf4MTXrV6ySlpt+DQKvkic/0Ssfj2BHuNzboZW+lWIw/h
	 ENX01pEBl+H+g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CBF03808236;
	Sun,  6 Dec 2026 03:20:09 +0000 (UTC)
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
Subject: Re: [PATCH net v3] vsock: only undo SS_CONNECTING when connect()
 fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179652720765.2462900.1780100258302866038.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 03:20:07 +0000
References: <20261130-vsock-connect-close-v3-1-7a9abc4e3474@meta.com>
In-Reply-To: <20261130-vsock-connect-close-v3-1-7a9abc4e3474@meta.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: sgarzare@redhat.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, georgezhang@vmware.com,
 acking@vmware.com, dtor@vmware.com, willemb@google.com,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, kylebot@openai.com, mhal@rbox.co

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 16:52:53 -0800 you wrote:
> vsock_connect() sleeps with the socket unlocked. Meanwhile the transport
> can complete the handshake, setting sock->state to SS_CONNECTED, and then
> reset the connection, e.g. in vhost_vsock_reset_orphans(),
> virtio_vsock_reset_sock() or vmci_transport_handle_detach(). When
> connect() gets the lock back, it finds sk_err set and moves the socket
> back to SS_UNCONNECTED. Userspace can then connect() the socket again,
> and a connect() to a CID on another transport makes
> vsock_assign_transport() release the transport the socket was connected
> on.
> 
> [...]

Here is the summary with links:
  - [net,v3] vsock: only undo SS_CONNECTING when connect() fails
    https://git.kernel.org/netdev/net/c/a2966c7be52f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


