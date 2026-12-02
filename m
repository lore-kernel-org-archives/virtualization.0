Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184011;
	b=Y9LqIv6LYjxQUeW/AFQ2cwi152WoZMlOqPGTgfpMckbSmNh/xTcJ2HtDzq2Y6JMFl4rj
	 8mNdpkaXnXZOrkfBVTC5sZq8InBOD7K0sEMJlmwZ97FnHrQxPnTG9a+OulW2+vvt4q81/
	 sAKuvXPqA/YLhm+NtnZofGUGaopkCk2NQaO6raagJTm9/MgfkQ18+MoIEaTsM4kA8Jbiw
	 JdaC0SVqK+XXLNIVM52Zxn8IAluZkoYPzgPC9Z5mvT5SiEpg72bbUu0srWPS+nsyOjtzM
	 AdV8vqduiOLFwT5n1enAdAd0ZvA/y9FI4SBKyIWNWDFzIiZOVpO4kC/do6qioSl0TZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=5h7s261SvoTVAqssFl2oYZPujpnUxzqmmqkTy3kBodY=;
	b=UGTCBHudtAYIhyumzX8Vpzify7X3rhRPZt2i2ZTbbVv23qTmFlO6HDt/lOG8OyqWRS2h
	 oJLRsVnqjmo7mb/4LEs7RLEGXyFTyrYu8ZkEpiwoQqxg6AzzQgk5o1CgF2TwcMGsMr/gl
	 Ff121q4Kq9lM20IXce0ovGBUazCxkBxjw6rAM1gmHa7cINfRc7wzKfrUgVpHjO2PVpQAX
	 Y9b7EHtjFWY0cQ028ipl0jZ+cxrWp1UN4jfKvl4Nfx95FSrZImlC0K0stDQftexfL7zP5
	 cGCGHopbo9sLQgXERCkQFRojbr/QrKZ2h8ifPPdVbZ2U8h20sgX5MuY+ROhRX9A6DLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOgyh2rr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01BD606A329;
	Wed,  2 Dec 2026 04:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOgyh2rr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BBEF1F000C1;
	Wed,  2 Dec 2026 04:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796184010;
	bh=5h7s261SvoTVAqssFl2oYZPujpnUxzqmmqkTy3kBodY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HOgyh2rr2mK/S8gJJVAv3PRA2oU3BUi/OaZpgetScXzJ0SE5M8CPRsnqTJNgePLmN
	 WoRbQMABVj/5PKJ/t966KZZa9YS1F8gcwZkGbDWnf9cTYEI1dIq5X1cVUZX900JYws
	 TbBCof5F/CBHhFFbxlY5qZYBdSe3Zx2VxUvM9z3/YSzx1q3yD3p9C5nYSgLAUhh97e
	 z0D0svYOOj9COj1zsYtbgbcCXYT/ZWjcQJvBFoWvQLbWJOXdoL3+NNryjSyOrf8CGf
	 jL0raEfK5+ouevw8PFxFZmJowQ6F0SLp+0T/PhytJsYmxIp5kciiGnKK7GksBDBK8Z
	 GG21WMlI1zoHg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 716E8380821E;
	Wed,  2 Dec 2026 04:00:10 +0000 (UTC)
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
Subject: Re: [PATCH net v2] vhost/vsock: annotate lockless accesses to
 guest_cid
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618400899.1171047.6829245759510363356.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 04:00:08 +0000
References: <20261129050514.1278990-1-phind.uet@gmail.com>
In-Reply-To: <20261129050514.1278990-1-phind.uet@gmail.com>
To: Nguyen Dinh Phi <phind.uet@gmail.com>
Cc: stefanha@redhat.com, sgarzare@redhat.com, bobbyeshleman@meta.com,
 mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, asias@redhat.com,
 kvm@vger.kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 29 Nov 2026 13:05:12 +0800 you wrote:
> vhost_vsock.guest_cid is written by vhost_vsock_set_cid() under
> vhost_vsock_mutex, but it is also read without that mutex in
> vhost_vsock_handle_tx_kick(), and vhost_vsock_get().
> 
> KCSAN will report data-race if we issue VHOST_VSOCK_SET_GUEST_CID
> ioctl while the device has TX traffic. For example:
> 
> [...]

Here is the summary with links:
  - [net,v2] vhost/vsock: annotate lockless accesses to guest_cid
    https://git.kernel.org/netdev/net-next/c/c68d8b4cb2e7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


