Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507810;
	b=uD/YR/EZjyDaCq5y5KeJ2py7Zt5+cXvhD+dHBGKQ9vVCVSwAuQUMe/3tX2gLsJLERpuV
	 hvl1v9lHeJHACdYTFBujxl5uy5x3IJK03BT4xxGrwKyFQ8FIkecOx0ISLCKrxUP1m+Xio
	 dEchKWv/XWhstrfplGaGHVHUTNdLdkwnwn29Newu+1T1KrTbuGcWAhNITbkQAe03cCGDA
	 Vt9jBN0ziY+FquOiOhmI9n7ZPWuv838XVwU1O7n3KWsAZMZTD7Svy2efPIrlJI1lvtLJm
	 3xT9wI0fhZS8I63MpS6J3HjQMLlkDYh8yq48zTFc1yEgFcSALOS480t4mvd8o+QUfug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507810;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+cMthVNnq0Cu/VouMDzdHbO414IJO27ogZ6CMwSA3f8=;
	b=hAqmC2EZGivCD0n/oeEJ0t5Y7BzigKW2XUeqs7p1K6mFj5o3bnUdM89Y59pmJ6+fBkTF
	 FLsOlZk7cioU6fElsvUlFK0r/bLMFxhJqujL68aZYJHIwY3vFShFKOGTu16u5tDsh2RBk
	 Mwhw+rghxY5d24YN214g4OCviRBo/nYrCp+FdIwa8p0XxX+mB6N2pFUIwVS8eejVBMJ8B
	 kJn0M4j4zSh+gjsTxzMbpM53e2dkDh6FSz38TMkTQ81t/9N04EwI5O9vdaYFlFNqNzfrz
	 vZ/w3EMDjGjKf45ZfbAdmJh79cn6LmXGXcy1/xEqoqCbczFK98rA0JwXbvOELxpVcEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JZbGb/r3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662F6606A31F;
	Tue, 29 Dec 2026 01:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZbGb/r3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087801F000DA;
	Tue, 29 Dec 2026 01:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507810;
	bh=+cMthVNnq0Cu/VouMDzdHbO414IJO27ogZ6CMwSA3f8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=JZbGb/r3KfkE+qbeMRmz2go01qNS55Jh+igxXc8BJMAD+YkmPiCuxHPbyejTON3q/
	 VudUiRMDZayodTv+trw6LI0PXtPFzflwGLe+SG1Kc3y6WDdIx5riacI67f/bMVc/Ht
	 S4lizJATquAMZhbakatogk6HdC9PAeA3eSqCg77cHdQ8ShQOSCo9UwArMBXJvNTdAx
	 ncyX/Kar8OpAWv9mTQl/kGavx+nDTv0x/Z3iVIV92LYC/eE8NDWi+ciswVcejf/3tZ
	 fbXm3VdE52991FYYA2wYcTbhWHgFD4gp1KYx3rTPgaVGdGUYEeR7J4CMbHWWeNrFiJ
	 aWbVA/t6AartQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3C38393106A;
	Tue, 29 Dec 2026 01:30:09 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/5] vsock: fix loopback ns local-mode SEQPACKET
 permission
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850780853.2102887.7845437137889924077.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 01:30:08 +0000
References: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
In-Reply-To: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
To: Michal Luczaj <mhal@rbox.co>
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, mst@redhat.com, shuah@kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 22:33:44 +0100 you wrote:
> Local-mode same-ns loopback SEQPACKET should be allowed.
> 
> Extend vsock/vmtest.sh to check SEQPACKET connectivity as well.
> 
> Stefano, Bobby, I wasn't sure if you'd be okay with the v2 approach in
> "selftests/vsock: parametrize __test_loopback_two_netns()", so I didn't
> carry some of your R-b. Please take a look.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/5] vsock: allow SEQPACKET for local-mode same-ns loopback
    https://git.kernel.org/netdev/net/c/0bbaa0ce041a
  - [net,v2,2/5] selftests/vsock: make terminate_pids() synchronous
    https://git.kernel.org/netdev/net/c/08d74341bb7a
  - [net,v2,3/5] selftests/vsock: parametrize __test_loopback_two_netns()
    https://git.kernel.org/netdev/net/c/8a9c73b2d6d1
  - [net,v2,4/5] selftests/vsock: simplify loopback tests
    https://git.kernel.org/netdev/net/c/945cc6d12e71
  - [net,v2,5/5] selftests/vsock: extend loopback tests with SEQPACKET
    https://git.kernel.org/netdev/net/c/01927c822166

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


