Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713407;
	b=QxbFKS/jAVmSun4O2frpn2un8hjhFNDAEU5aTyIBEbVPY5gTxDgR8bBn1w8D/S6bskkx
	 AIjGaf8J8IVo16KUnhuboqR/GbZg2zW3GKDG67Pct6S8P8k/YoXUxM2NjTAEZstNBvAXU
	 gd67vZJpDFs8Uiw2OmCPsC+BWgHJCiJaF/3rKX9vc8tqpx/8qpI+aiWHY3Ux/nvTZqDZ5
	 3AtWBUInBrdQRdMghF+SlrHYpr/kUJzBfzE4NCHBP1Ad0a6nqY4QuSFN+FTy7lMpI1Woh
	 kF9Z6GV1fRojhQSZsOkSkjlZ4zpNmlIyCFIfu2iyqtcaBWoxK8uaDvFz4JziAafiUPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ZieDYL9L4GRyqpMZvG1oO84t6jQwvU1CIv29Ib4rF2k=;
	b=Nt0lcCX2ytkCFm0iW8nUkBNVK8C2bfj2rINaf1I87kagh9DS40eSOOzfjDP/QfJb0/DD
	 dqUsv2ijOvkFDuR69hZJ5rsIG/eCQxzAyXa2Wozb/xCE42EJKDcrloe852bttUx+fwnzw
	 2FLnBxOj7qFDpD5F2MALjcADwZU2TgHgc6pc2FlsocsSkgApz3WESAWQtMrHLugVR8iZQ
	 y+MnssH+ZuEnxbDPHbC/X1l/bR50GNo/rOWXL/ranTwAsTxcnxocbRAKU1tuOsG1eVKlY
	 8dV2522P+0GN4n2Z+OB266XWCYuIvuFhejJ4b5ELgTBTdInBhsMjUbxae0HYlHbohDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/gQ/tQR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6AD606A32F;
	Sat, 19 Dec 2026 20:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/gQ/tQR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BE791F000DA;
	Sat, 19 Dec 2026 20:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797713407;
	bh=ZieDYL9L4GRyqpMZvG1oO84t6jQwvU1CIv29Ib4rF2k=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Y/gQ/tQRN7l9OrxYX2yNoNnLKpgAg4016NoDhdj7BoTzgE80IA65quysYHcdxbNjZ
	 ixcmozm8qmUCVLiiLMA91aBIKUFZ6Gt7TJ0WFgIBQhoo5VIqeOQm5DgnE1DqaevGae
	 JezM0wQQTmUtzwlZRp6hO+QZdZ6oYQ6Oc2xlYdP9HDh8e/f/9cLYBZ8+FINAdqIvKG
	 Yij4RkbY6txsUO4TWdI2pf053N14N/sf/zTQBoePVN7Tkrqo62v/3AFlU3cKkbOinN
	 yhBXmtO78y7yr39Oewbj2ghz/qGYChDu3QRb8NehiBoJiNhM4fX5n79oh6bhW6kj4Q
	 gb3Z+TsewAZog==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32BD539D1D33;
	Sat, 19 Dec 2026 20:50:07 +0000 (UTC)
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
Subject: Re: [PATCH net 0/3] vsock/test: fix three bugs in
 vsock_io_uring_server()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179771340600.2471134.8137431979869549768.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 20:50:06 +0000
References: <20261214061241.84361-1-zhaoguohan@kylinos.cn>
In-Reply-To: <20261214061241.84361-1-zhaoguohan@kylinos.cn>
To: GuoHan Zhao <zhaoguohan@kylinos.cn>
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, avkrasnov@salutedevices.com,
 virtualization@lists.linux.dev, netdev@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 14 Dec 2026 14:12:27 +0800 you wrote:
> From: Khan Zhao <zhaoguohan@kylinos.cn>
> 
> vsock_io_uring_server() in tools/testing/vsock/vsock_uring_test.c has
> three bugs, all present since the io_uring tests were added:
> 
> 1. After a short read, the iovec length is not reduced by what was
>    already received, so the next readv can write past the end of the
>    buffer.
> 2. A negative or zero readv result is added to recv_len unchecked. A
>    negative result corrupts recv_len, and a zero result (peer closed
>    early) makes the loop spin forever.
> 3. The accepted socket is never closed, so each call leaks one fd.
> 
> [...]

Here is the summary with links:
  - [net,1/3] vsock/test: fix buffer overflow
    https://git.kernel.org/netdev/net-next/c/ec948a85711e
  - [net,2/3] vsock/test: handle readv errors and EOF
    https://git.kernel.org/netdev/net-next/c/b75bd6ba0bf1
  - [net,3/3] vsock/test: close accepted socket in vsock_io_uring_server()
    https://git.kernel.org/netdev/net-next/c/427bd8cd5da9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


