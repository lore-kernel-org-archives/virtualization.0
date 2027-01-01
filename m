Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798765209;
	b=xK15sIbfDv2T9NDa/niFkeVodKQF13cXQM0WjF4R9HmdYdrJo+cgRo20W8vc0zAEVdZu
	 4kSvYhWthddNyWJ2lln+mUXT66u91bh7ZoseDdwEsEiyThbRc7hJ8jXyjzHE7PQg89VSl
	 BHK1SDShYiZfcjSjiQ/nybwMxYkJWIYJ+Ynvae9Uv1l2maNSeSbeJE5DxVmP8TU7XKnw5
	 QX2C9Gg7355ZNqqlS9HWqBS/e6i2FUoQG30vr8QTVV0jlM952EGwyNWu4pyJo8eWokH3x
	 H5f+mTv/O0T8Fpjg/AerY6o1j8tUwyfziIAC1+2xVet9EtuGODtNYv829pX6s1L7A6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=w2Gj0Cxbybr+3zTxH7cUXf0oXxfpWHumTu7tzToEvQk=;
	b=EGPyWGkNhpqQq4jZVwCHXqLNTAXPgGKA+hAJde52VuQoQmFgja1H238bFquksff6Moqj
	 ntmtZ76jbCBTaUezp7TR+XCEobDU2H5ODhOjKyLdB2QwLmkP+oF+4tdKQcvdzfEiXGLzS
	 i/pJHmZ4pMWN3VjSE7x6gzIkpdUkXwBDUesqhFCOJs21So+2XRDD2Jaca42Tl0OLuN5yU
	 uznAMwEaoWpQ4uxDcNRwOk5BWaVDhP8Cg7PKz7bjgtrJVy2xRW3k2qr1Zrmar6k/njTqa
	 ce9wsewTT0avq1mJp2Ip+0cdREB8+r8hMjzHw50goHfymMJ9xCiK+zw1pifc70c2PNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFRTo4X0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAD8606A31F;
	Fri,  1 Jan 2027 01:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFRTo4X0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433DD1F000D0;
	Fri,  1 Jan 2027 01:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798765209;
	bh=w2Gj0Cxbybr+3zTxH7cUXf0oXxfpWHumTu7tzToEvQk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WFRTo4X0XaqJwlTBKMSwOu9pe/cF5uRmf+s13VYbqUxB3VtwdQjmI+6NsJOyC8VH8
	 6BzK2Dfz/71MIn6ni+X/Nlzx03QZxI0KOahAyUTW5ZPCuJs5dN4MkuzAZ+6QSG33/q
	 DDxazd5T59hCZXc3oz3VGbBy6O3bMn55CU1WO/rNhqpblUe51uPjLiHNnxYRm2agvY
	 STDjGmpJGipQ4fcMKONbrpJWtQnPzCqlk/cE48/oHnhsCSIZnv659fI+AO0JlFTQxa
	 n1OuGi8vfBUlqgRhrUikYq1whEuJup9brH3L06n8xBI9hile0FIXY4FTFX6TvAbp5c
	 lVxbJHWln/zjA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CE05380820F;
	Fri,  1 Jan 2027 01:00:09 +0000 (UTC)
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
Subject: Re: [PATCH v2 net] selftests: virtio_net: fail on MAC assignment type
 read errors
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179876520778.114942.14318900889898750611.git-patchwork-notify@kernel.org>
Date: Fri, 01 Jan 2027 01:00:07 +0000
References: <20261228053828.1970602-1-harshit.m.mogalapalli@oracle.com>
In-Reply-To: <20261228053828.1970602-1-harshit.m.mogalapalli@oracle.com>
To: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
 xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 jiri@resnulli.us, petrm@nvidia.com, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, linux-kselftest@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 27 Dec 2026 21:38:28 -0800 you wrote:
> When VIRTIO_NET_F_MAC is filtered out, virtio_net generates a random
> MAC address. The filtered check in f_mac_test() treats any nonzero
> exit status from grep as success, so a failure to read
> addr_assign_type passes the check.
> 
> Require a whole-line match for NET_ADDR_RANDOM (1) or NET_ADDR_SET
> (3) and use check_err() to fail on a mismatch or read error.
> Userspace can replace the random MAC between rebind and the check,
> as systemd-udevd can do with MACAddressPolicy=persistent.
> 
> [...]

Here is the summary with links:
  - [v2,net] selftests: virtio_net: fail on MAC assignment type read errors
    https://git.kernel.org/netdev/net-next/c/5bfc6aa65567

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


