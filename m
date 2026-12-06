Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796597475;
	b=L6lFatQWsmC5Kp+jZEoaDheNKn8bPfvT4YemYUxVDdR9ow9jA5xuRFS8QTm07mTHbd1a
	 9Ce8FNKDrQ29la2sIVAcNqV541FPF88SreBLQ0/KknDrsHCWp85/zF8z973cR1BCH3j96
	 QmkAYrhs3Bm+Tg8yJkN+P0xo3naB5ss6JG0bBecnkpRoRWoEiu8LUvRf+SBrL2JoVxEiU
	 N1Yb9fozUyCotXHOoRPIahtP/LV7sxrUs1bBV4M2qbnhSDCMugACHqId/uXct5gONHGoA
	 VVoOo+zPFhHWnbJxnCT4mVJJ0Jix/aHqDDwT36x60grxuLIV7A5QvmJIVlgOpbrudPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597475;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=TP9ak1KYdIMtwilYrc1MXHp8hnk08n4hVs83/L/eYBY=;
	b=M/O4SYWMlzFiIVWOYf/spFmgxzaIRAJT5Z9lm/MaLoBabPrExv1rP6NiE244p/7w9QJL
	 QdXDI7irp/9JwDRWTl4ozdeBkQ2obzYbqz0dP7+si9I+w9pWis+y0oYTC3V0l+PtmWSxL
	 cwuUkftfYMW0kvdtVbVHKeOIcqR9UfQLJ8c8zdfIe74q3IwAkzfOgECZKCd51O9t+J4xj
	 UalzdrS0dcY807OYYAC6qE44lruEtLG6X6eVvSImSD1u0GNNbCexoqaRq6L4shBh0ocTi
	 UJ9E+TNAyGyjdW6O6Nr8C5XTD/6vl3Edsrh+lJOrKi3XUk1Urr2Xpjj96GkJEjE49hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJbZn9Lj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.137
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA2160A261B
	for <virtualization@lists.linux-foundation.org>; Sun,  6 Dec 2026 22:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJbZn9Lj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 80B2640698
	for <virtualization@lists.linux-foundation.org>; Sun,  6 Dec 2026 22:51:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -2.651
X-Spam-Level:
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E2uJnMGu9Kpx for <virtualization@lists.linux-foundation.org>;
 Sun,  6 Dec 2026 22:51:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B70D540695
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796597473;
	b=FtW2f25/vTc1++41gA1jDS4c3J7r7E4lFLvYTeh6U6vYyDztWw4jSU8tocf5PlN04LNv
	 5K/B/mK+uxlGtm8mqa4BTDQAftaThKYDqHew3ND9sowBlJFe1lTybK/CiXTc0nQf/+O1I
	 Z+lzM+AJEpnmq0qyyemsd4dG+eV3aMiiPJRH2pLvatrSHbkFQ+zvkpnedBhAL9JJKVRuz
	 eFhMyAMPFAU+724QsxQVwA/z12mkUBJBRpt6nViYWyrNzMLhlgmAGP/b2dmMWLkZQ14QQ
	 AsFgr3i00he4rK9bq4hUpofY1tRrflkMTipb5MH2/WznWs7A61gFiv6uzGWhy5ZTNSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796597473;
	h=Received-SPF:Received:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=TP9ak1KYdIMtwilYrc1MXHp8hnk08n4hVs83/L/eYBY=;
	b=bE+pl9Y9eAg9WIziQw5xpwi5YQawwKPFnVQaUvBWmlGxafAnnLh78A0yw+u5zYbyeWIP
	 Aaiu8butwWPz4W75Enq8//WOxB2pzUhSk5xfSTf4Zd2/rzPKu7yemiv9yIbTctkH8GbWX
	 o1ylzeh1kRgERGni6WQbXS3yUfj1vj+JiWdpSnfKuggGuT+Dp1Jm4LE5rNFMdPicNMJA1
	 1xbSqs42xU2uPH96MUKAK3J6DRAwBBbbii9ZtirHe4VOwO3sMGwwwp2yIveiVU6Sa9lyb
	 4mPEouXHSNiUi99OcYxODsKVlrRLBBxjPPVsJpCt9wKl2aBEbRIIFaMeZ6eAOdszCrw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJbZn9Lj;
	arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJbZn9Lj
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	by smtp4.osuosl.org (Postfix) with ESMTPS id B70D540695
	for <virtualization@lists.linux-foundation.org>; Sun,  6 Dec 2026 22:51:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 726FB618FC;
	Sun,  6 Dec 2026 22:51:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261371F00A07;
	Sun,  6 Dec 2026 22:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597471;
	bh=TP9ak1KYdIMtwilYrc1MXHp8hnk08n4hVs83/L/eYBY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QJbZn9LjTczj8B6WXrksjXvb18JbnkMGczgf/t0h1Z5u8LwDpLJZwPnHmnNbfDGnP
	 2ASQQO9umC3dPXqAXNvSrAawJYNgngqyHAihGfB738yha0DrafWEu8cJ0k2byWgMRj
	 wZ+J9m4Z9GoGrl2RNxxdeSifK73r37pE4B/hyMBwaQuLsIrUEwRTZgH6CHlDiuShbA
	 zq0VAD5GL/7I4Sm7jFA7nD+siaBBZ37/y42QJ0VeasJAfowrseefO5s+O4skrZBxuC
	 p2gayZKXJudyxyKj8zcWSVKVeMdqKTDzyMF1FvkvpVd/O3TiV5bJdiwSKa03CoAu6l
	 szXWnNMCU0rsg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB403808236;
	Sun,  6 Dec 2026 22:51:11 +0000 (UTC)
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
Subject: Re: [GIT PULL] vhost,virtio: fixes, tests
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179659746964.2792667.16917927532621101099.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 22:51:09 +0000
References: <20261130105008-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261130105008-mutt-send-email-mst@kernel.org>
To: Michael S. Tsirkin <mst@redhat.com>
Cc: torvalds@linux-foundation.org, kvm@vger.kernel.org,
 virtualization@lists.linux-foundation.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, david@kernel.org, elb12345@hotmail.co.uk,
 eperezma@redhat.com, francesco@valla.it, gubin@cmss.chinamobile.com,
 jasowangio@gmail.com, jhubbard@nvidia.com, karthiproffesional@gmail.com,
 michael.christie@oracle.com, oss.patchbox@gmail.com, sashiko-bot@kernel.org,
 shakeel.butt@linux.dev, shunsheng1218@gmail.com, stjepan.poljak@gmail.com,
 syzbot+0f659760bac1ecb01812@syzkaller.appspotmail.com,
 u.kleine-koenig@baylibre.com, virtualization@lists.linux.dev,
 yigejiang86@gmail.com, zhaimingbing@cmss.chinamobile.com,
 zhaoguohan@kylinos.cn

Hello:

This pull request was applied to bpf/bpf.git (master)
by Linus Torvalds <torvalds@linux-foundation.org>:

On Mon, 30 Nov 2026 10:50:08 -0500 you wrote:
> Sadly, a bunch of issues still left. Working on testing and merging.
> Notably vduse is still borken, and v3 of a fix just landed in my
> inbox today (/facepalm). Doesn't seem prudent to rush it in, though.
> 
> 
> The following changes since commit 5570a998b884c988dbe105430d7e2d8e9411e37e:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] vhost,virtio: fixes, tests
    https://git.kernel.org/bpf/bpf/c/d06ce6f1eb5e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


