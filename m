Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974014;
	b=QjVeUygyTctciiLoRRhJFdudo+4hcvTT+WHs0eWugoLm1bp36L4ATUc1k2PcJ/cX9sWf
	 bRBMWyTKIBDJicAUC/LdC0QbQaE1dyf4JM36pnmGTZqHXqT7eoaMwG1vEuCLjxiti+5cj
	 rlkXY4NnVMGMTJHMvHS1Mf9dIGufCbVC9bity5+LpiRsDLNPVPEJaXEaN7Zclx6GXWBPQ
	 G3Yiyfw7v1X+PIxeEWMioathzByfJ1cxBLXK/dxy71YvKgi5BekHCwG7yW5c85jN3fUQv
	 wAynMaWkAkJ21h+FGh0iHDzzuJ0Fg3pcIO7IG5+tEK6I94y+NwddOFCNU9QuP8yYo6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974014;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=naCRhfWh5pWm5ihb85SOYrBvms7Pq209kRNlxM+RrYw=;
	b=w/Z+3NjMSCA1RfThOjNlfQv96YW1k+ccWqNUyqrRnhUfVDENj92IUjOBxUAbLbIwTaU5
	 dyl6zFhgkSng9q5vWkVAeoPTPCHiD9ng9+NCzjfmlAB1RommotE44oSGZ7TQWCWu2dq5Y
	 a7BSeJbn7r44EBRJi/A3Gf1rCHynNci4jRQMN1CA0J3PM6/ffU70PKVUeaxccT/eIU9Z3
	 be/9k6wbV4DlHqXamCKU1HOsb/lnidQxwVpTzBrd/CU52/y0wWObX1UpRvK2bXBMqIX9Z
	 LgRmUfbefozEhSZVKTyzp0H0plO7gGqv6/tBb5RXi452wELbxvJH2XbRyNYZogDXZlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbvph5UY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D8D606A692;
	Sun, 29 Nov 2026 17:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbvph5UY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E99321F0089C;
	Sun, 29 Nov 2026 17:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795974014;
	bh=naCRhfWh5pWm5ihb85SOYrBvms7Pq209kRNlxM+RrYw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Kbvph5UY4LllCZqXZdo0oT5Jzd/XIhbGZJ0j0gamntrAr84px0QtdG3m0haZZTLbC
	 UGkAJg5lvI4DbN2u1Sj8McMGBOOPzkxCpCpc+H4AJvr9ZQq6lO2a8vbVsW6sXmHQYS
	 OTT11geGu/IBIjDIK4C+tNb6uSZER2vNHg1rafQbkbBWyv6oth593svWATu1AusWAl
	 4pnAXa8GPQzlNSyDFhtC3KIAlvOU5bv5h45a4qR3TIH2/atTowgY0asYh28+CVPIjl
	 yDQw1KdftwKzihimShdS/B/mMskS5IBb19WAZ2iZ26pWZPmwI0MXP/X4AtOZV61VG3
	 YiRyt1PsaRpAA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id DDC3B392B1FE;
	Sun, 29 Nov 2026 17:40:13 +0000 (UTC)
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
Subject: Re: [PATCH net-next] virtio_net: use page_private() accessors for the
 big-packets page chain
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179597401249.2373400.18424223298584537734.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 17:40:12 +0000
References: <20261123192220.4013325-1-nilayvaish@google.com>
In-Reply-To: <20261123192220.4013325-1-nilayvaish@google.com>
To: Nilay Vaish <nilayvaish@google.com>
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
 xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, virtualization@lists.linux.dev

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 11:22:20 -0800 you wrote:
> Big packets mode chains its receive pages through page->private, reading
> and writing the field directly.
> 
> struct page is being shrunk as part of the memdesc work, and its private
> field is one of those that will move. Direct users have to go through
> the accessors before that can happen.
> 
> [...]

Here is the summary with links:
  - [net-next] virtio_net: use page_private() accessors for the big-packets page chain
    https://git.kernel.org/netdev/net-next/c/845106e1c36d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


