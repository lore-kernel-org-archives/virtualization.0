Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577412;
	b=JB6nrUfzR0+I7IGUS+uhZ5rKmpKsdo7LgwNCYP8cBr2zZiMqCk3tpGEhLBQtlnn6G/WM
	 +r9dmtVRYLINLwktBJc6w0WQEsQD0cAElY5F2sYUelAjZuEpnedb1SMGNKPOUgY+LNRUy
	 K7diJEahIpkbt5R7j1fwU1fnJhmZCBoG6TqinVubE3vgacAmc5+htkBClVItzUwKyd6c8
	 EHdfmoDNZRXhFs62eXH9+YnpFy6S67GLT3qZ6lzjXBX8Qu9YZ0Um/uXpy+Hi40FfyTQ8g
	 cFIWIlVKzG8nNPi8BWuadGIkTdMlCbBDrZqZ7kOmOtxrPCztcevILDvrARabFC9cHsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577412;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=H9Tm0yFIsGTwWPp2VfuyyPsEKrhmowp2NRFg+UZcEzA=;
	b=TiwOePn1ot/8vmcJjPIe2H5jaSOkfIHW5yqrCvX2vEmRm02EFY72rfuv3PGZDH1PKyLn
	 pMhRKiYJSbV2edsdjC3HDEk5Olp3mKOXt4N2IAwZGWaxtbIhY1NrM2yWX2rDzP6WDxpdB
	 8z7NPpZ5TXPtLQOSdcXM6/5UFoTKrmd31UkHzy1dF9DaDkksrnyAquFZYBohBvL7vI/0v
	 nGtdrF6J4HdjtHm1ohiOxEOWQ5zPjJN5RPrrFSmPB1rO0pMqSMo8A7dRfCBiS7XEX3ctX
	 pt5bDFP549WKvXGfblvFL5f5dsPtKQp4a47Gb9Zke3CXiQqvLig7kXbvcYpP+afS2/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YS3v84uI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E93606A689;
	Tue, 29 Dec 2026 20:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YS3v84uI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C02CB1F000DB;
	Tue, 29 Dec 2026 20:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798577411;
	bh=H9Tm0yFIsGTwWPp2VfuyyPsEKrhmowp2NRFg+UZcEzA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YS3v84uIupvXK2voGTI350qtI3EifUHG/WcZSaPWpJah5FqH7hpjM8nl9K5J1Sexf
	 IS1v1EBvb1tpdzgCo6dKBhJ0JoS4gBwvnOiZ44Upj0Cf/PrbOlsv53TBLr/vr+lP80
	 tGUqo1/dLcAHIIhkFx1sEQdO+fuAJNd62fA1OIiOJLuicM+FS8yQiWjA2z0G48Pmrv
	 a25W+FWEOY2Y2UasYbRfWIR7II5eAnVoYMKmUSRQ4XhDqAf2VfHKSpAIHqtUYDo0XX
	 mPmARXqSVEA1ndTnBRyF4fck9m547RRFwGYN/vN19TcPMebEshiI0HBxaa4yR1iX2C
	 LtraoKd8ZiXNQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6D7A380820F;
	Tue, 29 Dec 2026 20:50:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3] vhost_net: make the XDP batch path drop bad
 TX
 packets like sendmsg()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179857741030.3055600.14459756493485552716.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 20:50:10 +0000
References: <20261218023952.23072-1-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261218023952.23072-1-yanhaishuang@cmss.chinamobile.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, david.laight.linux@gmail.com,
 fan.jiaming@hotmail.com, wangyunjian@huawei.com, zhaogongyi@bytedance.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, bpf@vger.kernel.org,
 kvm@vger.kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 17 Dec 2026 18:39:52 -0800 you wrote:
> Commit dc9c9e72ff3b ("vhost_net: avoid tx queue stuck when sendmsg
> fails") made handle_tx_copy() drop a packet that tun rejects instead of
> retrying it forever, but not on the XDP batch path used with unlimited
> sndbuf. A packet that vhost_net_build_xdp() rejects with -EINVAL or
> -EFAULT, e.g. one with a bad virtio-net header, is still retried forever
> there and the TX queue stalls.
> 
> [...]

Here is the summary with links:
  - [net-next,v3] vhost_net: make the XDP batch path drop bad TX packets like sendmsg()
    https://git.kernel.org/netdev/net/c/242e9689c7a5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


