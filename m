Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746606;
	b=SP64wBcuAAZox/WEG710X8k/q/2zsiGrrjQrlznChl150BABHvmXc5ds1/G/Oq78pGHx
	 dogfuTQCCmwi5XXjMQu5HNfPbw0o+JE8WcoTNe20LWLj3nlNhl69r78+dGRkZY3iw7RIV
	 FqPIeWf1L7h/E1latiUQvJvuoUZyw90fxbuco1iL6OXCONiiCIZ4aM9wfQwihb/G59rCH
	 sWsMwbgCGXcmnCgFQjW7CwK9QiBv1Ub9DNgvhqXdNewJiNu1bLsJnslLZu1W8zKirtivY
	 AqAH8K54t+OIFPVm7f/U4c3vlsxnhWsHSw84HVjH8v9oLOqNbxP5SQOFseJAFc9oc8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=SKGrZzjwvkHbYwsb42aTEh+2bteXSkFFoXnBnwv6264=;
	b=p6FAuSqQS3B/1mCX3Bryz2UK909yM/vAEB7G8S4izYPZ5rXIPOmH2bYDTwqyQeKDewT7
	 0kVNWEh+FtryaLvAeaYXiwjdrHPchy1kUblS0t0yvGqMi8yvHQ8mx8/V08r7jWDSGQc/G
	 c9/t01G2NyI8i/Kg059z6jrO2Qt8IpMw2SK6L66wZnqDhv99TwaK+X5pTb9M6fhTCX6z9
	 s9nCpbuQOZh+6Ym175ZtVltFd1XRiU5v85hn1EUgyTPSIpzissYeTCwGewIQzwwLUdHR2
	 PaFAN6f4Pn705oWns4AfHngUvWjl1kfXZWq0idFnlkagkwFFzYN29RmCQXDrtN8zvpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQmjjK7P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A215606A31F;
	Thu, 31 Dec 2026 19:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQmjjK7P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449A81F000CA;
	Thu, 31 Dec 2026 19:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746606;
	bh=SKGrZzjwvkHbYwsb42aTEh+2bteXSkFFoXnBnwv6264=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YQmjjK7P5ODKhgVnBI/b+LUr2/9nDUDQACKTZyEhimH1orbVzhZp2SLt/PoxmjFjk
	 MPJBXUqVrqLxKfKizDnNrkqsgeZJOG5TF32/zyuqVWZ3xW3PgFYBTVYnUfEza/0PKv
	 1GBnqVf19o9uC/scNh15WEan9IxCV1ll/dfnEh/m3zLp6bRc0F+isBgdVRv7FdcKpg
	 7lU8ftXHOiGhaNIGDqTW1/VnxL03hhehupZ2n4zG1ipdyBO+awuIkRvM/6lhS5zEjT
	 ZZLQXuavtPdYurRca4YtFu4CvK3PeVQBYNj/a5twocbzPWmYRqCyWwaZC8RGh5sagM
	 6HqHIkt39Rmiw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CC0F380820F;
	Thu, 31 Dec 2026 19:50:06 +0000 (UTC)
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
Subject: Re: [PATCH net v3] virtio-net: ignore announce requests without
 GUEST_ANNOUNCE
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179874660478.4163851.18364820307388495751.git-patchwork-notify@kernel.org>
Date: Thu, 31 Dec 2026 19:50:04 +0000
References: <20261226032709.7310-1-17868388227@163.com>
In-Reply-To: <20261226032709.7310-1-17868388227@163.com>
To: Mingshu Liu <17868388227@163.com>
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
 netdev@vger.kernel.org, virtualization@lists.linux.dev,
 xuanzhuo@linux.alibaba.com, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, byu@xidian.edu.cn, 26031212613@stu.xidian.edu.cn

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 26 Dec 2026 11:27:09 +0800 you wrote:
> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> 
> virtnet_config_changed_work() acts on VIRTIO_NET_S_ANNOUNCE whenever
> VIRTIO_NET_F_STATUS is negotiated. It does not check whether
> VIRTIO_NET_F_GUEST_ANNOUNCE was negotiated.
> 
> A device may use this status bit for announcement only after
> GUEST_ANNOUNCE has been negotiated. Checking the bit unconditionally
> means the device cannot use it for any other purpose.
> 
> [...]

Here is the summary with links:
  - [net,v3] virtio-net: ignore announce requests without GUEST_ANNOUNCE
    https://git.kernel.org/netdev/net/c/8666f51d72f4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


