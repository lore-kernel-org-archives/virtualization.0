Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274731;
	b=G+4If5HcrI8GLN/IfAdDQpwVYU7exNBLCKqXru5cVWEaVfOlzXXRpDbLC/CFl9BOuO1n
	 +wplKdS1RoYw/eAIjWwokMSaGaNAuCb0G0FvZd9KWpHFF/EeieZwD2yCAC3mvuWyKlBrW
	 CIynXwm1iAbSv/SPpHS6PJMGiY5SF6ENKgU34JGykHjllnVDGezi/pEQT1GqM5C96kcSn
	 lKITPIr/yKasBe5m8NdFJ+H5F578hVeUnVBk203h+H67nI1JaQRUnS0/fgSYPcygvMpxd
	 uPimWXwH/OUDwPnBeYmuybZa1L6XO2iobwzwkZ5dz2ozhrg0Wc5v0PXGNfd2CaYApxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274731;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=UrcwhK7KA0oOqnDv3kKTU9pd+MyCE/Btin4+Z0U1SF4=;
	b=P31QCeaPB/hZF8uj8PSZXOQ7MmW6PNS6NPUQNAlqoC1qjAgkAzyHETITLVDW8IxUm1tq
	 wmzJyR491xjTjPrpnh1wmeQp4TblVQqIGlShXxLVPV5TAi3fE7X+kko/x+zz4uTSndqwt
	 IIvi4yON/e+Wq43892XCi4r2OtinbnteyySz7EIkR5y2UJcdjbkMItl4Z+j+hZYEjposU
	 jAmOmKgEBz0AK9mW8HB2Y7kj6j3qlQfDitIAYMyUgZ9v3EgmUstzaIa0Xter4oQcv8A8s
	 +IxpcgsdFVRI/jDTlZSjpPmqIJ8kCL+FouWVDysIU2Zt/bJSJeX4g4bTLWm2piH0Dbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkOvHEqr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.136
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3091D606A695
	for <virtualization@lists.linux-foundation.org>; Mon, 14 Dec 2026 18:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkOvHEqr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D6EEF60879
	for <virtualization@lists.linux-foundation.org>; Mon, 14 Dec 2026 18:58:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -4.163
X-Spam-Level:
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8KzGgkkIzVRj for <virtualization@lists.linux-foundation.org>;
 Mon, 14 Dec 2026 18:58:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 05E5E60867
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797274730;
	b=FPO7z85y8xFCxqkCUSg+agYA7o/KdX4wQ7+XLW88WSuuyODRwHlouEVKYfiFvdJcknWA
	 PRWZjpY8dBFYHiyQGQxU2XrNuzICNyIZpPFAPXPRdNFkFMy/H4R8Te0DNAcqOn/neAFqa
	 Of+mXVq3GgG701rPNQN36GNVmYEfzyY2oVdzpzBset4tqWHz40ThERsW5NoIDcig2WLpl
	 VpoTbmDA3VLddfCGcd02bS1HtCnnBb/+VBfJF1RHJo1BMNWbayFFLu3w3otQk3+03d4jy
	 5uC3SyAZD5ImUZHwXZ9r/d0/tVDp7rFno9ixF4+UXo4Uizo7OJAkj3Hytb2WDKkq0lw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797274730;
	h=Received-SPF:Received:Received:DKIM-Signature:Received:Subject:From:
	 In-Reply-To:References:X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:
	 X-PR-Tracked-Remote:X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:
	 X-PR-Merge-Refname:X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=UrcwhK7KA0oOqnDv3kKTU9pd+MyCE/Btin4+Z0U1SF4=;
	b=dZBXh+OcpzaHs1suxV6/+PZdsl8yn9CGN3mYaTAL8s9X9iUX7k3FnfB3Fafi4G96OCkX
	 RhIFDlMFO6D3IfzuRNpUeacIZ7gjm76WJGSK8ZCg6Bae8rHBKZMsUppTYIsT0T34c5XVB
	 EKRekzvLq8WDXGhJhqXfLmnwA2WjLzGVRuinOaIowFOz4KsOuqoxbNSviYBSdWey1USeL
	 pT0Hct+qjo2j/PkDhNnWghqKbpZJ93oaE6VR3lmGrtHYJbrpinSCtg1rGOOlQ1N7LYYDF
	 YsWHTUIcaebxbSvm8EtJWBzg5GKDH8cnkQjjpWiXG4hVINzpkxeaHymnGXkQLTgv9xQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkOvHEqr;
	arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=pr-tracker-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkOvHEqr
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	by smtp3.osuosl.org (Postfix) with ESMTPS id 05E5E60867
	for <virtualization@lists.linux-foundation.org>; Mon, 14 Dec 2026 18:58:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 847C8448B4;
	Mon, 14 Dec 2026 18:58:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64ED41F00936;
	Mon, 14 Dec 2026 18:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274728;
	bh=UrcwhK7KA0oOqnDv3kKTU9pd+MyCE/Btin4+Z0U1SF4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=GkOvHEqr80xa/xewHtRs+CD6fsf86F2N3dcLAEyxdlbS0/cZRYgYpzpDl8TeD/108
	 be+CGPULNIgGaXsTNEpVFPiUxmiTfGuPsY/UyLx7pNfbxMu2A9I+HIQ8mb4i5Jwj8/
	 TV5UGNm8zDcVHQlkaK16tW9V3rvidvq66o1sQTAvwvnYBjiT1oTuRfXNFjYSiN/dnx
	 ynlQOBF5xZawbJn3HZ86IObLZbuatyi1rd0h7HGxl8hg1rUqGFxDLCNkUyY4EJxh6L
	 VumMgquG3rmKextUOiRyVIJ9y/mzq1n3gzGwwBmkxKgkmj3IkJHGxqZUe8C8wnJeSm
	 Sx45fqXG9xTJw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59CDD38068C6;
	Mon, 14 Dec 2026 18:58:48 +0000 (UTC)
Subject: Re: [GIT PULL] vhost,vdpa,virtio: fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261214061223-mutt-send-email-mst@kernel.org>
References: <20261214061223-mutt-send-email-mst@kernel.org>
X-PR-Tracked-List-Id: <kvm.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261214061223-mutt-send-email-mst@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus
X-PR-Tracked-Commit-Id: 4d74498026f88e542cee8d8f95d6dacd8815e03c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 741be8d29b7ed4f9410ff8e70589e93b816f150a
Message-Id: <179727472695.3599493.1542759474170266701.pr-tracker-bot@kernel.org>
Date: Mon, 14 Dec 2026 18:58:46 +0000
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kvm@vger.kernel.org, virtualization@lists.linux-foundation.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, alexander.h.duyck@linux.intel.com, dtatulea@nvidia.com, eperezma@redhat.com, fangxy@xiaopeng.com, hruben@meta.com, ljs@kernel.org, longpareto@gmail.com, mst@redhat.com, ndokutovich@gmail.com, nikolai@kalinidze.me, oss.patchbox@gmail.com, raoxu@uniontech.com, stable@vger.kernel.org, vladimir@dfb.sh, xiongweimin@kylinos.cn
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Mon, 14 Dec 2026 06:12:23 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/741be8d29b7ed4f9410ff8e70589e93b816f150a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
