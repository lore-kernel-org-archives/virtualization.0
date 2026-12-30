Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658406;
	b=nOuFuQsgv+gbztkriflh3Ot5CQI1qSr946ZWUIWN3HJniWCMepVZtJYulq7q2io4Ve6+
	 XxNkLll1Pe6y0k+hQBDTLTFsn6RjeJMw0x0qGm1KevZUlmxAIs3tCk+tO4MkXdZH2bU8i
	 t2bcCt+AE1u0WM4d1sj2jimVPQTeL2GfWWH68aaQgCSpx3yeVPDIAbFW34ji+uFxLLoy3
	 ZYhvMzLKEHPaDAf5KH5Cfy21l2G9mItP0zItQavEfCLRjMMZ7+3XkCg0R17LvNEQ3PeK4
	 x3TaF4lNERfi0UFOTGjA3xvoER5T+g9xbeWKYXYb0DXfFTF4kbJhpl5Z41x/1UDiNtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=osMoqiwOVpi/mIuh9jRjCpvtT5WNrFcaE+qA2MYXCD8=;
	b=a3+00hAwpO7VcGyRyx1C2nINLbq35TCva+vqcY/Kq9PC7UZeebLPF7NOl+u9OeD/WiJe
	 hXQMA9MN71DVRim9sEtBGQMEZZnzyiQ21/Q2JUvZn9Loqqf1MPJGZDwlxmTvUsh6j7mjY
	 CAJF1rBQBWI1LyBc17A81gYBaCybw3MzH9e+wpPtZfruFt0QMyZubfXVubbVlcbJqhJFs
	 1UkaxGFMNnzp6yPLBrRgrnCkUEytjO7qzsVkSP9DtlQV7V5lTipdh0jIpW3sBVQx8gAkR
	 E+K86lyzLbInEVEeB7SsXEMZLTcu6nRXJXEjTMA/wp+Xl9ac9HJp4FnFauJnXqc1kSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f+J0hQ2/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66127606A31F;
	Wed, 30 Dec 2026 19:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+J0hQ2/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0589E1F000DB;
	Wed, 30 Dec 2026 19:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658406;
	bh=osMoqiwOVpi/mIuh9jRjCpvtT5WNrFcaE+qA2MYXCD8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=f+J0hQ2/CXJHXxrj9+CkkK1Q67k5WUhGz99aN1Pfsjp24JAdAlvkUL6WCfZGlmmcI
	 pDB2ec1U9BMNXMmS7vdkftssKSEVjugx9Fzx8WsZgjd6mVGqoQGkePA3hHDL7SnMxi
	 yEnYtGS8MT71nulVwBry2QPVBcnRmwuj52ZLPgzqaw+iLaxXeul/CZP0Q9yTwCFttJ
	 ryR1RfxAXwok1p9UKDN+4GNnIcfVOgMArIkUZIMONtHD74jqljbOIB8nFJzjwpftDn
	 hlalhmXG7aXg69/Oowxw+y3+1Mq0FbW4X9UoJDmOSnEjz3BALmhlZmuw7b324wPwpt
	 nD3MQaAGoseXA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3CF0380820F;
	Wed, 30 Dec 2026 19:20:05 +0000 (UTC)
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
Subject: Re: [PATCH net] selftests: virtio_net: check the second MAC feature
 prerequisite
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865840454.3642763.10186278266361315961.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:20:04 +0000
References: <20261226194441.1603231-1-harshit.m.mogalapalli@oracle.com>
In-Reply-To: <20261226194441.1603231-1-harshit.m.mogalapalli@oracle.com>
To: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
 xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 petrm@nvidia.com, jiri@resnulli.us, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, linux-kselftest@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 26 Dec 2026 11:44:41 -0800 you wrote:
> f_mac_test() checks h1 twice before filtering VIRTIO_NET_F_MAC on
> both interfaces. If h1 supports the feature but h2 does not, the test
> continues instead of reporting the missing prerequisite.
> 
> Check h2 in the second prerequisite check, matching the diagnostic.
> 
> Fixes: ccfaed04db5e ("selftests: virtio_net: add initial tests")
> Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
> 
> [...]

Here is the summary with links:
  - [net] selftests: virtio_net: check the second MAC feature prerequisite
    https://git.kernel.org/netdev/net/c/431785b898d0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


