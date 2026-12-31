Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798740618;
	b=zp4ZQZD66ueNggAxK88HIJHCzHSuXQXhfkOe79Zd45yO95harc8Jqc/e3L595HFXhYal
	 RYTI4Tjb+znk5vPJ+K20suJgOmPI8htDKY/jtKb4aY2ffy9MqhoUsoHQ/c5TbjInOld/U
	 RmR9/RWuPRj9heNY1CDtIiv4iStvjbf6fUcTYvLsuPcdMOVs4ZSMGD/E/vf1BQFZh97Ve
	 Ezcw50KKAAfxJodd9vKhmr38YewTixiHdnD+Y+qF6Pp1RJNOziWmzsOMLvR4I5Jb/sqLS
	 PVoSaDTUHesRYctEtxJgZgjy1L1pTBXjS0J1bBeyUxncRGr6s5P3yJTsqQj/c9TP60Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740618;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=xsLIZla55CHP1Xkm94zlUhmjgb7yvik4/YwRR6nDxR4=;
	b=kpBO9mT1p6DafFFfbQUgG6xLhXeKR3Lt90DssF77BTsuNUhihqf5aE8zSDT0WPzva27X
	 xx6zTfuPXqWVSFejrjzTIicRTquso7xzkEkZIvcnCDo6d2RzkjrNGIqt9LrBCFlRp0NWw
	 EP8C5r3BS2X4Dk2Lo6Vph2+TVpdOPpbBEobdDUh6tULf4f7Gu/jir4MAsHYTS0eXPmLUc
	 YZKHqXRFOlODrbtiTzgaVmlPAfNuTd4ZKrRPkpShqs5qNHgzxC2nNlzMzTqe+RfmJ0JRo
	 6fjePyBEaiRt0iOWAdObvZ5QheSs5ZYhl6qiXc5p1ghxrlrCjemKn2zacfIDF5rVO9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUJTzEQp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.136
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A899A606A687
	for <virtualization@lists.linux-foundation.org>; Thu, 31 Dec 2026 18:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUJTzEQp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 412F1606BF
	for <virtualization@lists.linux-foundation.org>; Thu, 31 Dec 2026 18:10:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -2.028
X-Spam-Level:
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q3LnDkJCyRFU for <virtualization@lists.linux-foundation.org>;
 Thu, 31 Dec 2026 18:10:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 149E8606FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798740616;
	b=LQ8/SF4cNVkort8O1P8HKCFe+gzf0P/pMYzL+Ig4p9pH/TBMSAVJN3TPEOLtqzywjhbu
	 h6OtceI9p+qveXumryzhvsB28ZaymrUaykrtqwQ7IOb06ByyB77ozcI+wCDgPQTLvaR86
	 E3cNX3sFz4MvHuakuNf8AApS0ajtemgjS6vHPo7Wij4kyCcpveE51luoWhLfDfpLBiJeY
	 Yf+LW0EHdQqy+KnGWjHrZlatY7gj0HezASJ6IuS0OnG4tgjclgbjdNanbTflUipugUcqZ
	 hxl9qveCnulc9Gr3BjYFXRhyyxAc3NCehS9Y5o9COttSh60NAIxWdPRXUzrafo3XX3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798740616;
	h=Received-SPF:Received:Received:DKIM-Signature:Received:Subject:From:
	 In-Reply-To:References:X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:
	 X-PR-Tracked-Remote:X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:
	 X-PR-Merge-Refname:X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=xsLIZla55CHP1Xkm94zlUhmjgb7yvik4/YwRR6nDxR4=;
	b=m5pzz4SvW4rrdRSX0jL/sW5Y/XoFuOb2bZ84AbwxDZ70cS8GQ9Jw/9PjYPcLKsPoQPRU
	 yE4wIcR2H1NVYEdfiAOS6wdfZ41raw1zp6XDQHHz58nRDRu3e/tmNVvijU6guXSNvBVym
	 ulC4gXhV+4xCgtwqNEpfzQb/68gVgwGbkXB0UYdQbc++6e8G3PwhG91MM7nynqKe//N5t
	 Ydj5FPJUuB5XIfyYORYKtnDTlrCatuH+V2c29KJRn/mTE2nrXVQX5PVg+cPS41Orq+lH8
	 oubbvl9yliU40MAb/eM3CyqSOR/HhL1IDYRtnvRVpZk3II3Fr1ebQT8xHfcFB+eLgbg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUJTzEQp;
	arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=pr-tracker-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUJTzEQp
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by smtp3.osuosl.org (Postfix) with ESMTPS id 149E8606FF
	for <virtualization@lists.linux-foundation.org>; Thu, 31 Dec 2026 18:10:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5643F611B7;
	Thu, 31 Dec 2026 18:10:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D4221F000CA;
	Thu, 31 Dec 2026 18:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798740613;
	bh=xsLIZla55CHP1Xkm94zlUhmjgb7yvik4/YwRR6nDxR4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=IUJTzEQpfG5WU445sprKIkurcXa/0OINo0L5zKBNJjkVKEBXq19T5soVz+uCWqtRy
	 BtZBvZ2wF+0crL/KR5NOsC55G259ZVmFD2WouHTEfV18NpRHOPx7Ksh/arv3qlsyXL
	 6RLGFU7qLBg9mGwG7oATAAIHby+z7Ma21lJ7v+xPaPCiHd4a/8RsoeXd44c6E5tn3A
	 KkQgPY4hh9oo89EMCLBJMIh1cjplNSBJ3j8aKel9KfH+tJ2GV985wTMDCF3w5VE12j
	 crgdzYdnUm55z09QD3XD0HSekvYcATAXRlD6o3WZEJWLGXYdXgKb6b1VgUizt6sMZ+
	 xkioDqRdP8cJA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 009283808211;
	Thu, 31 Dec 2026 18:10:12 +0000 (UTC)
Subject: Re: [GIT PULL v2] vhost,virtio: fixes, memcg accounting
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261230165138-mutt-send-email-mst@kernel.org>
References: <20261230165138-mutt-send-email-mst@kernel.org>
X-PR-Tracked-List-Id: <virtualization.lists.linux.dev>
X-PR-Tracked-Message-Id: <20261230165138-mutt-send-email-mst@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus
X-PR-Tracked-Commit-Id: 17761b73b318d3d4b512ec6bc22dd7199bdfe1f2
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 35dd26af0359382df4ac31d93fd97c1111730014
Message-Id: <179874061167.4125937.15307830351865768412.pr-tracker-bot@kernel.org>
Date: Thu, 31 Dec 2026 18:10:11 +0000
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kvm@vger.kernel.org, virtualization@lists.linux-foundation.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com, flyingpeng@tencent.com, mst@redhat.com, oss.patchbox@gmail.com, physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org, stjepan.poljak@gmail.com, yangguikun19@qq.com, yhlee@isslab.korea.ac.kr
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Wed, 30 Dec 2026 16:51:38 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/35dd26af0359382df4ac31d93fd97c1111730014

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
