Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796261132;
	b=W23emoLlOQrOUMbF6AsAr3wPzL4Fz+4mwFZtaxp+1W/25VNRpQLlK4rvovBGfeaShq1M
	 d/iWKAiheXhDeQo2yV6oHpxKmSii2afBzZHKeCnIgRlnCJ1iS98oUav+oWsZQt3OdOFDJ
	 c4sXIbiHM9yey3hqzhCEaAe74kTKKgEHTg2FhgGqSp9SWKPATUgQ9na2YNSemmr1Evus+
	 FOqgN4leWWeVaPrElVTBWxz6rPnsSCGcvOQToE2qyUUMxLWRCqi6bYHK+gBp8/moYjyYs
	 +Nqf+YrhLjMcJPCAakWneJ1xmVoAJDPqxaKX76d8lBAwTfQZ2DzmfrynPhLyuKQ1b0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261132;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=8b78VdK4Bnuupr/NU8LIyb8kfcj3W3wApevE8xVNPy8=;
	b=m9cZ6cVjLlDaOh6iucCSzPWvSX8t1BhHsgEHEqgzTmyEnOOB78ktkCe3UjzwIDwqIVyo
	 5ckktWnE6JrdoPH7mDoOwJffZ8T7GjisAJ/JtPCoNqinTDUu4cNlkRHe3csLeZXasLk1j
	 noF7HF1wxz7OYHtw9fEThJoYj4spP//P+IvcibMxEj6JS9uKMC218TJ/gpbpaEfx+mSd4
	 XjDlssWc9JNwz300vrCPfCqWx4iHH+xkmXm6N3QzT6wAnQb2enwDR80Nn82GZgtZ8pxLz
	 qAAUqysJ1ewV3WEI1bkyC8ZlXmuSVTz2ZK/sLiS3L243H73wHA/lCuayHtW7QzwM2jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wz319NpZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5013A606A332
	for <virtualization@lists.linux-foundation.org>; Thu,  3 Dec 2026 01:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wz319NpZ
Received: from localhost (localhost [127.0.0.1])
	by smtp2.osuosl.org (Postfix) with ESMTP id DFD2E403FD
	for <virtualization@lists.linux-foundation.org>; Thu,  3 Dec 2026 01:25:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -2.651
X-Spam-Level:
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2jRGF241mfQz for <virtualization@lists.linux-foundation.org>;
 Thu,  3 Dec 2026 01:25:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E7C74403DD
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796261131;
	b=XMSkDH96+ro8La5HmbmnxZ7GLPzwUBEmUh9Tjhf5P3p1WBICHi74+C8WfzDfws6IuX85
	 B1ObTFYdcKthUfomfWZkDwxk/d+26b5q7RgRS7H8LwVkLqWlpYRghfyv8IBiyO4CqRzd0
	 TYvPInBC931Iv0ICsup45P4wdW5BcAd3SDNOqNSaAVySNku9keaxw+zFJF/9wO8/zlMs0
	 rf4a1LBdjf7PaYKXgMj9FD+/zzv37Eoeu7k1tL332q1zeAsiWG+An/z5eXepcAm3/nLEF
	 m/CgnQhPXGkOxeeMmA0hQeFyiBRyp3w7JDIErAcfCsH2Sso2mc4uNJpOmWBao8UAHbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796261131;
	h=Received-SPF:Received:Received:DKIM-Signature:Received:Subject:From:
	 In-Reply-To:References:X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:
	 X-PR-Tracked-Remote:X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:
	 X-PR-Merge-Refname:X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=8b78VdK4Bnuupr/NU8LIyb8kfcj3W3wApevE8xVNPy8=;
	b=hBg1p3gJu1SN3c8pxcx9cBKd8gM3x8xnLGFVdrpQ13xTUHZ/yF2x1NKRyDVAjFjsLHdY
	 7lb/8YIqzcVWHcMd9zNqC6ECQSCDucXqXa6wXP9k0g6nD9auQswZ0J5++FiDh4hUMFpta
	 E6wShKA8d+pmz73L9/+4dSzY5vEAIe8HjbIx1MbJhL86uAunoQY/U+pXrixg6FMT+IPeB
	 qF6gtwSNJe0EsMEDwlD0BPOLedrG1xvBDrzV3/9HI5v2iscxmBreISYuHN3tylvXBsl4f
	 7gdXDCWgLZxqsgiKOgMXU+Ch4Vi0FSNjxaZ4taypmGgmcgUrjph+Slj6EmK7k8j6l7Q==
ARC-Authentication-Results: i=1; smtp2.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wz319NpZ;
	arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=pr-tracker-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wz319NpZ
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	by smtp2.osuosl.org (Postfix) with ESMTPS id E7C74403DD
	for <virtualization@lists.linux-foundation.org>; Thu,  3 Dec 2026 01:25:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0C47460D4D;
	Thu,  3 Dec 2026 01:25:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B834F1F00893;
	Thu,  3 Dec 2026 01:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796261128;
	bh=8b78VdK4Bnuupr/NU8LIyb8kfcj3W3wApevE8xVNPy8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Wz319NpZ94NRxSBZwZ5QYnc+MeKwLUlsumJQvdzgqw3mMllWcga3i5tklYP2ymdB6
	 e4Tn9Cqt8p8BvEbsyxRwNrIe2GjU6+bpNNEvsqXU4GKdXOd2v/EQ40FP/nfzSZOtfV
	 Jsn1gbnMah2Z3M2DCQSGpZtQbRsM82gYhaDzCZfeaCxaTbKXZzv7zXx/j183krD0s6
	 v/DiMrF+sd9N3VHr1IuEzkB3wBtrMmRS6Gmh+lXhY7NmqyqaUYyJJ9WvRZoJNhBnz4
	 l+y1qUcAZ7BPrXnZ04OXw2WgoKDloiz7e0S1Sl90IW88F56q9VD/gBmlf4VIItE4eb
	 r6YpFNh9fzYWg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE9BD3808236;
	Thu,  3 Dec 2026 01:25:28 +0000 (UTC)
Subject: Re: [GIT PULL] vhost: bugfix
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261202195035-mutt-send-email-mst@kernel.org>
References: <20261202195035-mutt-send-email-mst@kernel.org>
X-PR-Tracked-List-Id: <kvm.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261202195035-mutt-send-email-mst@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus
X-PR-Tracked-Commit-Id: 700737df3b825a1b9d0724acfc62b177f1e723df
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
Message-Id: <179626112733.2281765.456190996727071486.pr-tracker-bot@kernel.org>
Date: Thu, 03 Dec 2026 01:25:27 +0000
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kvm@vger.kernel.org, virtualization@lists.linux-foundation.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, bioloidgp@gmail.com, eperezma@redhat.com, fadouse@pm.me, jasowangio@gmail.com, minki@morningstarsec.dev, mst@redhat.com, stable@vger.kernel.org
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Wed, 2 Dec 2026 19:50:35 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
