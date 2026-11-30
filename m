Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796075572;
	b=vOc0bgCyjLxaqfdNK/tpuhx9Up+WDx7iSdOliO13HdCDyXL1I6sfnBXpkiVHCAweTR0r
	 Fu2s6IkumWZpiGjboC1VyrdIfKvo5A4BB20qoRctFkAb4ycFNRkdYz4xvPAhcwLA7IRMZ
	 ZCIPMMO0zoYW2ITxx6O7qC8rViKA4Y8rnMbkSChVruH7HO2uR62sj17NPkEfuU0I7xQLY
	 JbnBgpvSJqfz3xn3Iz9VFQX72bzIZUg1AAT2ZkjEs4iJgG/7YGJdIlBmSULECciWL8cf4
	 MKChYGz8NfKmCzM9MlWNtBZQA6OKQm5r2A6Ykp9R8zhuAbemdwxvlz3k86nsI3OQBQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075572;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=C4HoqXpsff1brFe28oZT8jfEws5s8VhfDPK4GmXExAE=;
	b=ktv087mgZvlBF+wvC9DVyhSIgTEkgVUL9er8u2tRWgMMor0su1b6gtXHK4mL/Ure3Qkf
	 bHc/B2SMa3mrn5oBQgOhRWoB11YsB1hNWOLkUsZut+4KuqlIZEaQ5DaK+Tj1IGyv8LOoH
	 PPbSDltcYohifDbNoH0dzfml4bJ34XN0XN/xQmCQJlaZRP6D2ESN/iTjgOhHHjeLD5Mtc
	 fbRzhaq9PnkEhzSLnnEzgZSz9ltFUouT/XVwaR2ueK/zEERCYjmL++ReAAHneB2e07CEF
	 rSUiMCwNPa356HgHGHSzW30C0AJ6xs4/sg0OlWNQL/saGj8Iw/nGDaGJ2jI6cNRjWBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHNjTKO3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.138
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC457606A330
	for <virtualization@lists.linux-foundation.org>; Mon, 30 Nov 2026 21:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHNjTKO3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5E6B780F48
	for <virtualization@lists.linux-foundation.org>; Mon, 30 Nov 2026 21:52:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -2.651
X-Spam-Level:
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VJjlKa0GXO01 for <virtualization@lists.linux-foundation.org>;
 Mon, 30 Nov 2026 21:52:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 695BB80F43
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796075570;
	b=WqhQKaE7k+tLoZy4GL1uWcU2aNlRqyjjQ5Hh2OAJgxNcNhBEVpSuzdsJbJSKyMGFT+mD
	 QajbQglEG4X0viU1YHgSUddEqqlOxdiaXr+W1euLOhLBrBiteBUtwUaHeDjYYCcnHhaUr
	 zsE5wOKpNAkdlAx4wSVLk9LoEbfLyQJgSl3+g3R2nKtfp4N5aaCDgye2kcouBo7odB9Rg
	 Z5vziS1owTikQ79Lh2VN+lZyMZ8MTe3ZPCTcX9aGzUTcl9M/k3LmitRPKLRgmomN/hpzm
	 g1YGWDDLYRIYx+pKC/4ml2ruJdjM/gReAdQO+Z+r3u+ULsIOSZ9XIWr67U7VgBYlEqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796075570;
	h=Received-SPF:Received:Received:DKIM-Signature:Received:Subject:From:
	 In-Reply-To:References:X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:
	 X-PR-Tracked-Remote:X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:
	 X-PR-Merge-Refname:X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=C4HoqXpsff1brFe28oZT8jfEws5s8VhfDPK4GmXExAE=;
	b=kmERzNxJhxPCZNKAhV60mCRQIoi4wP+fWyrITf2VKTYu03QmNCqxIyIEWYkZqtFbth7L
	 yw4JbSwYZQYhrQ55o9To4yccjUIqkc0tLXTd1MtC1bbLSMDmNWFEOMrM87U8O95quTAaj
	 wuvxOh7Be1b+xufqI5KGdryG/6kdhXp8FqMV54GiUke2AA0lSC46fQDkRsMRH6cEqUlUe
	 Hv2EjngTAKofK9ybM9LYn4vKJ2Rn5liI61wCXoNj+e9RbciHAzfJzcBkZA9l+I/nvbCN4
	 VG0M2wYOl1egEj3OQfBRnaCnzFM+8MmfYCqKU/FE9oJfNgX+uH0VHg9B4BrMgZ4GOJg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHNjTKO3;
	arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=pr-tracker-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHNjTKO3
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	by smtp1.osuosl.org (Postfix) with ESMTPS id 695BB80F43
	for <virtualization@lists.linux-foundation.org>; Mon, 30 Nov 2026 21:52:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 85C5161272;
	Mon, 30 Nov 2026 21:52:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7ACF1F000C1;
	Mon, 30 Nov 2026 21:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075566;
	bh=C4HoqXpsff1brFe28oZT8jfEws5s8VhfDPK4GmXExAE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=JHNjTKO3SvvFsHLG0ppqf0uxVzkvz00sxNtmcvWMG6cS2gA86/Y/HhevrZ7fksitK
	 l8Xx1NUyJpd6y/Vb1yW2YY/Ln851Y0kZgWpvjAZQDrluHJZtx0W+sW92ChY61JmT52
	 1ifiPZTdYoYJHQ7CxjLXSdmVQt+n8iwND0x5+gpM0f5CHxdDVYXAWk5x+7Z6xRGySR
	 3h9Bf+Gcd3qXqsUbHHYShH+unmRZI9Yq6Am5IGKJlrbf7X/M+6zPwA7dj8H9t+im3N
	 16gtfU7eehQoghuKswqI/rCxqilFkkRVVIcHY6SQAzM4nA1/tkMZhgyOB4y03IO/z0
	 LwwiYcxaHyCfQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AEA3638068C0;
	Mon, 30 Nov 2026 21:52:46 +0000 (UTC)
Subject: Re: [GIT PULL] vhost,virtio: fixes, tests
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261130105008-mutt-send-email-mst@kernel.org>
References: <20261130105008-mutt-send-email-mst@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261130105008-mutt-send-email-mst@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus
X-PR-Tracked-Commit-Id: b31ad78b6fc87209556621f615020fc02390f005
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 95c201c4d3b78d2a1f273f40b13106a566de6272
Message-Id: <179607556539.4041564.4077642661645801598.pr-tracker-bot@kernel.org>
Date: Mon, 30 Nov 2026 21:52:45 +0000
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kvm@vger.kernel.org, virtualization@lists.linux-foundation.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, david@kernel.org, elb12345@hotmail.co.uk, eperezma@redhat.com, francesco@valla.it, gubin@cmss.chinamobile.com, jasowangio@gmail.com, jhubbard@nvidia.com, karthiproffesional@gmail.com, michael.christie@oracle.com, mst@redhat.com, oss.patchbox@gmail.com, sashiko-bot@kernel.org, shakeel.butt@linux.dev, shunsheng1218@gmail.com, stjepan.poljak@gmail.com, syzbot+0f659760bac1ecb01812@syzkaller.appspotmail.com, u.kleine-koenig@baylibre.com, virtualization@lists.linux.dev, yigejiang86@gmail.com, zhaimingbing@cmss.chinamobile.com, zhaoguohan@kylinos.cn
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Mon, 30 Nov 2026 10:50:08 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/95c201c4d3b78d2a1f273f40b13106a566de6272

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
