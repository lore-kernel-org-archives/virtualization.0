Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825406;
	b=AuyCslsfcvrD8fXDL6vljH5XDx8R1B+ymRO89rYJF/6BBLIp29sajJq2kMJC/k7pc26F
	 x+rLKRM42LrlhGlTv7sXufj/9SjiV3dZIzFxaUe3uaAOR9Q14tnZBM9w0V6q1RIUj4GOu
	 o6VEHAdrS2ZHxOZG19OMWUKd3z4E15KKmeOwy1RHSxmYd7OJOGpl9XKOi4580vQTQkroW
	 Nrccqjft+u6UDpRjGkllnGE0TXwBuBgTbIPCTsd3nhX1+twjmkbpCagIeHXb2DONp8bnG
	 hRtRKqZ67LzAIfiyX3VBPYgC6qf3bF9j/GpFJVz7Cnl0u1VRZUJfUw/160lrLTtaNXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=VEnnclqRpJXdZyoSTE6VQ8MvrmhsoKKoUGMmDPsmI94=;
	b=mtQwERtD4kFM6Cw5JORZa3xaOvk4PhIvMXkLnL7qbRWZlK6G/dM7yJlrK/jW2ZYKVcnh
	 dgnHqi4KkBMg3lnCsUm7eNQidX+KXBJwOBJeqn+aqGNL8hKWXIOVwFZGTk5XEwyyCWhva
	 wPeTiN67x01KPKBjpX/XbLODwYIrdcsHGJ8nGNG+ZZnfwuPiuJtTv0C8fqWGEOpSUd/1U
	 m8/L5QighAIHyDukriMXQggowRSZyaeyUotUXEjQOxS0N0VEjWjRdBv3Q9jkJkreovXdH
	 2/b3I3r0wRWoRg5leAkBrX/SjDxjSnh9QNjsyY3H8hNRpAtkEsYOLI2kGzlg7otugiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyjX1sLu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4B2606A32D;
	Wed,  9 Dec 2026 14:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyjX1sLu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23DA1F00936;
	Wed,  9 Dec 2026 14:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825405;
	bh=VEnnclqRpJXdZyoSTE6VQ8MvrmhsoKKoUGMmDPsmI94=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RyjX1sLu/dKJktKhIhHZMhrupZ6F3TLRRG0mIOAXEwNWDQrf6SlbYT/858wjdGszx
	 GS+YKhwyt8p5AgLFLsajmw4FV6QTlawGHbNJMyWkpMnnSfHkYXfjCMPyHQzsNAID5X
	 x56nG69+XsATSlsRQVSCs7MvFwPvoi2kGoMiEUogBV4CxemXkF06nGmO9wOe9mHq+u
	 ChJi8/6wS0PXytsnDtQLvOC0t9SKjV7gcKl2C7YZvs4va2IcKootO84kleJhMiNz7A
	 qfTX8n+5l39+2QiQhOVHS3kCOYOV1n18cTqqwEVxmx1KDtxX8bC9XMGYeBWItK57nt
	 zihkTaPhtWe+Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96F663809A0D;
	Wed,  9 Dec 2026 14:10:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: update RX queue kobjects during device
 unregistration
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179682540441.1908403.6631872461110079450.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 14:10:04 +0000
References: <20261202102744.31020-1-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261202102744.31020-1-yanhaishuang@cmss.chinamobile.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 kuniyu@google.com, sdf@fomichev.me, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, qmo@kernel.org,
 mkarsten@uwaterloo.ca, mst@redhat.com, jasowangio@gmail.com,
 xuanzhuo@linux.alibaba.com, eperezma@redhat.com,
 virtualization@lists.linux.dev, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  2 Dec 2026 02:27:44 -0800 you wrote:
> When unregister_netdevice_many_notify() sets NETREG_UNREGISTERING and
> calls dev_xdp_uninstall(), a driver that shrinks real_num_rx_queues
> (such as virtio_net) hits netif_set_real_num_rx_queues(). Because it
> only checks NETREG_REGISTERED, it skips net_rx_queue_update_kobjects()
> while still lowering dev->real_num_rx_queues. remove_queue_kobjects()
> then leaks the extra RX queue kobjects and their netdev references,
> hanging unregister with "waiting for eth0 to become free. Usage count
> = 2".
> 
> [...]

Here is the summary with links:
  - [net,v2] net: update RX queue kobjects during device unregistration
    https://git.kernel.org/netdev/net/c/39938b43216c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


