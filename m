Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394005;
	b=nvkuPszQzCxSGPSUiXkoNDCT0cDuX/tWc1l9uGfZaQBZCa98wMxd/9a4RUfhEmZjhUsH
	 p4Ei1p8UnoXqktJQhKgrkrOj+Y/VOSb6T13yLHWmXiwQ7B8QfPMm/RNDJ8RjEkBJDj603
	 ni5SiLUEwah88/Gd477s4oDp7E8jrOgMSZsRL/Oy5Jfv6/s/JlAdBJrydnsRKXjGvy3J4
	 u24BNihJvjNcW8BmECsUY6KN2cu2ZdyXBC4nzE/O8NosFXPi+GXE2xIEMRIzCd/be13jg
	 9gNxKypKRP1/vjLSAGuz+rbbBeCQlfcUfjcoSrL93mjxeSkYHZ3Pqmk+jjQlV4MR6bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394005;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=n3ZFv9Nil5mgXDmlCc3fyFSw2Exl3WPMrMl7DQWHG10=;
	b=tAjTSOVe2OSfYD8OfVNuG3k72HfveQS8riUvfEQx867l9WxPaaXRXYWbwu8jZ7Z2maps
	 nGklLDi2s6BT8mWfdPTf+qsaN4Fm04ojdVj2kxSiPchdy78QEv3+qL9p0grhmq3jqeMjF
	 tjZMam1pOMzxPOe4W6yDal1o+6Ra6waPZr5w8NATGQp04snmRhg+AmtSt1N58MDCTKiE8
	 J2ocT+XGj0edPljki3sOmkkmy1G8+TXds8fE4jsnFFmgxJBiZ+schv/qLHbhtShkWS+mv
	 eeN07T26Si0TazQ8kDuh7a1GYNXDPhB0qXDIJld+aRQqQ2jBJ31vpMLeE2nt1UlNvbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHyaZG4+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1ED1606A322;
	Fri,  4 Dec 2026 14:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHyaZG4+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6564C1F000C2;
	Fri,  4 Dec 2026 14:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394005;
	bh=n3ZFv9Nil5mgXDmlCc3fyFSw2Exl3WPMrMl7DQWHG10=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gHyaZG4+++ubTKP7JAR9fCezcdLYKG8A4fO3+4aImPEkSNPpuBvUAuGtLhUv1q38g
	 Va+UkW3lPSTt0ZdaJCTdNb81mLFn51ADhJrSdNEksbmzt8SFTeDX4iKNlsEnMflJm+
	 PE6X7TLafrjq1xlSaTI9bNlhjST/muddCRN6XvOIlE/bgrgkG4ymumFDAHneTPT+qm
	 FxL/KswuVP4jiMsmqA9krXCJw4/g8HA4yVChOVREdcrEjmCvw0fdkZ7gIEh8AaDjQg
	 wSllTdiJSPo7mUpyTTWFbHE7/3wYv1Vz54TWQjrukUtFEU0vQSoQBpN7nTUTZ7xdin
	 x90H1eBETXbmA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C2A3808236;
	Fri,  4 Dec 2026 14:20:05 +0000 (UTC)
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
Subject: Re: [PATCH net-next] MAINTAINERS: add Bobby Eshleman as vsock
 co-maintainer
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179639400415.1187341.3369666053294272778.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 14:20:04 +0000
References: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
In-Reply-To: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: sgarzare@redhat.com, stefanha@redhat.com, mst@redhat.com, kuba@kernel.org,
 pabeni@redhat.com, edumazet@kernel.org, davem@davemloft.net,
 willemb@google.com, horms@kernel.org, virtualization@lists.linux.dev,
 netdev@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 30 Nov 2026 17:22:30 -0800 you wrote:
> Add myself as a co-maintainer of VM SOCKETS (AF_VSOCK) and VIRTIO AND
> VHOST VSOCK DRIVER to further help with patch review and ongoing
> maintenance.
> 
> For context, discussed offlist with Stefano and Stefan beforehand.
> 
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> 
> [...]

Here is the summary with links:
  - [net-next] MAINTAINERS: add Bobby Eshleman as vsock co-maintainer
    https://git.kernel.org/netdev/net/c/e9d78fc6741a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


